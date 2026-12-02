FROM node:24-bookworm

RUN apt-get update && apt-get install -y \
    build-essential \
    pkg-config \
    libssl-dev \
    ca-certificates \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

USER node

ENV PATH="/home/node/.cargo/bin:/home/node/.laravel/bin:${PATH}"

RUN curl -fsSL https://sh.rustup.rs | sh -s -- -y

RUN curl -fsSL https://laravel.com/install.sh | sh

WORKDIR /workspace
