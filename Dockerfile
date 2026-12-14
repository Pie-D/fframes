FROM rust:1-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    CARGO_HOME=/cargo-home \
    CARGO_TARGET_DIR=/target-cache \
    CARGO_TERM_COLOR=always

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    pkg-config \
    clang \
    libclang-dev \
    llvm \
    cmake \
    ninja-build \
    git \
    curl \
    ca-certificates \
    yasm \
    nasm \
    ffmpeg \
    libx264-dev \
    libx265-dev \
    libopus-dev \
    libvpx-dev \
    libasound2-dev \
    libvulkan1 \
    libvulkan-dev \
    libgl1 \
    libgl1-mesa-dev \
    libgles2-mesa-dev \
    mesa-common-dev \
    libssl-dev \
    libfontconfig1-dev \
    libwayland-dev \
    libxkbcommon-dev \
    libx11-dev \
    libxcursor-dev \
    libxrandr-dev \
    libxi-dev \
    && rm -rf /var/lib/apt/lists/*

RUN rustup component add rustfmt clippy \
    && mkdir -p /cargo-home /target-cache /workspace \
    && chmod -R 0777 /cargo-home /target-cache

WORKDIR /workspace
