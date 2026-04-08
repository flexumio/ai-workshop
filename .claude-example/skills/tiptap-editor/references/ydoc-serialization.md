# TipTap <-> Y.Doc Serialization

All TipTap content is synced to Yjs via `@hocuspocus/transformer`. This is the bridge between the editor JSON format and the CRDT binary.

## JSONContent -> Y.Doc

```typescript
import { TiptapTransformer } from '@hocuspocus/transformer';
import { sharedMainEditorExtensions } from '@distribute/shared';

// Create a Y.Doc fragment from TipTap JSON
const ydoc = TiptapTransformer.toYdoc(
  contentJson, // JSONContent object
  tabId.toString(), // Fragment name (used as key)
  sharedMainEditorExtensions // Extensions array for schema resolution
);
```

## Y.Doc -> JSONContent

```typescript
// Extract specific fragments by ID
const fragments = TiptapTransformer.fromYdoc(
  doc, // Y.Doc instance
  [tabId.toString()] // Fragment names to extract
);
// Returns: Record<fragmentName, JSONContent>
```

## Critical Rule

When adding a new TipTap extension, it **MUST** be included in `sharedMainEditorExtensions` (exported from `libs/shared/src/tiptap/extensions/index.ts`). Without this, the transformer cannot serialize/deserialize the node type, and content will be lost during Y.Doc round-trips.

## Where This Happens

- `apps/collaboration/src/yDocOperations.ts` — `setDocumentTab()` and `getTabsData()`
- `apps/frontend/src/entities/collaboration/lib/CollaborationContext.tsx` — frontend tab content extraction
