# Documentation Sync Strategy

This document describes the bidirectional synchronization strategy between the repository `/docs` folder and your Obsidian vault.

## Overview

The sync mechanism allows you to:
- **Sync to Obsidian**: Push documentation from the repository to your vault for organization and AI-assisted editing
- **Sync from Obsidian**: Pull documentation back from your vault to the repository

## File Mapping

### Repository Structure
```
/docs/
├── file1.md
├── file2.md
└── subfolder/
    └── file3.md
```

### Obsidian Vault Structure
```
{VAULT_PATH}/islander-iam-infrastructure/docs/
├── file1.md
├── file2.md
└── subfolder/
    └── file3.md
```

The directory structure is preserved during sync. The base path in Obsidian is configurable via the `OBSIDIAN_DOCS_PATH` environment variable in your `.env` file.

**Default path:**
```
{VAULT_PATH}/islander-iam-infrastructure/docs/
```

**Customization:** Set `OBSIDIAN_DOCS_PATH` in your `.env` file:
- Relative path (to vault): `islander-iam-infrastructure/docs` or `Projects/islander-iam-infrastructure/docs`
- Absolute path: `/absolute/path/to/docs`

## Sync Direction

### Repository → Obsidian (`sync-to-obsidian.sh`)

**When to use:**
- After creating or updating documentation in the repository
- Before starting an AI-assisted documentation session in Obsidian
- To ensure your vault has the latest repository documentation

**Behavior:**
- Copies all `.md` files from `/docs` to the vault
- Skips files if the vault version is newer (prevents overwriting recent edits)
- Creates the target directory structure if it doesn't exist
- Preserves relative paths and subdirectories

**Usage:**
```bash
# Dry run (preview changes)
./scripts/sync-to-obsidian.sh --dry-run

# Actual sync
./scripts/sync-to-obsidian.sh
```

### Obsidian → Repository (`sync-from-obsidian.sh`)

**When to use:**
- After editing documentation in Obsidian
- After AI-assisted documentation generation in Obsidian
- To bring vault changes back into the repository

**Behavior:**
- Copies all `.md` files from the vault to `/docs`
- Detects conflicts when the repository version is newer
- Requires `--force` flag to overwrite newer repository files
- Preserves relative paths and subdirectories

**Usage:**
```bash
# Dry run (preview changes)
./scripts/sync-from-obsidian.sh --dry-run

# Actual sync (with conflict detection)
./scripts/sync-from-obsidian.sh

# Force sync (overwrite conflicts)
./scripts/sync-from-obsidian.sh --force
```

## Conflict Resolution

### Conflict Detection

A conflict occurs when:
1. The same file exists in both locations
2. The repository version has been modified more recently than the vault version
3. You attempt to sync from Obsidian without the `--force` flag

### Resolution Strategies

#### Strategy 1: Timestamp-Based (Default)
- The sync scripts compare file modification times
- Newer files are preserved by default
- Conflicts are reported but not automatically resolved

#### Strategy 2: Manual Resolution
1. Review conflicts reported by `sync-from-obsidian.sh`
2. Manually compare files:
   ```bash
   diff docs/file.md {VAULT_PATH}/Projects/islander-iam-infrastructure/docs/file.md
   ```
3. Edit the desired version
4. Re-run sync with `--force` if needed

#### Strategy 3: Force Overwrite
- Use `--force` flag to overwrite conflicts
- **Warning**: This will lose changes in the overwritten file
- Always review changes with `--dry-run` first

### Best Practices

1. **Regular Sync**: Sync frequently to minimize conflicts
2. **One-Way Workflow**: Choose a primary location for editing:
   - **Option A**: Edit in repository, sync to Obsidian for AI assistance
   - **Option B**: Edit in Obsidian, sync to repository for version control
3. **Git Integration**: Commit repository changes before syncing to Obsidian
4. **Backup**: Keep your Obsidian vault backed up (Obsidian sync, git, etc.)

## File Filtering

Currently, the sync scripts only process `.md` (Markdown) files. This ensures:
- Only documentation files are synced
- Configuration files and other formats are excluded
- Obsidian-specific files (like `.obsidian/`) are not affected

To include other file types, modify the `find` command in the sync scripts:
```bash
# Example: Include .txt files
find "$DOCS_DIR" -type f \( -name "*.md" -o -name "*.txt" \) -print0
```

## Excluded Files

The following are **not** synced:
- Non-markdown files (`.json`, `.yaml`, `.png`, etc.)
- Hidden files (starting with `.`)
- Files in `.obsidian/` directory (Obsidian configuration)
- Files in `.git/` directory (Git metadata)

## Customization

### Changing the Documentation Path

Set the `OBSIDIAN_DOCS_PATH` variable in your `.env` file:

```bash
# Relative to vault path (default)
OBSIDIAN_DOCS_PATH=islander-iam-infrastructure/docs

# Custom relative path
OBSIDIAN_DOCS_PATH=Projects/islander-iam-infrastructure/docs

# Absolute path
OBSIDIAN_DOCS_PATH=/absolute/path/to/docs
```

**Note:** After changing `OBSIDIAN_DOCS_PATH`, both sync scripts will automatically use the new path. No script editing required.

### Changing File Patterns

Modify the `find` command in both scripts to include/exclude different file types or patterns.

### Adding Pre/Post Sync Hooks

You can extend the scripts to run custom commands before or after syncing:
```bash
# Example: Run before sync
pre_sync_hook() {
    echo "Running pre-sync tasks..."
    # Your custom commands here
}

# Example: Run after sync
post_sync_hook() {
    echo "Running post-sync tasks..."
    # Your custom commands here
}
```

## Troubleshooting

### "Vault path does not exist"
- Verify `OBSIDIAN_VAULT_PATH` in your `.env` file
- Ensure the path is absolute (not relative)
- Check that the vault directory is accessible

### "Docs directory does not exist"
- Ensure the `/docs` folder exists in the repository root
- Create it if needed: `mkdir -p docs`

### "Permission denied"
- Check file permissions on both source and target directories
- Ensure you have read/write access to the Obsidian vault

### Files not syncing
- Check that files have `.md` extension
- Verify files are not excluded by the find pattern
- Run with `--dry-run` to see what would be synced

## Automation

### Git Hooks (Optional)

You can set up git hooks to automatically sync:

**Pre-commit hook** (sync to Obsidian before commit):
```bash
#!/bin/bash
# .git/hooks/pre-commit
./scripts/sync-to-obsidian.sh
```

**Post-commit hook** (sync from Obsidian after commit):
```bash
#!/bin/bash
# .git/hooks/post-commit
./scripts/sync-from-obsidian.sh
```

### Scheduled Sync (Optional)

Use cron or a task scheduler to run syncs periodically:
```bash
# Example: Sync to Obsidian every hour
0 * * * * cd /path/to/repo && ./scripts/sync-to-obsidian.sh
```

## Security Considerations

1. **`.env` file**: Never commit the `.env` file containing your API key
2. **Vault access**: Ensure your Obsidian vault has appropriate access controls
3. **Script permissions**: Keep sync scripts executable only for trusted users
4. **Backup**: Regularly backup both repository and vault

