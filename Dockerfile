FROM oven/bun:alpine AS build
WORKDIR /build

COPY . .

RUN bun run build

ENV NODE_ENV=production
RUN bun compile

FROM alpine
WORKDIR /touhidurrr/uncivserver

COPY *.map .
COPY LICENSE .
COPY bunfig.toml .
COPY --from=build --chmod=+x /build/uncivserver /usr/local/bin/uncivserver

EXPOSE 1557
CMD ["uncivserver"]
