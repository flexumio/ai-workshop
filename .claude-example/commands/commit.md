---
description: Stage changes and create a conventional commit
disable-model-invocation: true
---

Create a git commit for the current changes.

1. Run `git status` and `git diff` to understand all changes
2. Run `git log --oneline -5` to match the commit style
3. Stage relevant files by name (never `git add .`). Do NOT stage `.env`, `secrets.*.json`, or credential files.
4. Write a Conventional Commits message: `feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`
5. Keep it concise (1-2 lines). Focus on WHY, not WHAT.
6. Do NOT add any "Co-Authored-By" trailer or AI attribution.
7. Create the commit and verify with `git status`.
