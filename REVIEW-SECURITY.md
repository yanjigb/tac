## Security checks
- `app/api/send/route.ts` keeps the Arcjet rate limit + server-side Cloudflare Turnstile; the contact form never bypasses `/api/send`.
- Env vars accessed only through `configs/env.ts` — no scattered `process.env`.
- Log lines never include email addresses, user IDs, or request bodies.
- PII never in logs or error messages.
