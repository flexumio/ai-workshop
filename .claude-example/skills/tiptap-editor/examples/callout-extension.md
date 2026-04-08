# Complete Example: Callout Extension

This shows the full lifecycle of a TipTap extension across all three layers.

## 1. Shared Extension

**File:** `libs/shared/src/tiptap/extensions/Callout/Callout.ts`

```typescript
import { mergeAttributes, Node } from '@tiptap/core';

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
    return [
      {
        tag: `div[data-type="${this.name}"]`,
        contentElement: '.callout__text',
      },
    ];
  },

  renderHTML({ node, HTMLAttributes }) {
    return [
      'div',
      mergeAttributes(HTMLAttributes, {
        'data-type': this.name,
        class: 'callout',
        style: `background-color: ${node.attrs['bgColor']}`,
      }),
      ['span', { class: 'callout__emoji' }, node.attrs['emoji']],
      ['div', { class: 'callout__text' }, 0],
    ];
  },
});
```

## 2. Zod Schema

**File:** `libs/shared/src/tiptap/extensions/Callout/schema.ts`

```typescript
import { z } from 'zod';

export const calloutAttrsSchema = z.object({
  emoji: z.string().catch('💡'),
  bgColor: z.string().catch('rgb(245, 245, 245)'),
});

export type CalloutAttrs = z.infer<typeof calloutAttrsSchema>;
```

## 3. Frontend Extension (Commands + React NodeView)

**File:** `apps/frontend/src/entities/tiptap-editor/extensions/Callout/Callout.tsx`

```typescript
import { ReactNodeViewRenderer } from '@tiptap/react';
import { CalloutExt } from '@distribute/shared';
import { CalloutNodeView } from './Callout.renderer';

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

## 4. Registration

```typescript
// libs/shared/src/tiptap/extensions/index.ts
export const sharedMainEditorExtensions = [
  // ...
  CalloutExt,
];

// apps/frontend/src/entities/tiptap-editor/mainEditorExtensions.ts
export const getMainEditorExtensions = () => [
  // ...
  Callout, // Frontend version replaces CalloutExt
];
```
