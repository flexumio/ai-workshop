---
description: Scaffold a new backend feature module
argument-hint: <module-name>
disable-model-invocation: true
---

Create a new backend feature module named: $ARGUMENTS

Scaffold the complete structure following project conventions.

## Files to create

```
libs/backend/feature/$ARGUMENTS/
  src/
    lib/
      $ARGUMENTS.module.ts
      $ARGUMENTS.api.module.ts
      controllers/
        $ARGUMENTS.controller.ts
        $ARGUMENTS.dto.ts
      logic/
        $ARGUMENTS.service.ts
    index.ts
  jest.config.ts
  tsconfig.json
  tsconfig.lib.json
  tsconfig.spec.json
  project.json
```

## Steps

1. Use `libs/backend/feature/alert-bar/` as the reference template for config files
2. Create entity in `libs/backend/shared/entities/src/lib/$ARGUMENTS.entity.ts` with UUID PK and timestamps
3. Export entity from `libs/backend/shared/entities/src/index.ts`
4. Add path alias to `tsconfig.base.json`: `"@distribute/backend/feature/$ARGUMENTS": ["libs/backend/feature/$ARGUMENTS/src/index.ts"]`
5. Register the API module in `apps/backend/src/app/app.module.ts`
6. Export module, API module, and service from `index.ts`

Ask for confirmation before creating files. Remind to run `pnpm migration:generate --name=Create<Name>Table` after.
