#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)

docker run --rm \
  --mount "type=bind,src=$repo_root,dst=/src,readonly" \
  --workdir /work \
  node:22-slim \
  sh -c 'apt-get update && apt-get install -y --no-install-recommends build-essential python3 && cp /src/package.json /src/package-lock.json /src/tsconfig.json . && cp -R /src/src /src/test . && npm ci && npm run build && npm test -- test/graph.test.ts && node dist/cli/index.js --help'
