# Unit Test Coverage — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Add unit tests to every project feature that currently has none, organized by the `tests/` category folders, starting with the richest-todo areas.

**Architecture:** Two-track approach:
- **Track A** — the project's existing Vitest unit suite (`share/tests/unit/`) is the only track with any main-app coverage. New unit tests go here, mirroring current naming. `share/tests/unit/app/` (and `share/tests/unit/components`, `share/tests/unit/features`, `share/tests/unit/services`, `share/tests/unit/ui`) is the headline gap.
- **Track B** — separate test-category folders (component, functional, fuzz, property, mutation, contract, benchmark, e2e, acceptance, regression, smoke, usability, ui-ux, security, performance, threat-model) also exist but are empty for the main app; they get filled after Track A.

The work is large (~290+ untested features, per the corrected audit) and largely mechanical + independent across categories, so it is split into **parallel sub-agent batches** rather than done serially by one model.

---

## Corrected feature inventory (everything lacking unit tests)

### A. Main-app pages & sections

**Newly discovered pages (whole page, no dedicated component tests):**

| Page | What's there |
|---|---|
| `app/[lang]/guides` | page + `_components/guide-card.tsx` |
| `app/[lang]/legal/cookie-policy` + `privacy-policy` | page + `_components/privacy-accordion.tsx` |
| `app/[lang]/partnership` | **8 components**: `partner-card`, `partner-grid`, `partnership-directory`, `partnership-hero`, `partnership-pagination`, `search-bar`, `sidebar-filters`, `sort-controls` + `_data/partners/*` + `_lib/filters.ts` |
| `app/[lang]/products` listing | `_components/product-card`, `product-grid`, `sidebar-filters` + `_data/products.ts` |
| `app/[lang]/ai-for/[industry]` | page + layout, no components |
| `app/[lang]/ai-roi-calculator` | page + layout, no components |
| `app/[lang]/all-n8n` | page + layout, no components |
| `app/[lang]/lovable-agency` (service) | page + layout, no components |
| `app/[lang]/free-tools/website-calculator` | page |
| `app/[lang]/revops-calculator` | page + layout, no components |
| `app/[lang]/blog` + `blog/[handle]` | `article-grid`, `pagination`, `article-body`, `article-breadcrumb`, `article-header`, `article-sidebar`, `article-tags`, `more-articles` |
| `app/[lang]/casestudies` | `article-list` (guide-card), `hero`, `section-one-more`, `tab-list` |
| `app/[lang]/consulting` | `cta-closing`, `customer-successes` (partner-logo, success-card), `latest-news` (compact/featured/horizontal-news-card), `overview`, `research-reports` (research-card), `services-carousel` |
| `app/[lang]/services` | **404 route** — hub page returns 404; no sections. Track B (404-content/error-page category), not Track A. |
| `app/[lang]/products` listing | `_components/product-card`, `product-grid`, `sidebar-filters` + `_data/products.ts` |

**Partially covered pages (sections I missed):**

- **Home `/(home)`** — `how-simple-path` (`client-carousel.tsx`, `data.tsx`), `roi-calculator` (`our-service-results-card`), `trust-bar` (`tool-icons.tsx`), `banner-video`, `feature-section`, `our-service-results`
- **About** — `features-tabs` (multi-index), `industry-accordion`
- **SEO-services** — `infrastructure-products`, `feature-google-ads`, `cyber-resilience`
- **Digital-marketing-services** — `features-seo-website`, `product-resource-hub` (`featured-card`, `resource-card`), `trusted-by` (`trusted-by-list`)
- **Website-design** — `how-we-plan-carousel`, `feature-digital-marketing`, `pricing-card` (`feature-seo-website-list`)
- **LMS-system** — `features-seo-website`, `service-card`, `use-cases-data.ts`
- **Technology-lifecycle-services** — `article-carousel` (`article-list`, `client-carousel`, `client-testimonial-card`), `client-testimonials` (`client-carousel`, `client-testimonial-card`), `features-tabs` (`tab-content`, `data.ts`), `tools-and-technologies-i-use` (4 components: automation, backend-development, frontend-development, design-tools), `use-cases-data.ts`

**Components completely missed:**

