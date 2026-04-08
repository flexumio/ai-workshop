# Template: Block Node Extension (Shared)

Create this file at `libs/shared/src/tiptap/extensions/<Name>/<Name>.ts`:

```typescript
import { mergeAttributes, Node } from '@tiptap/core';

export const <Name>Ext = Node.create({
  name: '<camelCaseName>',
  group: 'block',
  content: 'paragraph*',   // What can go inside. Use 'inline*' for inline content.
  isolating: true,          // Isolate selection context

  addAttributes() {
    return {
      variant: { default: 'default' },
      // Add more attributes as needed
    };
  },

  parseHTML() {
    return [
      {
        tag: `div[data-type="${this.name}"]`,
        // Use contentElement if content lives in a nested div:
        // contentElement: '.<name>__content',
      },
    ];
  },

  renderHTML({ node, HTMLAttributes }) {
    return [
      'div',
      mergeAttributes(HTMLAttributes, {
        'data-type': this.name,
        class: '<name>',
      }),
      0, // 0 = content placeholder
    ];
  },
});
```

Create the Zod schema at `libs/shared/src/tiptap/extensions/<Name>/schema.ts`:

```typescript
import { z } from 'zod';

export const <camelCaseName>AttrsSchema = z.object({
  variant: z.enum(['default', 'highlight', 'warning']).catch('default'),
});

export type <Name>Attrs = z.infer<typeof <camelCaseName>AttrsSchema>;
```

## Parent-Child Pattern

For nested structures (like Timeline > TimelineItem), the parent defines `content: 'childName+'` and the child defines `group: 'childName'`:

```typescript
// Parent
export const TimelineExt = Node.create({
  name: 'timeline',
  group: 'block',
  content: 'timelineItem+', // Requires 1+ children
  isolating: true,
});

// Child
export const TimelineItemExt = Node.create({
  name: 'timelineItem',
  content: 'heading paragraph',
  group: 'timelineItem', // Matches parent's content rule
  draggable: true,
  isolating: true,
});
```
