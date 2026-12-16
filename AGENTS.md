# AGENTS.md

## 役が読む項目（OpenCode の lead ほか）

- verify コマンド: `pnpm verify`（型検査 → テスト → サイトのビルド。CI と同じ内容）。
- 層（依存の向き）: `packages/domain` は何も import しない。`packages/contracts` は `domain` を、`packages/application` は `contracts` と `domain` を、`apps/site` は 3 つを import する。逆向きには import しない。
- 契約の層: `packages/contracts`（API の Zod スキーマと型。画面とサーバーが共有する）と `apps/site/migrations/`（D1 のスキーマ）。
- `master` への push で `.github/workflows/deploy.yml` が本番にデプロイする。マージがそのままデプロイになるので、マージは人が決める。
- 作業メモは `.task/`、検証の証拠は `.evidence/`、再現ファイルは `.review/` に置く（gitignore）。
- worktree の `.env` と `apps/site/.env` には `scripts/worktree-setup.sh` が無効な `CLOUDFLARE_API_TOKEN` を書く。worktree から Cloudflare の本番は操作できない。dry-run と `wrangler dev` は動く。
