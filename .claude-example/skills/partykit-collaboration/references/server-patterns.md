# EditorServer Lifecycle & y-partykit Integration

## Server Class Structure

The main server implements `Party.Server`. Constructor binds methods and creates the itty-router:

```typescript
export default class EditorServer implements Party.Server {
  private readonly router: ReturnType<typeof createRouter>;
  private readonly pingPongManager: PingPongManager;

  constructor(public room: Party.Room) {
    this.pingPongManager = new PingPongManager();
    this._getDoc = this._getDoc.bind(this);
    this._getOpts = this._getOpts.bind(this);
    this._handleYDocChange = this._handleYDocChange.bind(this);
    this._loadDocumentContent = this._loadDocumentContent.bind(this);
    this.persistYDoc = this.persistYDoc.bind(this);
    this.loadYDoc = this.loadYDoc.bind(this);
    this.router = createRouter({ room, getDoc: this._getDoc, persistDoc: this.persistYDoc });
  }
}
```

## Lifecycle Hooks

```typescript
// 1. Before connection — validate auth token exists
static async onBeforeConnect(request: Party.Request): Promise<Response | undefined>

// 2. On connection — check permissions, start heartbeat, init y-partykit
async onConnect(conn: Party.Connection): Promise<void> {
  const authToken = getSearchParamFromUrl(conn.uri, 'token');
  const teamId = getSearchParamFromUrl(conn.uri, 'teamId');
  const role = await pageApi.getUserPermissionRole({ teamId, authToken, pageId: this.room.id });
  if (!role.success) { this._handleConnectionFailure(conn, 'Failed to get permission'); return; }
  this.pingPongManager.handleConnect(conn);
  return onConnect(conn, this.room, this._getOpts(role.data.role));
}

// 3. HTTP requests — delegate to itty-router
async onRequest(request: Party.Request): Promise<Response> {
  return this.router.fetch(request);
}

// 4. Messages — handle pong heartbeats
onMessage(message: string | ArrayBuffer | ArrayBufferView, sender: Party.Connection): void {
  const data = JSON.parse(new TextDecoder().decode(message));
  if (data.type === 'pong') this.pingPongManager.handlePong(sender.id, data.payload);
}

// 5. Cleanup — remove heartbeat tracking
onClose(conn: Party.Connection): void {
  this.pingPongManager.handleClose(conn.id);
}
```

## y-partykit Options

```typescript
private _getOpts(userRole: EditorRole): YPartyKitOptions {
  return {
    readOnly: userRole === EditorRole.VIEW,
    callback: {
      handler: (doc) => this._handleYDocChange(doc),
      debounceWait: 2000,      // 2s after last change
      debounceMaxWait: 20000,  // Force save after 20s
    },
    load: () => this._loadDocumentContent(this.room.id),
  };
}

private _getDoc(role: EditorRole) {
  return unstable_getYDoc(this.room, this._getOpts(role));
}
```

## Storage Persistence

```typescript
// Save: chunk binary into 120KB pieces
private async persistYDoc(doc: Y.Doc): Promise<void> {
  const { metadata, chunks } = splitYDocIntoChunks(doc, CHUNK_SIZE, 'ydoc');
  await Promise.all(chunks.map(c =>
    this.room.storage.put(`${CHUNK_PREFIX}${c.chunkIndex}`, c.data)
  ));
  await this.room.storage.put(METADATA_KEY, JSON.stringify(metadata));
}

// Load: reassemble from chunks
private async loadYDoc(): Promise<Y.Doc> {
  const doc = new Y.Doc();
  const metadataStr = await this.room.storage.get<string>(METADATA_KEY);
  if (!metadataStr) return doc;
  const metadata = JSON.parse(metadataStr);
  const chunks = await Promise.all(
    [...Array(metadata.totalChunks)].map((_, i) =>
      this.room.storage.get<Uint8Array>(`${CHUNK_PREFIX}${i}`)
    )
  );
  const binary = reassembleYDocBinaryFromChunks(metadata, chunks);
  if (binary) Y.applyUpdate(doc, binary);
  return doc;
}
```

## PingPong Heartbeat

- `PING_INTERVAL = 5000` ms (send ping every 5s)
- `PONG_TIMEOUT = 5000` ms
- `MAX_MISSED_PONGS = 5` (close connection after 25s without response)
- Track per-connection state with `Map<string, NodeJS.Timeout>` and `Map<string, number>`

## Middleware Pattern

```typescript
export const withRole = (roomId: string, roles: EditorRole[] = [EditorRole.EDIT]): RequestHandler => {
  return async (request) => {
    const authToken = request.headers.get('authorization')?.split(' ')[1];
    const teamId = request.query.teamId;
    if (!authToken || !teamId) return error(400, 'Access token was not provided');
    const userPermissionRole = await pageApi.getUserPermissionRole({ teamId, authToken, pageId: roomId });
    if (!userPermissionRole.success) return error(401, 'Authentication failed');
    if (!roles.includes(userPermissionRole.data.role)) return error(403, 'Permission denied');
    request.userRole = userPermissionRole.data.role;
  };
};
```
