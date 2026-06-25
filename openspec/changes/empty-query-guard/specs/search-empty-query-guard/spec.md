# Search Empty Query Guard

## ADDED Requirements

### Requirement: Empty query guard in fulltext search

When `Search.fulltext()` receives an empty or whitespace-only query string, it MUST return an empty array without executing any database query.

**Scenarios**

#### Scenario: empty string returns empty array
- **Given** a search instance with indexed documents
- **When** `fulltext("")` is called
- **Then** the method returns `[]`
- **And** no query is sent to the FTS5 index

#### Scenario: whitespace-only string returns empty array
- **Given** a search instance with indexed documents
- **When** `fulltext("   ")` is called
- **Then** the method returns `[]`
- **And** no query is sent to the FTS5 index

#### Scenario: non-empty query proceeds normally
- **Given** a search instance with indexed documents
- **When** `fulltext("example")` is called
- **Then** the method executes the FTS5 query and returns matching results
- **And** behavior is identical to the current implementation

### Requirement: Empty query guard in semantic search

When `Search.semantic()` receives an empty or whitespace-only query string, it MUST return an empty array without invoking the embedding model.

**Scenarios**

#### Scenario: empty string returns empty array
- **Given** a search instance with an embedding model configured
- **When** `semantic("")` is called
- **Then** the method returns `[]`
- **And** no embedding is computed

#### Scenario: whitespace-only string returns empty array
- **Given** a search instance with an embedding model configured
- **When** `semantic("   ")` is called
- **Then** the method returns `[]`
- **And** no embedding is computed

#### Scenario: non-empty query proceeds normally
- **Given** a search instance with an embedding model configured
- **When** `semantic("example")` is called
- **Then** the method computes an embedding and returns matching results
- **And** behavior is identical to the current implementation
