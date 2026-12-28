FROM public.ecr.aws/docker/library/node:22-alpine AS build
RUN apk add --no-cache git ca-certificates && corepack enable
WORKDIR /app
ARG UPSTREAM_COMMIT=b16a0efe4d7e2707b56f8ccb02387fd2a9d2eddf
RUN git clone https://github.com/wide-trace/open-higgsfield.git . && git checkout --detach "$UPSTREAM_COMMIT" && rm -rf .git
COPY overlay/ ./
RUN pnpm install --frozen-lockfile && pnpm build && pnpm prune --prod

FROM public.ecr.aws/docker/library/node:22-alpine
RUN apk add --no-cache ca-certificates wget
WORKDIR /app
ENV NODE_ENV=production PORT=3000 DATA_DIR=/data HF_API_BASE_URL=https://api.higgsfield.ai NEXT_PUBLIC_SITE_URL=https://higgsfield.technedigital.com.br PUBLIC_BASE_URL=https://higgsfield.technedigital.com.br
COPY --from=build /app ./
COPY gateway.cjs start.sh /app/
RUN chmod +x /app/start.sh && mkdir -p /data/uploads && test -f /app/gateway.cjs && test -f /app/start.sh
VOLUME ["/data"]
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=5s --retries=5 CMD wget -qO- http://127.0.0.1:3000/health || exit 1
CMD ["/app/start.sh"]
