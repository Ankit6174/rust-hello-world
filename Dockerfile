# Stage 1: Build the release binary
FROM rust:1-slim AS builder

WORKDIR /app

COPY Cargo.toml ./
COPY src ./src

RUN cargo build --release

# Stage 2: Minimal runtime image
FROM debian:bookworm-slim

RUN useradd --create-home --shell /bin/bash appuser

COPY --from=builder /app/target/release/rust_deployment /usr/local/bin/rust_deployment

USER appuser

EXPOSE 3000
ENV PORT=3000

CMD ["rust_deployment"]
