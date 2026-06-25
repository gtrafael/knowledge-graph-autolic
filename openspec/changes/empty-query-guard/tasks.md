# Tasks: Empty Query Guard

## Review Workload Forecast

| Field | Value |
|-------|-------|
| Estimated changed lines | ~25 |
| 400-line budget risk | Low |
| Chained PRs recommended | No |
| Suggested split | Single PR |
| Delivery strategy | auto-chain |
| Chain strategy | pending |

Decision needed before apply: No
Chained PRs recommended: No
Chain strategy: pending
400-line budget risk: Low

## Phase 1: Red — Write Failing Tests

- [x] 1.1 In `test/search.test.ts`, add `fulltext returns empty array for empty string` — calls `search.fulltext("")`, asserts `results.length === 0`
- [x] 1.2 In `test/search.test.ts`, add `fulltext returns empty array for whitespace-only` — calls `search.fulltext("   ")`, asserts `results.length === 0`
- [x] 1.3 In `test/search.test.ts`, add `semantic returns empty array for empty string` — calls `search.semantic("")`, asserts `results.length === 0`
- [x] 1.4 In `test/search.test.ts`, add `semantic returns empty array for whitespace-only` — calls `search.semantic("   ")`, asserts `results.length === 0`
- [x] 1.5 Run `npx vitest run test/search.test.ts` to confirm all 4 new tests fail (RED)

## Phase 2: Green — Implement Guard Clauses

- [x] 2.1 In `src/lib/search.ts`, add `if (query.trim().length === 0) return [];` as first line of `fulltext()`
- [x] 2.2 In `src/lib/search.ts`, add `if (query.trim().length === 0) return [];` as first line of `semantic()`
- [x] 2.3 Run `npx vitest run test/search.test.ts` to confirm all 4 new tests pass (GREEN)

## Phase 3: Triangulate — Verify No Regression

- [x] 3.1 Run `npx vitest run test/search.test.ts` to confirm existing tests still pass
- [x] 3.2 Run `npx vitest run` to confirm all 12 test files pass (91 tests total)
