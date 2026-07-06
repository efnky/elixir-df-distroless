# elixir-df-distroless 🔴

Bölüm 4 — Dockerfile base / libc / port.

`mix release` → runtime `gcr.io/distroless/cc-debian12` (glibc). BEAM'in gerektirdiği
libssl/libcrypto/libtinfo/libncursesw kütüphaneleri builder'dan kopyalanır. EXPOSE 4000.
Beklenen 🔴: glibc trusted-source eşleşmesini (komuta'nın distroless base'i glibc-trusted sayıp
inject davranışını) doğrula; pod sağlıklı.

- Dil/Framework: Elixir 1.18 / Plug+Cowboy (mix release)
- Bağımlılık: plug_cowboy; distroless/cc + kopyalanan .so'lar
- Mimari: Monolit · Build: Kaniko + sağlanan Dockerfile · Port: 4000 (EXPOSE) · libc: glibc (distroless)
