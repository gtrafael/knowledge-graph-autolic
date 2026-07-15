# Obsidian Evidence Runtime Branch

`build/obsidian-evidence-runtime` provides a reviewable Node 22 build and container runtime for downstream validation by `obsidian-evidence`. It starts from upstream commit `1d2481ece87807f2f695b8853a790b8c8aa62b29` and does not include unrelated fork history.

## Upstream Failure

A clean install at the base commit fails `npm run build` in four areas:

| Area | Representative error |
|---|---|
| Transformers declarations | `TS2416: Property 'batch_decode' ... is not assignable` |
| Embedder pipeline | `TS2590: Expression produces a union type that is too complex to represent` |
| Graphology imports | `TS2709: Cannot use namespace 'Graph' as a type` and non-constructable/non-callable imports |
| Zod 4 record | `TS2554: Expected 2-3 arguments, but got 1` |

## Provenance

The source fixes were reconstructed from, and minimized against, fork commit `8caeb8528e187de23284bf4ad9ed059ccde0b52d`. The branch does not cherry-pick that commit: its model-cache changes belong to the Docker work unit, while its source changes are retained only where the clean compiler reproduces a failure.

The multistage image is based on useful packaging ideas in `13fba55bee870a39369b37d72d59cb01ab39e633` and `8caeb8528e187de23284bf4ad9ed059ccde0b52d`. Documentation commits `18e4a8778e06813cbfd6f5b884042cb1059c545f` and `fff5f6979ccc24372e53bf0a093956fc6f866ab9`, tooling commit `59eb2f071123ff20f64ea6c1826c85723e1b0ec8`, and search change `9eacb6546f92d78e51b7e281fedd3a165e741936` are not ancestors of this branch.

## Validation

Validation status on 2026-07-15:

| Check | Result |
|---|---|
| Host `npm run build` | Passed with Node `v24.17.0` and npm `12.0.1` |
| Host `node dist/cli/index.js --help` | Passed; the compiled CLI listed all commands |
| Clean Node 22 build test | Passed in `node:22-slim`: clean `npm ci`, TypeScript build, 11 Graphology tests, and compiled CLI help |
| Embedder boundary | Passed all 3 existing embedder tests in `node:22-slim`; this downloaded `Xenova/all-MiniLM-L6-v2` into the disposable test container |
| Docker image | Built `knowledge-graph-autolic:obsidian-evidence-runtime-1d2481e` for Linux amd64; compiled CLI help passed |
| MCP boundary | Raw initialize and `tools/list` passed in the runtime image and returned all 14 tools |
| Runtime identity | Image config uses `node`; in-container `id` reported `uid=1000(node) gid=1000(node)` |

These focused checks validate the modified compile and runtime boundaries. They
do not replace the complete downstream knowledge-graph fixture matrix.

Run the clean Node 22 install, build, focused Graphology test, and compiled CLI
check. It installs the native build prerequisites required when a dependency
has no matching prebuilt binary:

```sh
npm run test:build:node22
```

Build and inspect the runtime image without a vault or model download:

```sh
docker build -t knowledge-graph:obsidian-evidence .
docker run --rm knowledge-graph:obsidian-evidence --help
```

These checks prove dependency installation, TypeScript compilation, the Graphology runtime boundary, and compiled CLI startup. The complete upstream test suite currently downloads the embedding model and is therefore recorded separately rather than treated as a deterministic build check. Neither check establishes full knowledge-graph acceptance. Indexing, FTS, semantic/model-cache behavior, graph commands, JSON validity, fresh/existing databases, and fixture immutability remain downstream fixture validation responsibilities.

## Upstream Tracking

Known upstream contribution records reviewed before this branch include Zod issues #2 and #7, Zod PR #4, LICENSE issue #8, and Docker PR #11. No Graphology or Transformers/embedder compilation duplicate was found across open and closed issues and pull requests, so the focused failure is tracked in [upstream issue #12](https://github.com/obra/knowledge-graph/issues/12).
