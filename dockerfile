FROM caddy:alpine-builder AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/duckdns

FROM caddy:latest-alpine

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
