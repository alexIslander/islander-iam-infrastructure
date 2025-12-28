# Repository Guidelines

## Project Structure & Module Organization
- `docs/` contains the Markdown docs and supporting assets (for example, screenshots) synced with Obsidian.
- `scripts/` holds the bash sync utilities like `sync-to-obsidian.sh` and `sync-from-obsidian.sh`.
- `devbox.json` defines the dev environment (Python 3.12 + uv) and loads `.env` values.
- `.env.template` is the starting point for local configuration; `.env` is gitignored.
- No application source code or automated tests live here; this repo is primarily documentation and tooling.

## Build, Test, and Development Commands
- `devbox shell` enters the devbox environment with Python/uv and `.env` variables loaded.
- `./scripts/sync-to-obsidian.sh --dry-run` previews syncing `docs/` into the vault.
- `./scripts/sync-to-obsidian.sh` performs the actual sync to the vault.
- `./scripts/sync-from-obsidian.sh --dry-run` previews syncing vault edits back into `docs/`.
- `./scripts/sync-from-obsidian.sh --force` overwrites repo files when vault copies should win.

## Coding Style & Naming Conventions
- Documentation is Markdown; keep headings short and use fenced code blocks for commands.
- Prefer kebab-case for new doc filenames; keep existing names intact.
- Shell scripts are bash; follow the local style in `scripts/` when editing.

## Testing Guidelines
- No automated test suite is defined.
- Validate changes by running sync scripts with `--dry-run` before real syncs.

## Commit & Pull Request Guidelines
- Git history only shows an "Initial commit", so no established message convention exists.
- Use concise, imperative commit subjects until a standard is adopted.
- PRs should include a brief summary, validation steps (for example, dry-run output), and note any `.env` changes (never commit secrets).

## Security & Configuration Tips
- Set `OBSIDIAN_VAULT_PATH` and `OBSIDIAN_API_KEY` in `.env` based on `.env.template`.
- Optionally set `OBSIDIAN_DOCS_PATH` to customize the vault sync target.
