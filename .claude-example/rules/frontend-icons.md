---
paths:
  - 'apps/frontend/src/**/*.{tsx,jsx}'
---

SVG icons use `svg-sprite-loader` — import from `src/shared/sprite/`. SVG components use `@svgr/webpack` — import as React components. Do not mix the two approaches.
