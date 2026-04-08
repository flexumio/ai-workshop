---
paths:
  - 'libs/backend/shared/entities/**'
---

Entity conventions:

- UUID primary keys: `@PrimaryGeneratedColumn('uuid')`
- Always include `@CreateDateColumn({ type: 'timestamptz', default: () => 'CURRENT_TIMESTAMP' })` and `@UpdateDateColumn`
- Store foreign key as separate `@Column()` alongside the relation (e.g., `parentId` next to `parent`)
- Use `nullable: true` + `Type | null` for optional columns — never `undefined`
- Enum types are imported from `@distribute/shared/types`, not defined inline in entity files
- Every relation must have explicit `onDelete` behavior (`CASCADE`, `SET NULL`, or `RESTRICT`)
- After modifying any entity, generate a migration: `pnpm migration:generate --name=DescriptiveName`
