## API checks
- Zod schemas live in `schema.ts` next to the form (inline `app/api/` request validation excepted).
- All internal links use `ROUTE_NAMES` from `lib/routes.ts` — no `href="/..."` literals.
