# islander-iam-infrastructure

Lightweight documentation and tooling for syncing project docs to an Obsidian vault.

## Why Obsidian

Store extensive project documentation in the connected Obsidian vault. It keeps feature development history and evolving notes out of the repo.

Only strictly project setup related docs should remain in this repository.

## Obsidian vault workflows

Pick the workflow that fits how you work:

- Write in the repo, sync to the vault:

```
./scripts/sync-to-obsidian.sh --dry-run
./scripts/sync-to-obsidian.sh
```

- Write in the vault, sync back to the repo:

```
./scripts/sync-from-obsidian.sh --dry-run
./scripts/sync-from-obsidian.sh --force
```

- Use the Obsidian MCP server via coding agents (Codex, Claude Code) or Cursor/VSCode. See [`docs/mcp-usage.md`](docs/mcp-usage.md) for a quick workflow refresher on the available MCP servers.

## Quick setup

1. Copy `.env.template` to `.env`.
2. Set `OBSIDIAN_VAULT_PATH` and `OBSIDIAN_API_KEY`.
3. Optional: set `OBSIDIAN_DOCS_PATH` to customize the vault sync target.

See `docs/obsidian-setup.md` for full Obsidian setup details.

## Devbox environment

Currently, the devbox environment is configured to use the global devbox.json file at the repository root. The usage is optional!

To enter the devbox environment:

```
devbox shell
```
