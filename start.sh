#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -f .env ]; then
  cp .env.example .env
  SECRET=$(head -c 16 /dev/urandom | xxd -ps)
  sed -i "s/your_32_char_hex_secret_here/$SECRET/" .env
  echo "Created .env with a random secret."
  echo "Register with @MTProxybot and add TAG to .env"
fi

docker compose up -d
echo "MTProxy running on port $(grep ^PORT= .env | cut -d= -f2)"
