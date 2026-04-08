---
paths:
  - 'libs/backend/feature/**'
  - 'apps/backend/**'
---

Every new backend feature must follow the two-module pattern:

- `<name>.module.ts` — providers and exports (services only)
- `<name>.api.module.ts` — imports the module and registers the controller

Services are the only exported providers. Controllers are never exported. The API module is what `app.module.ts` imports.