| Component | Where |
|---|---|
| `JsonLd.tsx` | `components/` |
| `ballmac/marquee/index.tsx` | `components/` |
| `footer/components/copyright.tsx` | `components/layout/footer` |
| `success-card`, `partner-logo`, `compact-news-card`, `featured-news-card`, `horizontal-news-card` | `app/[lang]/consulting/_components/latest-news/` |
| `guide-card.tsx` | `app/[lang]/guides/_components/` |
| `privacy-accordion.tsx` | `app/[lang]/legal/privacy-policy/_components/` |
| `website-calculator/page.tsx` | `app/[lang]/free-tools/` |
| Partnership components | `app/[lang]/partnership/_components/` |

---

## Corrected correction to my own audit

Re-scanning the full tree revealed my earlier "share/ fully covered" claim was wrong. Unit tests exist only for a subset of `share/`. See section A (partly covered pages) and the `share/lib` list under the migrated plan's "share/" block. Also: `components/layout/mega-menu` **is** partly covered (tests exist for mobile-header expansion + lenis) — I had incorrectly said the shell was uncovered.

Also on the third pass I caught **`/services`** (the `SERVICES` hub route) — it has **no page**, so it's a 404 route. It's one of the 11 404 routes, not a page-bearing route.

---

## Global Constraints

- Test framework: Vitest (existing suite) + React Testing Library (existing component suite)
- Test source location: `share/tests/unit/` (main app tests live under `share/tests/unit/app/`), plus `tests/<category>/` for other categories
- Naming: `*.test.ts` for lib, `*.test.tsx` for components
- All UI strings come from `dictionaries/{en,vi}.json` via `useDictionary()`
- Follow `share/docs/agents/CONVENTIONS.md` and `eslint-rules.md` (existing ESLint severities + counts must stay in sync)
- **Never modify unrelated files.**
- No test may depend on a real network call or external API — mock `share/lib/api-routes.ts`/network calls where needed.

---

## Next step (immediate)

### Step 1 — Confirm scope + priorities before writing tests

Ask the user the open questions; they determine file placement and which batch runs first.

### Step 2 — Verify existing test infra is green

Run `pnpm test:unit`, `pnpm typecheck`, and `pnpm lint` to confirm the baseline, so new tests are measured against a known-good state. Fix pre-existing errors before counting new coverage.

### Step 3 — Commit the corrected audit

Commit `.same/test-coverage-audit.md` + `docs/superpowers/plans/2026-08-29-unit-test-coverage.md` as the baseline: "docs: add corrected unit-test-coverage audit".

---

## Sub-agent deployment strategy

This is a large, independent, largely mechanical task → **parallel sub-agents in batches**, each batch owning one test category and one feature area. A fresh subagent implements each task; a fresh reviewer checks before the next.

- **Batch 1 (start):** `partnership` page + all partnership components, plus `guides` (guide-card). Richest in previously-untested code, least inter-dependency.
- **Batch 2:** Home page + about page sections (highest traffic).
- **Batch 3:** `components/ui` (34 components) — subagents split the reusable primitives.
- **Batch 4:** `components/features` (17 composed sections).
- **Batch 5:** Services + products listing + 25 products.
- **Batch 6:** Blog + casestudies + consulting + legal + remaining single-page routes (ai-for, ai-roi-calculator, all-n8n, lovable-agency, free-tools/website-calculator, revops-calculator).
- **Batch 7:** `share/lib*` uncovered files + `share/types` + `share/providers` + `app/api` routes.

Each subagent receives: its exact feature list with source paths, the existing `share/tests/unit/` conventions for reference, and `CONVENTIONS.md`/`eslint-rules.md` rules to keep counts in sync.

**Verification after each batch:** `pnpm test:unit` + `pnpm typecheck` must be 0 errors, warnings ≤ baseline. Commit per batch.

**End-to-end check:** full `pnpm test:unit`, `pnpm typecheck`, `pnpm lint`.

---

## Open questions for the user

1. Per component or per section? For `components/ui` (34) and `components/features` (17): one test file per component, or one file per "section" that composes them?
2. 25 products: one test file per product page, or one test file per shared section component?
3. Order of work — start `partnership` (recommended, richest untested code), or a different first page or batch?
4. Execution method — subagent-driven or native? (writing-plans skill handoff)
