---
paths:
  - 'libs/backend/**/controllers/**'
  - 'libs/backend/**/dto/**'
---

All DTO properties must have `class-validator` decorators (`@IsString`, `@IsEnum`, `@IsUrl`, etc.) and `@ApiProperty()` Swagger decorators. Use `@Transform` decorators for URL sanitization and type coercion where needed.
