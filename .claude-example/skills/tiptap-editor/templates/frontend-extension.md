# Template: Frontend Extension Enhancement

Create at `apps/frontend/src/entities/tiptap-editor/extensions/<Name>/<Name>.tsx`:

```typescript
import { ReactNodeViewRenderer } from '@tiptap/react';
import { <Name>Ext } from '@distribute/shared';
import { <Name>NodeView } from './<Name>.renderer';

// Extend TipTap core module with custom commands
declare module '@tiptap/core' {
  interface Commands<ReturnType> {
    <camelCaseName>: {
      insert<Name>: (attrs?: Partial<<Name>Attrs>) => ReturnType;
      toggle<Name>: () => ReturnType;
    };
  }
}

export const <Name> = <Name>Ext.extend({
  addCommands() {
    return {
      insert<Name>:
        (attrs) =>
        ({ commands }) =>
          commands.insertContent({
            type: this.name,
            attrs,
            content: [{ type: 'paragraph' }],
          }),
      toggle<Name>:
        () =>
        ({ commands }) =>
          commands.toggleWrap(this.name),
    };
  },

  // Optional: add React component for custom rendering
  addNodeView() {
    return ReactNodeViewRenderer(<Name>NodeView);
  },
});
```

## Registration

Add to `apps/frontend/src/entities/tiptap-editor/mainEditorExtensions.ts`:

```typescript
export const getMainEditorExtensions = () => [
  // ... existing extensions
  <Name>,  // Frontend version replaces shared version in the editor
];
```
