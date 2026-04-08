---
description: Generate a pull request description for the current branch
disable-model-invocation: true
---

Generate a PR description for the current branch.

1. Determine the base branch (`staging` for features, `main` for hotfixes)
2. Run `git log <base>..HEAD --oneline` to see all commits
3. Run `git diff <base>...HEAD --stat` to see changed files
4. Read key changed files to understand the full scope

Output in this format:

```markdown
## Summary

<!-- 2-4 bullet points: what changed and why -->

## Changes

<!-- Grouped by area: backend, frontend, shared, etc. -->

## How to Test

<!-- Step-by-step testing instructions -->

## Screenshots

<!-- If UI changes were made, otherwise remove -->
```

Output the description. Do NOT create the PR.
