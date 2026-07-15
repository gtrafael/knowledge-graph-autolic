FROM node:22-slim AS build

WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    python3 \
    && rm -rf /var/lib/apt/lists/*
COPY package.json package-lock.json ./
RUN npm ci
COPY tsconfig.json ./
COPY src ./src
RUN npm run build && npm prune --omit=dev

FROM node:22-slim AS runtime

ENV KG_VAULT_PATH=/vault \
    KG_DATA_DIR=/data \
    HF_HOME=/data/huggingface \
    TRANSFORMERS_CACHE=/data/huggingface/transformers

WORKDIR /app
RUN mkdir -p /data/huggingface /vault && chown -R node:node /app /data /vault
COPY --chown=node:node --from=build /app/node_modules ./node_modules
COPY --chown=node:node --from=build /app/dist ./dist
COPY --chown=node:node package.json package-lock.json ./

USER node
VOLUME ["/data"]
ENTRYPOINT ["node", "dist/cli/index.js"]
