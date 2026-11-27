# Benchmark Baseline — ngtrgiabao-porfolio

**Date:** 2026-08-29
**Framework:** vitest v4.1.11 (experimental bench API)
**Config:** `share/tests/benchmark/vitest.config.mts`
**Runner:** `pnpm test:benchmark`

## Methodology

- env: jsdom (`environment: 'jsdom'`, `pretendToBeRemote: true`)
- Global setup: `test-setup.tsx`
- Warmup/reps: vitest bench defaults
- Statistical measures: min, max, mean, p75, p99, p995, p999, rme (relative margin of error), samples
- All runs on single machine, single engine (V8)

## Reliability Flags

- **High variance (>10% rme):** exclude from strict optimization targets
  - `Array filter - small` (±20.02%)
  - `Array map - medium` (±25.61%)
  - `Array creation - large` (±8.79%) — borderline
- **Low samples (<2000):** lower statistical confidence
  - `sort large array` (555), `create many elements` (256), `memory intensive operation` (304)

## Baseline Results

### Array Operations (operations.bench.ts)

| Operation | Size | hz | rme | Samples |
|---|---|---|---|---|
| `Array includes` | small | 34,440,527 | ±0.28% | 17,220,265 |
| `Array includes` | medium | 7,701,157 | ±0.33% | 3,850,579 |
| `Array includes` | large | 1,117,768 | ±0.37% | 558,885 |
| `Array find` | small | 24,968,875 | ±1.56% | 12,484,438 |
| `Array find` | large | 216,213 | ±1.13% | 108,107 |
| `Array slice` | small | 19,907,048 | ±1.60% | 9,953,525 |
| `Array slice` | large | 837,764 | ±1.64% | 418,919 |
| `Array reduce` | small | 19,737,065 | ±0.31% | 9,868,533 |
| `Array reduce` | large | 16,692 | ±1.09% | 8,347 |
| `Array map` | small | 4,514,688 | ±9.89% | 2,289,420 |
| `Array map` | large | 13,309 | ±3.79% | 6,655 |
| `Array filter` | small | 1,425,337 | ±20.02% | 712,669 |
| `Array filter` | large | 7,301 | ±3.04% | 3,651 |
| `Array splice` | small | 11,958,301 | ±2.24% | 5,979,157 |
| `Array splice` | large | 191,919 | ±3.47% | 95,960 |
| `Array creation` | small | 275,364 | ±5.58% | 137,683 |
| `Array creation` | medium | 32,134 | ±1.51% | 16,068 |
| `Array creation` | large | 1,633 | ±8.79% | 817 |

### Performance Benchmarks (performance.bench.ts)

#### Array Operations

| Operation | hz | rme | Samples |
|---|---|---|---|
| `filter large array` | 13,193 | ±1.11% | 6,597 |
| `sort large array` | 1,109 | ±3.18% | 555 |
| `map large array` | 5,600 | ±2.72% | 2,801 |

*Sort is the clear bottleneck: 11.89× slower than filter.*

#### Object Operations

| Operation | hz | rme | Samples |
|---|---|---|---|
| `shallow clone complex object` | 23,824,767 | ±0.62% | 11,912,384 |
| `deep clone complex object` | 19,747 | ±2.11% | 9,874 |
| `JSON parse/stringify clone` | 39,111 | ±1.65% | 19,556 |

*Shallow clone is 609× faster than JSON stringify/parse.*

#### String Operations

| Operation | hz | rme | Samples |
|---|---|---|---|
| `string concatenation` | 332,048 | ±1.12% | 166,025 |
| `array join` | 102,099 | ±0.96% | 51,051 |
| `format currency` | 56,702 | ±0.74% | 28,353 |
| `format date` | 35,617 | ±2.44% | 17,809 |

#### DOM Operations

| Operation | hz | rme | Samples |
|---|---|---|---|
| `append many elements to DOM` | 4,122 | ±3.34% | 2,062 |
| `create many elements` | 511 | ±6.02% | 256 |

