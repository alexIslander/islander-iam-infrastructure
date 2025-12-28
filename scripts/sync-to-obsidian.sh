#!/bin/bash

# Sync documentation from repository /docs folder to Obsidian vault
# Usage: ./scripts/sync-to-obsidian.sh [--dry-run]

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

# Parse arguments
if [[ "$1" == "--dry-run" ]]; then
    DRY_RUN=true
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

if [ ! -d "$DOCS_DIR" ]; then
    echo -e "${RED}Error: Docs directory does not exist: $DOCS_DIR${NC}"
    exit 1
fi

# Target directory in Obsidian vault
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

echo -e "${GREEN}Syncing from: ${DOCS_DIR}${NC}"
echo -e "${GREEN}Syncing to: ${VAULT_DOCS_DIR}${NC}"
echo ""

# Create target directory if it doesn't exist
if [ "$DRY_RUN" = false ]; then
    mkdir -p "$VAULT_DOCS_DIR"
fi

# Function to sync a file
sync_file() {
    local source_file="$1"
    local rel_path="${source_file#$DOCS_DIR/}"
    local target_file="${VAULT_DOCS_DIR}/${rel_path}"
    local target_dir="$(dirname "$target_file")"
    
    # Create target directory
    if [ "$DRY_RUN" = false ]; then
        mkdir -p "$target_dir"
    fi
    
    # Check if target exists and is newer
    if [ -f "$target_file" ]; then
        if [ "$target_file" -nt "$source_file" ]; then
            echo -e "${YELLOW}  ⚠ Skipping ${rel_path} (target is newer)${NC}"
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
while IFS= read -r -d '' file; do
    sync_file "$file"
    ((sync_count++))
done < <(find "$DOCS_DIR" -type f -name "*.md" -print0)

echo ""
echo -e "${GREEN}Sync complete! Processed ${sync_count} files.${NC}"

if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}This was a dry-run. Run without --dry-run to actually sync files.${NC}"
fi

