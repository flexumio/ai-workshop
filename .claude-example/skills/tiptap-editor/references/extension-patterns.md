# Existing Extension Patterns

## Simple Block: Callout

```typescript
// libs/shared/src/tiptap/extensions/Callout/Callout.ts
export const CalloutExt = Node.create({
  name: 'callout',
  content: 'paragraph*',
  isolating: true,
  group: 'block',
  addAttributes() {
    return {
      emoji: { default: '💡' },
      bgColor: { default: 'rgb(245, 245, 245)' },
    };
  },
  parseHTML() {
    return [{ tag: `div[data-type="${this.name}"]`, contentElement: '.callout__text' }];
  },
  renderHTML({ node, HTMLAttributes }) {
    return ['div', mergeAttributes(HTMLAttributes, { 'data-type': this.name, class: 'callout' }), ['span', { class: 'callout__emoji' }, node.attrs['emoji']], ['div', { class: 'callout__text' }, 0]];
  },
});
```

## Atom: Image

```typescript
// libs/shared/src/tiptap/extensions/Image/Image.ts
export const ImageExt = Node.create({
  name: 'image',
  group: 'media',
  atom: true,
  addAttributes() {
    return { src: { default: null }, alt: { default: null }, title: { default: null } };
  },
  parseHTML() {
    return [{ tag: 'img[src]:not([src^="data:"])' }];
  },
  renderHTML({ HTMLAttributes }) {
    return ['img', { ...HTMLAttributes, draggable: false }];
  },
});
```

## Complex Attributes with Enums: Button

```typescript
// libs/shared/src/tiptap/extensions/Button/Button.ts
export const ButtonExt = Node.create({
  name: 'button',
  content: 'inline*',
  group: 'block',
  addAttributes() {
    return {
      label: { default: 'New Button' },
      type: { default: ButtonType.Primary },
      size: { default: ButtonSize.Medium },
      link: { default: '' },
      edited: { default: false, parseHTML: () => null }, // Computed, don't persist
    };
  },
});
```

## Frontend Enhancement: Callout with Commands

```typescript
// apps/frontend/src/entities/tiptap-editor/extensions/Callout/Callout.tsx
declare module '@tiptap/core' {
  interface Commands<ReturnType> {
    callout: {
      insertCallout: (options?: { emoji?: string }) => ReturnType;
      toggleCallout: (options?: { emoji?: string }) => ReturnType;
    };
  }
}

export const Callout = CalloutExt.extend({
  addCommands() {
    return {
      toggleCallout:
        () =>
        ({ commands }) =>
          commands.toggleWrap(this.name),
      insertCallout:
        (options) =>
        ({ commands }) =>
          commands.insertContent({
            type: this.name,
            attrs: { emoji: options?.emoji || '💡' },
            content: [{ type: 'paragraph' }],
          }),
    };
  },
  addNodeView() {
    return ReactNodeViewRenderer(CalloutNodeView as FC);
  },
});
```

## Known Block Nodes

callout, button, image, video, toggleList/toggleListItem, timeline/timelineItem, contactCard, table, codeBlock, accordion/accordionItem

## Known Inline Marks

bold, italic, strike, underline, code, link, color, highlight, textAlign
