---
name: partykit-collaboration
description: Working with the PartyKit real-time collaboration server. Use when modifying Y.Doc operations, WebSocket handling, the collaboration HTTP API, or anything in apps/collaboration/.
paths:
  - 'apps/collaboration/**'
---

# PartyKit Collaboration Server

The collaboration server at `apps/collaboration/` uses **PartyKit** (Cloudflare Workers) + **Yjs** (CRDT) + **y-partykit** for real-time collaborative document editing.

## Architecture

1. **PartyKit** handles WebSocket connections (one "room" per page)
2. **Yjs** (`Y.Doc`) manages the collaborative document state as a CRDT
3. **y-partykit** bridges WebSocket connections to the Yjs sync protocol
4. Changes are debounced (2s wait, 20s max) then persisted to the backend REST API
5. Y.Doc binary is chunked (120KB) and stored in PartyKit room storage

## Key Files

| File                          | Purpose                                                                       |
| ----------------------------- | ----------------------------------------------------------------------------- |
| `src/main.ts`                 | `EditorServer` — core `Party.Server` implementation                           |
| `src/yDocOperations.ts`       | All Y.Doc read/write operations (settings, tabs, comments, features)          |
| `src/storage.ts`              | Binary chunking: `splitYDocIntoChunks()` / `reassembleYDocBinaryFromChunks()` |
| `src/requests/router.ts`      | HTTP routes for tab, template, and comment operations (itty-router)           |
| `src/requests/middlewares.ts` | Auth + role validation middleware                                             |
| `src/requests/schemas.ts`     | Zod request validation schemas                                                |
| `src/api/page.ts`             | Backend API calls for pages                                                   |
| `src/api/comments.ts`         | Backend API calls for comments                                                |
| `src/PingPongManager.ts`      | WebSocket heartbeat (5s ping, 5 missed pongs = disconnect)                    |
| `src/constants.ts`            | `CHUNK_SIZE=120KB`, key prefixes                                              |
| `src/polyfills.ts`            | Node.js Buffer polyfill — **must be imported first in main.ts**               |
| `partykit.json`               | Config: main server + rooms party, port 1999                                  |

## Additional Resources

- For EditorServer lifecycle and y-partykit integration patterns, see [references/server-patterns.md](references/server-patterns.md)
- For Y.Doc structure and how to add new features, see [references/ydoc-operations.md](references/ydoc-operations.md)
- For a complete HTTP route example, see [examples/add-http-route.md](examples/add-http-route.md)

## Development

```bash
nx serve collaboration           # Dev server on :1999
```

Deployed via PartyKit CLI in Bitbucket Pipelines to Cloudflare (`distribute-collaboration.com`).

Backend API communication uses `COLLABORATION_ACCESS_TOKEN` for server-to-server auth.
