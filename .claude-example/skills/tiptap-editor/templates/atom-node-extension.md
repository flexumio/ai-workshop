# Template: Atom Node Extension (Non-Editable)

Create at `libs/shared/src/tiptap/extensions/<Name>/<Name>.ts`:

```typescript
import { mergeAttributes, Node } from '@tiptap/core';

export const <Name>Ext = Node.create({
  name: '<camelCaseName>',
  group: 'block',      // or 'inline' for inline atoms
  atom: true,           // Key: marks as non-editable leaf node
  draggable: true,

  addAttributes() {
    return {
      src: { default: null },
      alt: { default: null },
      caption: { default: '' },
    };
  },

  parseHTML() {
    return [
      { tag: `div[data-type="${this.name}"]` },
    ];
  },

  renderHTML({ node, HTMLAttributes }) {
    return [
      'div',
      mergeAttributes(HTMLAttributes, {
        'data-type': this.name,
        class: '<name>',
      }),
      node.attrs['caption'],
    ];
  },
});
```

## Storing Complex Data

For structured data that doesn't fit simple columns, serialize as JSON string:

```typescript
addAttributes() {
  return {
    serializedItems: {
      default: JSON.stringify([]),
      parseHTML: (el) => el.getAttribute('data-items') || JSON.stringify([]),
      renderHTML: (attrs) => ({ 'data-items': attrs.serializedItems }),
    },
  };
}
```
