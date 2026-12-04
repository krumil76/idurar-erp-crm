FROM node:20.9.0-bookworm-slim AS build

WORKDIR /app/backend

COPY backend/package*.json ./
RUN npm ci

COPY backend/ ./
COPY shared/ ../shared/

RUN node node_modules/typescript/lib/tsc.js -p tsconfig.build.json && node scripts/copy-assets.mjs

FROM node:20.9.0-bookworm-slim AS production

RUN npm install -g npm@10.9.11 \
    && mkdir -p /tmp/cross-spawn-fix \
    && npm install --prefix /tmp/cross-spawn-fix --no-save cross-spawn@7.1.2 \
    && cp -a /tmp/cross-spawn-fix/node_modules/cross-spawn /usr/local/lib/node_modules/npm/node_modules/ \
    && rm -rf /tmp/cross-spawn-fix
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

ENV NODE_ENV=production
WORKDIR /app/backend

COPY backend/package*.json ./
RUN npm ci --omit=dev

COPY --from=build /app/backend/dist ./dist

EXPOSE 8888

USER node

CMD ["npm", "start"]
