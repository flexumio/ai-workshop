---
name: tiptap-editor
description: Working with TipTap rich text editor extensions, content types, and serialization. Use when creating or modifying TipTap extensions, editor features, or content rendering.
paths:
  - 'libs/shared/src/tiptap/**'
  - 'apps/frontend/src/entities/tiptap-editor/**'
---

# TipTap Editor (v2.7.0)

This project uses a three-layer extension architecture:

1. **Shared extensions** (`libs/shared/src/tiptap/extensions/`) — Core `Node.create()` / `Mark.create()` definitions with `parseHTML`, `renderHTML`, `addAttributes`
2. **Frontend extensions** (`apps/frontend/src/entities/tiptap-editor/extensions/`) — Extend shared with `addCommands()`, `addNodeView()` (React), keyboard shortcuts
3. **Publishing rendering** (`apps/publishing/components/`) — Server-side HTML rendering of stored content

## Key Files

| File                                                               | Purpose                                                       |
| ------------------------------------------------------------------ | ------------------------------------------------------------- |
| `libs/shared/src/tiptap/extensions/index.ts`                       | Extension registration and `sharedMainEditorExtensions` array |
| `apps/frontend/src/entities/tiptap-editor/mainEditorExtensions.ts` | Frontend extension list (extends shared)                      |
| `apps/collaboration/src/yDocOperations.ts`                         | TipTap <-> Y.Doc via `@hocuspocus/transformer`                |

## Creating a New Extension

Use the templates in this skill:

- [Block node template](templates/block-node-extension.md) — for content blocks like callouts, timelines
- [Atom node template](templates/atom-node-extension.md) — for non-editable nodes like images, embeds
- [Frontend enhancement template](templates/frontend-extension.md) — adding commands and React NodeView

## Reference

- For existing extension examples and patterns, see [references/extension-patterns.md](references/extension-patterns.md)
- For Y.Doc serialization details, see [references/ydoc-serialization.md](references/ydoc-serialization.md)
- For a complete worked example, see [examples/callout-extension.md](examples/callout-extension.md)

## Registration Checklist

After creating an extension:

1. Export from `libs/shared/src/tiptap/extensions/index.ts` and add to `sharedMainEditorExtensions`
2. Create frontend version in `apps/frontend/src/entities/tiptap-editor/extensions/<Name>/`
3. Add to `getMainEditorExtensions()` in `mainEditorExtensions.ts`
4. If the extension stores content, verify it round-trips through `TiptapTransformer.toYdoc()` / `fromYdoc()`
