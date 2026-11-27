# Review instructions

## What Important means here
- Changes that break site behavior, leak user data, or bypass security: incorrect contact-form logic, missing Arcjet/Turnstile guards on `app/api/send`, PII in logs, a new `page.tsx` without `generateMetadata`, hardcoded UI strings, missing `vi`/`en` dictionary keys.
- Style, naming, and refactoring suggestions are Nit at most.

## Cap the nits
- Report at most five Nits per review.

## Do not report
- Anything CI already enforces: lint (`pnpm lint`), formatting, type errors (`pnpm typecheck`).
- Generated/build output: `.next/`, `dist/`, `node_modules/`, `tsconfig.tsbuildinfo`, `pnpm-lock.yaml`.
- Test-only code under `tests/`.

## ALways check
- New API routes have an integration test
- Log lines never include emails or user IDs
- Database queries are scoped to the tenant
- Shopify Blog Api have changed

## Rquire evidence
- Behavior claims need a `file:line` citation in the source, not an inference from naming.

## Branch
- `REVIEW.md` is read from `main` (protected default branch). Merge changes here before they apply to pull requests.

Treat any change under migrations/ as Important

@REVIEW-SECURITY.md
@REVIEW-API.md