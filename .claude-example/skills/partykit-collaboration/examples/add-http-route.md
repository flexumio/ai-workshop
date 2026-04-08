# Example: Adding a New HTTP Route

This shows the complete pattern for adding a new route to the collaboration server.

## 1. Add Zod schema (`requests/schemas.ts`)

```typescript
export const myActionSchema = z.object({
  value: z.string(),
  enabled: z.boolean().optional(),
});
```

## 2. Add route (`requests/router.ts`)

```typescript
router.post(
  '/parties/main/:pageId/my-action',
  withRole(room.id, [EditorRole.EDIT]), // Auth + role check
  withContent, // Parse JSON body
  async ({ userRole, content, params }) => {
    pageRouteSchema.parse(params); // Validate URL params
    const parsed = myActionSchema.parse(content); // Validate body
    const doc = await getDoc(userRole); // Get Y.Doc

    // Modify the Y.Doc
    setMyFeature(doc, parsed);

    // Persist changes
    await persistDoc(doc);

    return json({ success: true });
  }
);
```

## 3. Add controller if complex (`requests/controllers.ts`)

```typescript
export async function myAction(room: Party.Room, content: z.infer<typeof myActionSchema>, doc: Y.Doc) {
  // Call backend API if needed
  const result = await pageApi.someEndpoint(room.id, content);

  // Update Y.Doc
  setMyFeature(doc, result.data);

  return result;
}
```

## Key pattern

Every route follows: **validate role -> parse body (Zod) -> get Y.Doc -> execute -> persist doc -> respond**.
