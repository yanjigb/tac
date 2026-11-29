---
description: 'Independently verify current changes against the feature map and gate.'
agent: verifier
subtask: true
---

Verify the current working tree.

Load the verification skill.

1. Read `docs/agents/feature-map.md` and map the diff to routes, pages, sections and tests.
2. Inspect the complete `git diff` and `git status`.
3. For every touched route, confirm the page and its sections still render.
4. Capture screenshots to `test-results/verify/<route>.png`.
5. Run `pnpm test:gate` (typecheck + lint ratchet + unit tests) under Node 22.
6. Run targeted Playwright checks for touched routes when the dev server is available.
7. Check the acceptance criteria and the edge cases named in the brief.

Return PASS, FAIL or BLOCKED.

Include actual commands, test counts, screenshot paths, findings and remaining risks.

Do not modify implementation files. Write artifacts only under `test-results/verify/`.
