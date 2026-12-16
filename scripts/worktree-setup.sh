#!/bin/sh
set -eu
cd "$(git rev-parse --show-toplevel)"

# worktree からは Cloudflare に届かせない。本番操作はメインの checkout から行う。
if [ -f .git ]; then
  for dir in . apps/site; do
    if ! grep -qs '^CLOUDFLARE_API_TOKEN=' "$dir/.env"; then
      printf '\nCLOUDFLARE_API_TOKEN=worktree-has-no-cloudflare-access\n' >> "$dir/.env"
      echo "$dir/.env に無効な CLOUDFLARE_API_TOKEN を書きました（この worktree から本番は操作できません）"
    fi
  done
fi

pnpm install --frozen-lockfile
