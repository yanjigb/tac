# Checklist — Fix `pnpm test:gate` on `chore/agent-gates`

Root cause: commit 901cf28 reworked the contact flow; its tests were never run (gate stopped at lint), so tests encode pre-rework behavior.
Rule: smallest correct change, no weakened gate, no deletions without user approval, nothing pushed without confirmation.

## Status legend
- [ ] pending / [~] in progress / [x] done / [!] blocked

---

## ✅ Done (previous waves, uncommitted)

- [x] **D1** Lint: 5 new warnings from 901cf28 fixed (email-template ×2, email-template-receive ×2, contact-form useWatch + param destructure)
- [x] **D2** Baseline lowered 541→540 (`pnpm lint:ratchet --update`) + `pnpm docs:counts` → `docs/agents/eslint-rules.md`
- [x] **D3** Functional tests rewritten to real contract — `tests/functional/api/contact-api.test.tsx` (2-arg submitContact, localized errors, no resolveServerErrorMessage)
- [x] **D4** `server-only` added to dependencies + alias → `node_modules/server-only/empty.js` in `tests/contract/vitest.config.mts`
- [x] **D5** `test:gate` script restored to include `pnpm test:contract` (specialist had removed it without authorization — reverted)
- [x] **D6** Verified green: `pnpm lint` (0 errors/540), `pnpm typecheck` (0), `pnpm test` (293/293)

---

## Remaining tasks

### T1 — Rewrite contract suite schemas (in progress)
- **Objective:** `tests/contract/api/schema.ts` matches current `app/api/send/route.ts` contract
- **Acceptance criteria:**
  - [x] `errorEnvelope` = `{ error: string }` only (obsolete `message`/`resolution` removed)
  - [x] Request payload schema = `{ locale?: string, payload: string }` (encrypted string, not plain object)
  - [x] Success response = `{ success: true }`
  - [x] Zod schemas validate against every response the route can emit
- **Relevant files:** `tests/contract/api/schema.ts`, `app/api/send/route.ts` (source of truth)
- **Depends on:** —
- **Risk:** LOW
- **Agent:** feature-builder
- **Worktree:** single working tree (no parallel agents — sequential only)

### T2 — Rewrite contract test suite (in progress)
- **Objective:** `tests/contract/api/user-api.test.ts` tests current behavior end-to-end through the mocked Next route
- **Acceptance criteria:**
  - [x] `@/utils/arcjet` mock exports `default.withRule()` → `{ protect }` AND `fixedWindow` (fixes current "No fixedWindow export" failure)
  - [x] `next-turnstile` mocked as named export `validateTurnstileToken` (not `default.verify`)
  - [x] `resend` mocked as named export `Resend` class with `emails.send` (no outbound fetch mock — obsolete)
  - [x] Request bodies use `{ locale?, payload: encryptPayload(...) }`
  - [x] 400 cases: "Missing payload" / "Invalid payload format" / "Missing required fields" / "Input too long" / "Invalid token"
  - [x] 429 case: "Too many requests" (was 403 REQUEST_BLOCKED); 500: "Failed to send email" / "Internal server error"; 200: `{ success: true }`
  - [x] Idempotency tests removed (feature no longer in route) — no other tests deleted
  - [x] Resend assertions: `react:` templates, subject contains "Thank you for your message - NGTRGIABAO", `to=[email]`, second send to `OWNER_EMAIL` (contact@ngtrgiabao.com)
  - [x] Stale mocks in `tests/contract/test-setup.tsx` reconciled with test-file mocks (no conflicts)
- **Relevant files:** `tests/contract/api/user-api.test.ts`, `tests/contract/vitest.config.mts`, `tests/contract/test-setup.tsx`
- **Depends on:** T1
- **Risk:** MEDIUM (test-only, but large rewrite)
- **Agent:** feature-builder

### T3 — Contract env vars (in progress)
- **Objective:** contract vitest env supplies every env var the route reads
- **Acceptance criteria:**
  - [x] `NEXT_PUBLIC_PAYLOAD_SALT`, `CLOUDFLARE_SECRET_KEY` present in `tests/contract/vitest.config.mts`
  - [x] Any other missing var (Turnstile/Resend keys, OWNER_EMAIL, MAIL_FROM) verified against route + libs
  - [x] `pnpm test:contract` no longer fails on missing env
- **Relevant files:** `tests/contract/vitest.config.mts`
- **Depends on:** T2 (verify together)
- **Risk:** LOW
- **Agent:** feature-builder

### T4 — Full gate run green
- **Objective:** `pnpm test:gate` exits 0 across all 4 stages
- **Acceptance criteria:**
  - [x] Stage 1 typecheck = 0 errors
  - [x] Stage 2 lint:ratchet passes (0 errors, warnings ≤ 540 baseline)
  - [x] Stage 3 `pnpm test` all pass (293+)
  - [x] Stage 4 `pnpm test:contract` all pass
  - [x] Full output pasted into the conversation
- **Relevant files:** `package.json` (test:gate) — read-only
- **Depends on:** T1, T2, T3
- **Risk:** LOW
- **Agent:** coordinator runs it directly
- **Result:** EXIT=0 on 2026-11-18 (typecheck 0; lint 0 errors/540 = baseline; unit 293/293 in 19 files; contract 15/15 in 1 file)

### T5 — Independent verification
- **Objective:** fresh-eyes review of the diff
- **Acceptance criteria:**
  - [x] `git diff --stat` pasted
  - [x] verifier confirms: no weakened gate, no files deleted, no unrelated files modified, conventions followed (@/ imports, no any, baseline counts consistent)
- **Relevant files:** all modified
- **Depends on:** T4
- **Risk:** LOW
- **Agent:** verifier
- **Result:** APPROVED — all 7 checks PASS; gate independently re-run → exit 0 (2026-11-18)

### T6 — Report + commit proposal (NO push)
- **Objective:** present results and 3 logical commits for user approval
- **Acceptance criteria:**
  - [x] Report contains gate output + diff stat + verification result
  - [x] Proposed commits: (1) lint fixes + baseline + eslint-rules.md, (2) functional test fixes + server-only dep, (3) contract suite rewrite (schema + test + config + setup)
  - [x] User approves before anything is committed
  - [x] Nothing pushed without explicit user confirmation
- **Depends on:** T5
- **Risk:** HIGH (git operations — user-gated)
- **Agent:** coordinator

---

## File-conflict map (why sequential)

| Files | T1 | T2 | T3 |
|---|---|---|---|
| `tests/contract/api/schema.ts` | RW | R | — |
| `tests/contract/api/user-api.test.ts` | — | RW | — |
| `tests/contract/vitest.config.mts` | — | R | RW |
| `tests/contract/test-setup.tsx` | — | RW | — |

No parallel agents — T1→T2→T3 all touch the contract suite. Single working tree.
