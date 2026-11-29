---
name: verification
description: Independently verify code changes, tests, edge cases and regressions.
---

# Verification

Use `docs/agents/feature-map.md` as the scope contract. Every route in the diff
must be checked against its page, sections and tests.

1. Read the task requirements.
2. Read `docs/agents/feature-map.md`; map the diff to routes, pages, sections and tests.
3. Inspect the full `git diff` and `git status`.
4. Check acceptance criteria for every touched feature.
5. Review test coverage; name the test file that locks each behavior.
6. Run `pnpm test:gate` (typecheck + lint ratchet + unit tests) under Node 22.
7. Run targeted Playwright checks for touched routes; write screenshots to
   `test-results/verify/<route>.png`.
8. Check edge cases and regressions named in the brief.
9. Report PASS, FAIL or BLOCKED.

A PASS requires real execution evidence: actual commands, test counts,
screenshot paths and remaining risks.

Never modify implementation files. Write artifacts only under
`test-results/verify/`.
