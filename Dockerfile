FROM rust:1-trixie AS build
WORKDIR /src
COPY . .
RUN cargo build --release --locked --bin hoyoverse-api

FROM gcr.io/distroless/cc-debian13:nonroot
COPY --from=build /src/target/release/hoyoverse-api /usr/local/bin/hoyoverse-api
# config.toml is read from the working directory; mount it at /app/config.toml.
WORKDIR /app
EXPOSE 3939
ENTRYPOINT ["/usr/local/bin/hoyoverse-api"]
