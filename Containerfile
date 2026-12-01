ARG NODE_VERSION=26
ARG NONAME_REF=main

FROM docker.io/library/node:${NODE_VERSION}-alpine AS builder

ARG NONAME_REF

COPY --from=ghcr.io/pnpm/pnpm:12-alpine /opt/pnpm /opt/pnpm
RUN ln -s /opt/pnpm/pnpm /usr/local/bin/pnpm && \
    apk add --no-cache git

WORKDIR /src

RUN git clone --depth=1 --filter=blob:none --no-checkout --sparse --branch "${NONAME_REF}" \
        https://github.com/libnoname/noname.git . && \
    git sparse-checkout set packages/server && \
    git checkout

RUN --mount=type=cache,id=pnpm,target=/pnpm/store \
    pnpm --filter @noname/server install --store-dir /pnpm/store --frozen-lockfile && \
    pnpm --filter @noname/server build && \
    pnpm --filter @noname/server deploy --prod --store-dir /pnpm/store --frozen-lockfile /prod

FROM docker.io/library/node:${NODE_VERSION}-alpine AS runner

ENV NODE_ENV=production \
    PORT=8082

WORKDIR /app

COPY --from=builder --chown=node:node /prod ./

USER node
EXPOSE 8082

CMD ["node", "dist/cli.js"]
