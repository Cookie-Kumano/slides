FROM node:24-trixie-slim

# Install Japanese fonts, Chromium, and utilities
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      fonts-noto-cjk \
      fonts-noto-cjk-extra \
      chromium \
      curl \
      ca-certificates \
    && fc-cache -fv \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Install Marp CLI globally
RUN npm install -g @marp-team/marp-cli

# Point Marp CLI to the system Chromium
ENV CHROME_PATH=/usr/bin/chromium

WORKDIR /workspace
