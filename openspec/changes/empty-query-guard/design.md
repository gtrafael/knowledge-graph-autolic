# Design: Empty Query Guard

## Architecture

The guard is a **fail-fast** layer at the boundary of `Search.fulltext()` and `Search.semantic()`. It sits before any downstream call (FTS5 query, embedding, vector search), short-circuiting the entire pipeline for empty input.

```
Search.fulltext(query) ──► guard ──► [empty?] ──► return []
                                │
                                └──► store.searchFullText(query)
```

No architectural pattern is needed — this is a single-line predicate at the method entry. The `Search` class remains a thin facade over `Store` and `Embedder`.

## File Changes

| File | Action | Description |
|------|--------|-------------|
| `src/lib/search.ts` | Modify | Add guard clause to `fulltext()` and `semantic()` |
| `test/search.test.ts` | Modify | Add 4 scenario tests (empty + whitespace for each method) |

## Key Decisions

**D1. Single predicate: `query.trim().length === 0`**
- Rationale: Covers both `""` and `"   "` with one check. No regex needed.
- Consistent with the proposal's specified approach.

**D2. Return `[]` (empty array), not `null` or `undefined`**
- Rationale: Callers already use `.slice(0, limit)` and `.map()` on results. Returning `[]` is type-safe and composable.

**D3. Guard in `Search` class, not in `Store` or CLI**
- Rationale: `Search` is the public API surface. `Store.searchFullText()` and `Store.searchVector()` may be called by other consumers (e.g., MCP server). Guarding at `Search` prevents wasted FTS5/embedding work without breaking direct store usage.

## Alternatives Considered

| Alternative | Why rejected |
|-------------|-------------|
| Guard in CLI argument parsing (commander/zod) | Out of scope — `Search` is the library API used by MCP server too |
| Guard in `Store` methods | Would block direct store callers that may intentionally query all docs; wrong abstraction level |
| Return `null` sentinel | Breaks existing `.slice()` and `.map()` chains; forces null checks everywhere |

## Testing Strategy (strict TDD: red-green-triangulate-refactor)

**Phase 1 — Red:** Write 4 failing tests first:
1. `fulltext("")` returns `[]` — currently fails (FTS5 returns results or errors)
2. `fulltext("   ")` returns `[]` — currently fails
3. `semantic("")` returns `[]` — currently fails (embedding computed for nothing)
4. `semantic("   ")` returns `[]` — currently fails

**Phase 2 — Green:** Add `if (query.trim().length === 0) return [];` to both methods. All 4 tests pass.

**Phase 3 — Triangulate:** Existing tests (`semantic search returns relevant results`, `fulltext search returns exact keyword matches`) still pass — confirming non-empty queries are unaffected.

**Phase 4 — Refactor:** No refactoring needed — the change is minimal and clean.
