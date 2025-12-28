# Project Devbox Template

This guide explains how to create project-specific `devbox.json` configurations that work alongside the global Obsidian MCP setup.

## Overview

Each project in this repository can have its own `devbox.json` file. The global devbox configuration at the repository root provides:
- Python and UV (for Obsidian MCP)
- Environment variables for Obsidian integration
- Shared development tooling

Project-specific devbox configurations add:
- Project-specific dependencies
- Project-specific environment variables
- Project-specific shell hooks

## Relationship with Global Devbox

The global devbox and project devboxes are **independent** but can share:
- Environment variables (via `.env` file)
- Common tooling (if installed in both)

**Important**: Devbox does not natively support inheritance. Each `devbox.json` is self-contained. However, you can:
1. Reference the same `.env` file for shared configuration
2. Use the same package versions for consistency
3. Document shared dependencies

## Project Devbox Structure

### Basic Template

```json
{
  "$schema": "https://raw.githubusercontent.com/jetpack-io/devbox/main/.schema/devbox.schema.json",
  "packages": [
    "python311",
    "nodejs_20",
    "git"
  ],
  "env": {
    "PROJECT_NAME": "my-project",
    "PROJECT_ROOT": "${PROJECT_ROOT:-$(pwd)}"
  },
  "shell": {
    "init_hook": [
      "echo 'Project: ${PROJECT_NAME}'",
      "if [ -f ../.env ]; then export $(cat ../.env | grep -v '^#' | xargs); fi"
    ]
  }
}
```

### Template with Obsidian Integration

If your project needs direct access to Obsidian MCP tools:

```json
{
  "$schema": "https://raw.githubusercontent.com/jetpack-io/devbox/main/.schema/devbox.schema.json",
  "packages": [
    "python311",
    "python311Packages.uv",
    "nodejs_20"
  ],
  "env": {
    "PROJECT_NAME": "my-project",
    "PROJECT_ROOT": "${PROJECT_ROOT:-$(pwd)}",
    "OBSIDIAN_VAULT_PATH": "${OBSIDIAN_VAULT_PATH:-}",
    "OBSIDIAN_API_KEY": "${OBSIDIAN_API_KEY:-}"
  },
  "shell": {
    "init_hook": [
      "echo 'Project: ${PROJECT_NAME}'",
      "if [ -f ../.env ]; then export $(cat ../.env | grep -v '^#' | xargs); fi",
      "if [ -z \"$OBSIDIAN_VAULT_PATH\" ]; then echo 'Warning: OBSIDIAN_VAULT_PATH not set'; fi"
    ]
  }
}
```

## Step-by-Step Setup

### 1. Navigate to Your Project Directory

```bash
cd /path/to/repo/project-name
```

### 2. Initialize Devbox

```bash
devbox init
```

This creates a basic `devbox.json` file.

### 3. Add Project Dependencies

```bash
# Example: Add Node.js
devbox add nodejs_20

# Example: Add Go
devbox add go_1_21

# Example: Add Docker
devbox add docker
```

### 4. Configure Environment Variables

Edit `devbox.json` to add project-specific environment variables:

```json
{
  "env": {
    "PROJECT_NAME": "my-project",
    "DATABASE_URL": "postgresql://localhost/mydb",
    "API_PORT": "3000"
  }
}
```

### 5. Load Global Environment (Optional)

To access Obsidian configuration from the global `.env` file, add to `init_hook`:

```json
{
  "shell": {
    "init_hook": [
      "if [ -f ../.env ]; then export $(cat ../.env | grep -v '^#' | xargs); fi"
    ]
  }
}
```

### 6. Test Your Configuration

```bash
# Start devbox shell
devbox shell

# Verify environment variables
echo $PROJECT_NAME
echo $OBSIDIAN_VAULT_PATH  # If loaded from global .env

# Test project-specific tools
node --version
```

## Example Project Configurations

### Node.js/TypeScript Project