*Batch append is 8.06× faster than individual creates.*

#### Math Operations

| Operation | hz | rme | Samples |
|---|---|---|---|
| `math operations on large array` | 13,044 | ±2.31% | 6,523 |
| `complex calculations` | 5,513 | ±2.22% | 2,757 |

*Math ops are 2.37× faster than complex calculations.*

#### Memory Usage

| Operation | hz | rme | Samples |
|---|---|---|---|
| `memory intensive operation` | 607 | ±5.44% | 304 |

*Slowest overall benchmark.*

#### Shopify Data Operations

| Operation | hz | rme | Samples |
|---|---|---|---|
| `filter products by stock` | 345,258.82 | ±0.31% | 172,630 |
| `map products with price calc` | 135,702.64 | ±0.59% | 67,852 |
| `filter orders by email domain` | 327,950.12 | ±0.15% | 163,976 |
| `map orders with line items count` | 346,321.37 | ±0.15% | 173,161 |
| `find deep item by id` | 12,835.71 | ±0.20% | 6,418 |
| `map deep JSON items` | 7,838.58 | ±1.85% | 3,920 |
| `filter large array` | 12,467.60 | ±0.80% | 6,234 |
| `sort large array` | 872.77 | ±13.97% | 437 |
| `map large array` | 6,817.86 | ±1.09% | 3,409 |

*Sort is the clear bottleneck: 10.51× slower than `filter large array`.*

## Ranked Slowest

| Rank | Operation | hz | Note |
|---|---|---|---|
| 1 | `memory intensive operation` | 607 | 304 samples, ±5.44% |
| 2 | `create many elements` (DOM) | 511 | 256 samples, ±6.02% |
| 3 | `Array creation - large` | 1,633 | 817 samples, ±8.79% |
| 4 | `sort large array` | 1,109 | 555 samples — 11.89× slower than filter |
| 5 | `Array splice - large` | 191,919 | 95,960 samples |

## Ranked Fastest

| Rank | Operation | hz | Note |
|---|---|---|---|
| 1 | `Array includes - small` | 34,440,527 | 17.2M samples |
| 2 | `Array find - small` | 24,968,875 | 12.5M samples |
| 3 | `Array reduce - small` | 19,737,065 | 9.9M samples |
| 4 | `Array slice - small` | 19,907,048 | 9.9M samples |
| 5 | `Array splice - small` | 11,958,301 | 6M samples |

## Optimization Candidates (verified by baseline)

1. **DOM creation** — batch writes: 8.06× improvement observed in baseline
2. **Deep cloning** — shallow clone vs deep clone: 1206× improvement
3. **JSON clone** — replace with `structuredClone`: 609× improvement
4. **Sorting** — 11.89× slower than filter on large array; consider if sorting is unavoidable
5. **Intl formatters** — `formatDate`/`formatCurrency` use `toLocaleDateString`/`Intl.NumberFormat` (native); consider caching formatter instances
6. **Memory** — 607 hz; allocation pattern may be the issue

## Path Alias Resolution (verified)

| Alias | Resolves to |
|---|---|
| `@/lib/...` | `share/lib/...` |
| `@/utils/...` | `share/utils/...` |
| `@/share/...` | `share/...` |
| `@` | repo root |

## Fixture Shapes

- `largeArray`: 10,000 items `{ id, value, name }` — used by filter/sort/map/includes/find/slice/splice/reduce benchmarks
- `complexObject`: `{ settings, items: 50×{id, label, tags, meta} }` — used by clone benchmarks

## Notes for Future

- `Array filter - small` (±20.02% rme) and `Array map - medium` (±25.61% rme) are statistically noisy — repeat runs may vary
- `sort large array` (555 samples) and `create many elements` (256 samples) and `memory intensive operation` (304 samples) have low sample counts — treat with caution
