#!/bin/bash

# Sync documentation from Obsidian vault back to repository /docs folder
# Usage: ./scripts/sync-from-obsidian.sh [--dry-run] [--force]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOCS_DIR="${REPO_ROOT}/docs"
DRY_RUN=false
FORCE=false

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --force)
            FORCE=true
            shift
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}Running in dry-run mode (no files will be modified)${NC}"
fi

# Load environment variables (handles spaces in values)
if [ -f "${REPO_ROOT}/.env" ]; then
    # Use a more robust method that handles spaces and special characters
    set -a
    # Source the .env file, skipping comments
    while IFS= read -r line || [ -n "$line" ]; do
        # Skip empty lines and comments
        [[ -z "$line" || "$line" =~ ^[[:space:]]*# ]] && continue
        # Export the line (handles spaces in values)
        export "$line"
    done < <(grep -v '^[[:space:]]*#' "${REPO_ROOT}/.env" | grep -v '^[[:space:]]*$')
    set +a
fi

# Check required variables
if [ -z "$OBSIDIAN_VAULT_PATH" ]; then
    echo -e "${RED}Error: OBSIDIAN_VAULT_PATH not set in .env file${NC}"
    exit 1
fi

if [ ! -d "$OBSIDIAN_VAULT_PATH" ]; then
    echo -e "${RED}Error: Obsidian vault path does not exist: $OBSIDIAN_VAULT_PATH${NC}"
    exit 1
fi

# Source directory in Obsidian vault (must match sync-to-obsidian.sh)
# Can be customized via OBSIDIAN_DOCS_PATH in .env file
# Default: ${OBSIDIAN_VAULT_PATH}/islander-iam-infrastructure/docs
if [ -n "$OBSIDIAN_DOCS_PATH" ]; then
    # Use custom path from .env (can be absolute or relative to vault)
    if [[ "$OBSIDIAN_DOCS_PATH" = /* ]]; then
        # Absolute path
        VAULT_DOCS_DIR="$OBSIDIAN_DOCS_PATH"
    else
        # Relative to vault path
        VAULT_DOCS_DIR="${OBSIDIAN_VAULT_PATH}/${OBSIDIAN_DOCS_PATH}"
    fi
else
    # Default path
    VAULT_DOCS_DIR="${OBSIDIAN_VAULT_PATH}/islander-iam-infrastructure/docs"
fi

if [ ! -d "$VAULT_DOCS_DIR" ]; then
    echo -e "${RED}Error: Vault docs directory does not exist: ${VAULT_DOCS_DIR}${NC}"
    echo -e "${YELLOW}Hint: Run sync-to-obsidian.sh first to create the directory structure${NC}"
    exit 1
fi

echo -e "${GREEN}Syncing from: ${VAULT_DOCS_DIR}${NC}"
echo -e "${GREEN}Syncing to: ${DOCS_DIR}${NC}"
echo ""

# Ensure docs directory exists
if [ "$DRY_RUN" = false ]; then
    mkdir -p "$DOCS_DIR"
fi

# Function to sync a file
sync_file() {
    local source_file="$1"
    local rel_path="${source_file#$VAULT_DOCS_DIR/}"
    local target_file="${DOCS_DIR}/${rel_path}"
    local target_dir="$(dirname "$target_file")"
    
    # Create target directory
    if [ "$DRY_RUN" = false ]; then
        mkdir -p "$target_dir"
    fi
    
    # Check for conflicts
    if [ -f "$target_file" ]; then
        if [ "$target_file" -nt "$source_file" ] && [ "$FORCE" = false ]; then
            echo -e "${YELLOW}  ⚠ Conflict: ${rel_path} (repo version is newer)${NC}"
            echo -e "${YELLOW}     Use --force to overwrite, or resolve manually${NC}"
            return
        fi
    fi
    
    if [ "$DRY_RUN" = true ]; then
        echo -e "  [DRY-RUN] Would copy: ${rel_path}"
    else
        cp "$source_file" "$target_file"
        echo -e "${GREEN}  ✓ Synced: ${rel_path}${NC}"
    fi
}

# Sync all markdown files
sync_count=0
conflict_count=0

while IFS= read -r -d '' file; do
    sync_file "$file"
    if [ $? -ne 0 ]; then
        ((conflict_count++))
    else
        ((sync_count++))
    fi
done < <(find "$VAULT_DOCS_DIR" -type f -name "*.md" -print0 2>/dev/null || true)

echo ""
if [ $conflict_count -gt 0 ]; then
    echo -e "${YELLOW}Sync complete with ${conflict_count} conflicts.${NC}"
    echo -e "${YELLOW}Resolve conflicts manually or use --force to overwrite.${NC}"
else
    echo -e "${GREEN}Sync complete! Processed ${sync_count} files.${NC}"
fi

if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}This was a dry-run. Run without --dry-run to actually sync files.${NC}"
fi

