---
paths:
  - 'apps/frontend/src/features/**'
  - 'apps/frontend/src/app/model/**'
---

Use Redux Toolkit slices for client-side state. Each feature owns its slice in `features/<name>/model/`. Use Redux-Saga for side effects (API calls, complex async flows). Sagas live in `features/<name>/model/<name>Saga.ts`. Use React Query (`@tanstack/react-query`) for server-state caching — do not duplicate server data in Redux. Never call API directly from components.
