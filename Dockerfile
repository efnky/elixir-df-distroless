# --- build: mix release (debian builder) ---
FROM hexpm/elixir:1.18.4-erlang-27.3.4.2-debian-bookworm-20250630-slim AS build
ENV MIX_ENV=prod
WORKDIR /app
RUN mix local.hex --force && mix local.rebar --force
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
RUN mix deps.compile
COPY lib lib
RUN mix release

# --- runtime: distroless/cc (glibc + libstdc++/libgcc); BEAM için libssl/crypto/ncurses kopyalanır ---
FROM gcr.io/distroless/cc-debian12:nonroot
WORKDIR /app
ENV MIX_ENV=prod PORT=4000
# BEAM'in ihtiyaç duyduğu, distroless/cc'de olmayan paylaşımlı kütüphaneler:
COPY --from=build /usr/lib/x86_64-linux-gnu/libssl.so.3 /usr/lib/x86_64-linux-gnu/
COPY --from=build /usr/lib/x86_64-linux-gnu/libcrypto.so.3 /usr/lib/x86_64-linux-gnu/
COPY --from=build /usr/lib/x86_64-linux-gnu/libtinfo.so.6 /usr/lib/x86_64-linux-gnu/
COPY --from=build /usr/lib/x86_64-linux-gnu/libncursesw.so.6 /usr/lib/x86_64-linux-gnu/
COPY --from=build /app/_build/prod/rel/app ./
EXPOSE 4000
CMD ["bin/app", "start"]
