---
description: Write unit tests for a file
argument-hint: <file-path>
---

Write comprehensive unit tests for the file: $ARGUMENTS

Steps:

1. Read the target file to understand its exports, dependencies, and logic branches
2. Identify the project it belongs to (check nearest `project.json` or `jest.config.ts`)
3. Check if a `.spec.ts` file already exists alongside it — extend it if so, create one if not
4. For backend services: mock injected dependencies (`Repository`, other services) using `jest.fn()` and `@nestjs/testing` `Test.createTestingModule`
5. For frontend components: use `@testing-library/react` with `render`, `screen`, `fireEvent`
6. For shared utilities: write pure unit tests with edge cases
7. Group tests with `describe()` blocks matching the class/function name
8. Test happy paths first, then edge cases, then error scenarios
9. Use descriptive names: `it('should return paginated results when limit is provided')`

After writing, run them:

```bash
nx test <project> --testFile=<path-to-spec>
```

Fix any failures before finishing.
