FROM dhi.io/bun:1-alpine-dev AS build
WORKDIR /build

COPY . .

RUN bun run build

ENV NODE_ENV=production
RUN bun compile

FROM dhi.io/alpine-base:3.24
WORKDIR /touhidurrr/uncivserver

COPY *.map .
COPY LICENSE .
COPY bunfig.toml .
COPY --from=build /usr/lib/libgcc_s.so.1* /usr/lib/
COPY --from=build /usr/lib/libstdc++.so.6* /usr/lib/
COPY --from=build --chmod=+x /build/uncivserver /usr/local/bin/uncivserver

EXPOSE 1557
CMD ["uncivserver"]