```json
{
  "$schema": "https://raw.githubusercontent.com/jetpack-io/devbox/main/.schema/devbox.schema.json",
  "packages": [
    "nodejs_20",
    "yarn",
    "git"
  ],
  "env": {
    "NODE_ENV": "development",
    "PROJECT_TYPE": "nodejs"
  },
  "shell": {
    "init_hook": [
      "echo 'Node.js project environment'",
      "npm install"  # Auto-install dependencies
    ]
  }
}
```

### Python Project

```json
{
  "$schema": "https://raw.githubusercontent.com/jetpack-io/devbox/main/.schema/devbox.schema.json",
  "packages": [
    "python311",
    "python311Packages.pip",
    "python311Packages.virtualenv"
  ],
  "env": {
    "PYTHON_ENV": "development",
    "PROJECT_TYPE": "python"
  },
  "shell": {
    "init_hook": [
      "echo 'Python project environment'",
      "if [ ! -d venv ]; then python -m venv venv; fi",
      "source venv/bin/activate"
    ]
  }
}
```

### Terraform/Infrastructure Project

```json
{
  "$schema": "https://raw.githubusercontent.com/jetpack-io/devbox/main/.schema/devbox.schema.json",
  "packages": [
    "terraform",
    "awscli2",
    "jq"
  ],
  "env": {
    "PROJECT_TYPE": "infrastructure",
    "TF_VAR_environment": "dev"
  },
  "shell": {
    "init_hook": [
      "echo 'Infrastructure project environment'",
      "terraform init"  # Auto-initialize if needed
    ]
  }
}
```

## Best Practices

### 1. Version Pinning

Pin package versions for reproducibility:

```json
{
  "packages": [
    "nodejs_20",
    "python311"
  ]
}
```

### 2. Environment Variable Management

- Use `.env` files for sensitive data (never commit)
- Use `devbox.json` env section for non-sensitive defaults
- Reference global `.env` for shared configuration

### 3. Shell Hooks

Use `init_hook` for:
- Setting up project-specific paths
- Loading environment variables
- Running initialization commands
- Displaying helpful messages

**Avoid** in `init_hook`:
- Long-running processes
- Commands that require user input
- Commands that modify files outside the project

### 4. Documentation

Document project-specific requirements:

```markdown
# Project Setup

## Devbox Configuration

This project uses devbox for environment management. The `devbox.json` includes:
- Node.js 20
- Yarn package manager
- Project-specific environment variables

## Getting Started

1. Run `devbox shell` to enter the development environment
2. Run `yarn install` to install dependencies
3. Run `yarn dev` to start the development server
```

## Integration with Global Setup

### Sharing Obsidian Configuration

Projects can access the global Obsidian configuration by:

1. **Loading from `.env`** (recommended):
   ```json
   {
     "shell": {
       "init_hook": [
         "if [ -f ../.env ]; then export $(cat ../.env | grep -v '^#' | xargs); fi"
       ]
     }
   }
   ```

2. **Direct reference** (if in same shell session):
   - If you start devbox shell from the global directory, then `cd` into a project, environment variables persist

### Project-Specific Documentation Sync

Projects can have their own documentation that syncs to Obsidian:

1. Create project-specific docs:
   ```
   project-name/
   └── docs/
       └── project-specific.md
   ```

2. Extend sync scripts to include project docs (optional):
   - Modify sync scripts to scan project directories
   - Or create project-specific sync scripts

## Troubleshooting

### "Package not found"
- Check package name spelling
- Verify package is available in nixpkgs
- Use `devbox search <package>` to find correct name

### "Environment variable not set"
- Check if variable is in `.env` file
- Verify `init_hook` loads `.env` correctly
- Check variable name spelling

### "Command not found"
- Ensure package is in `packages` array
- Restart devbox shell after adding packages
- Verify package is installed: `devbox info`

## Migration from Global Devbox

If you're currently using only the global devbox:

1. Create project-specific `devbox.json`
2. Move project-specific packages from global to project config
3. Keep shared packages (Python, UV) in global config
4. Test project setup in new configuration

## References

- [Devbox Documentation](https://www.jetify.com/devbox/)
- [Nix Package Search](https://search.nixos.org/packages)
- Global devbox configuration: `/devbox.json` (repository root)

