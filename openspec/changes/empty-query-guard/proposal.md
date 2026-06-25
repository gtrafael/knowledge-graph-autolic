# Proposal: Empty Query Guard

## Intent

Search queries that are empty or whitespace-only currently pass through to FTS5 and vector search without guard. FTS5 with an empty string returns all documents or undefined behavior depending on SQLite version, and an empty embedding call wastes compute. Users running `kg search ""` or `kg search "   "` get noisy, unhelpful results or runtime errors.

## Scope

### In Scope
- Add empty/whitespace guard in `Search.fulltext()` — return `[]` for empty input
- Add empty/whitespace guard in `Search.semantic()` — return `[]` for empty input
- Add tests for both guards

### Out of Scope
- Input validation on non-empty queries (length limits, special characters)
- CLI-level argument validation (covered by Opportunity 1)
- Any changes to FTS5 or sqlite-vec internals

## Capabilities

### New Capabilities
- `search-empty-query-guard`: Search methods MUST return an empty array when the query is empty or whitespace-only.

### Modified Capabilities
- None

## Approach

Add a single `if (query.trim().length === 0) return [];` guard at the top of both `fulltext()` and `semantic()` methods in `src/lib/search.ts`. This is a pure additive change — no existing valid input is affected.

## Affected Areas

| Area | Impact | Description |
|------|--------|-------------|
| `src/lib/search.ts` | Modified | Add guard clause to `fulltext()` and `semantic()` |
| `test/search.test.ts` | New | Tests for empty and whitespace-only queries |

## Risks

| Risk | Likelihood | Mitigation |
|------|------------|------------|
| Breaking existing callers expecting all-docs on empty query | Low | No existing callers pass empty queries; project uses strict TypeScript |
| FTS5 behavior varies across SQLite versions | Low | Guard short-circuits before any DB call |

## Rollback Plan

Revert the two guard lines in `src/lib/search.ts` and delete the test file. No schema or config changes.

## Dependencies

- None

## Success Criteria

- [ ] `search.fulltext("")` returns `[]`
- [ ] `search.fulltext("   ")` returns `[]`
- [ ] `search.semantic("")` returns `[]`
- [ ] `search.semantic("   ")` returns `[]`
- [ ] Non-empty queries behave identically to current behavior
- [ ] All existing tests pass
