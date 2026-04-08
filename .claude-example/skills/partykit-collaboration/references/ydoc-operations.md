# Y.Doc Structure & Operations

## Document Layout

```
Y.Doc
├── settings (Y.Map) — title, published, permissions, icons, colors, crmConfig
├── tabsSettings (Y.Map) — tab metadata (id, name, order)
├── [tabId] (Y.XmlFragment) — TipTap content per tab (via @hocuspocus/transformer)
├── commentSettings (Y.Map) — threads with replies and reactions
├── requireEmailToView (Y.Map)
├── alertBar (Y.Map)
├── popUp (Y.Map)
├── seoConfiguration (Y.Map)
├── contactMe (Y.Map)
└── [archived maps for backward compatibility]
```

## Adding a New Y.Doc Feature

### 1. Add setter

```typescript
export function setMyFeature(doc: Doc, data: MyFeatureData) {
  const map = doc.getMap('myFeature');
  bulkSetYMap(map, data);
}
```

### 2. Add getter

```typescript
export function getMyFeature(doc: Doc): MyFeatureData | undefined {
  const map = doc.getMap('myFeature');
  if (map.size === 0) return undefined;
  return Object.fromEntries(map.entries()) as MyFeatureData;
}
```

### 3. Include in compound operations

Add getter to `extractPageDataFromDoc()` and setter to `applyPageComponentsToDoc()` (inside `Y.transact`).

## TipTap <-> Y.Doc Serialization

```typescript
import { TiptapTransformer } from '@hocuspocus/transformer';
import { sharedMainEditorExtensions } from '@distribute/shared';

// JSONContent -> Y.Doc fragment
const tab = TiptapTransformer.toYdoc(contentJson, tabId.toString(), sharedMainEditorExtensions);

// Y.Doc fragments -> JSONContent
const fragments = TiptapTransformer.fromYdoc(doc, [tabId.toString()]);
```

When adding a new TipTap extension, it MUST be included in `sharedMainEditorExtensions` for the transformer to handle it.

## Comment Operations Available

- `addCommentThread(doc, thread)` / `removeCommentThread(doc, threadId)`
- `updateCommentThreadStatus(doc, threadId, data)` — resolve/unresolve
- `updateCommentContent(doc, threadId, commentId, data)` — edit text
- `addCommentReaction(doc, threadId, commentId, updatedComment)`
- `removeCommentReaction(doc, threadId, commentId, reactionId)`
