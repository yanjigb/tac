---
description: 'Run the full repository gate and report exact evidence.'
agent: verifier
subtask: true
---

Run the repository gate and report the actual output.

Before running, read `docs/agents/feature-map.md` to see which routes the
current change touches. Write any gate artifacts to `test-results/verify/`.

1. `pnpm typecheck`
2. `pnpm lint:ratchet`
3. `pnpm test`

The aggregate command is `pnpm test:gate`.

Rules:

- Use Node 22: `export PATH="$HOME/.nvm/versions/node/v22.21.1/bin:$PATH"`.
- Do not run `pnpm build` or the Playwright suites unless the user explicitly approves.
- Report PASS, FAIL or BLOCKED with the real counts.
- Never claim success without command output.
- Do not modify files.
