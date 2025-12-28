# Obsidian MCP Setup Guide

This guide explains how to set up the Obsidian MCP (Model Context Protocol) server for integration with this repository.

## Prerequisites

1. **Obsidian** installed and a vault created
2. **Devbox** installed (see main integration guide)
3. **Obsidian Local REST API Plugin** installed in your vault

## Step 1: Install Obsidian Local REST API Plugin

1. Open Obsidian
2. Go to `Settings` > `Community plugins`
3. Turn off "Safe mode" (enable community plugins)
4. Click "Browse" and search for **"Local REST API"**
5. Install and enable the plugin
6. Go to the plugin settings and copy the **API Key**

## Step 2: Configure Environment Variables

1. Copy the `.env.template` file to `.env` in the repository root:
   ```bash
   cp .env.template .env
   ```

2. Edit `.env` and fill in your values:
   ```bash
   # Path to your Obsidian vault (absolute path)
   OBSIDIAN_VAULT_PATH=/path/to/your/obsidian/vault
   
   # API Key from Obsidian Local REST API plugin
   OBSIDIAN_API_KEY=your_api_key_here
   ```

3. **Important**: The `.env` file is gitignored and should never be committed.

## Step 3: Install MCP Obsidian Server

You have three options:

### Option A: External Installation (Recommended)

1. Clone the `mcp-obsidian` server repository to a location outside this repo:
   ```bash
   git clone https://github.com/newtype-01/obsidian-mcp.git ~/mcp-obsidian
   cd ~/mcp-obsidian
   ```

2. Create a `.env` file in the MCP server directory:
   ```bash
   echo "OBSIDIAN_API_KEY=your_api_key_here" > .env
   ```

3. Note the path to this directory for MCP configuration.

### Option B: Include in Repository

1. Clone the MCP server into a subdirectory:
   ```bash
   git clone https://github.com/newtype-01/obsidian-mcp.git obsidian-mcp
   ```

2. Create a `.env` file in `obsidian-mcp/`:
   ```bash
   echo "OBSIDIAN_API_KEY=your_api_key_here" > obsidian-mcp/.env
   ```

### Option C: Docker Installation

1. Ensure Docker is installed and running on your system.

2. Pull the Obsidian MCP Docker image:
   ```bash
   docker pull mcp/obsidian
   ```

   Or build it from source if needed:
   ```bash
   git clone https://github.com/newtype-01/obsidian-mcp.git ~/mcp-obsidian
   cd ~/mcp-obsidian
   docker build -t mcp/obsidian .
   ```

3. Verify the image is available:
   ```bash
   docker images | grep mcp/obsidian
   ```

**Note**: With Docker, you don't need to specify a `cwd` parameter in the MCP configuration since the container handles the working directory internally.

## Step 4: Configure MCP in Cursor/VS Code

1. Open Command Palette (`Cmd+Shift+P` / `Ctrl+Shift+P`)
2. Type `MCP: Open User Configuration` or `MCP: Manage MCP Servers`
3. Add the Obsidian MCP server configuration based on your installation method:

### Configuration for Option A or B (UV-based)

```json
{
  "mcpServers": {
    "obsidian": {
      "command": "uv",
      "args": [
        "run",
        "mcp",
        "server",
        "obsidian"
      ],
      "cwd": "/path/to/mcp-obsidian",
      "env": {
        "OBSIDIAN_VAULT_PATH": "/path/to/your/obsidian/vault",
        "OBSIDIAN_API_KEY": "your_api_key_here"
      }
    }
  }
}
```

**Important Notes for UV-based setup:**
- Replace `/path/to/mcp-obsidian` with the actual path to your MCP server installation
- Replace `/path/to/your/obsidian/vault` with your vault path
- Use the full path to `uv` executable (find it with `which uv` in devbox shell)
- The `cwd` should point to the MCP server directory

### Configuration for Option C (Docker-based)

```json
{
  "mcpServers": {
    "obsidian": {
      "command": "docker",
      "args": [
        "run",
        "-i",
        "--rm",
        "-e",
        "OBSIDIAN_HOST",
        "-e",
        "OBSIDIAN_API_KEY",
        "mcp/obsidian"
      ],
      "env": {
        "OBSIDIAN_HOST": "host.docker.internal",
        "OBSIDIAN_API_KEY": "your_api_key_here"
      }
    }
  }
}
```

**Important Notes for Docker-based setup:**
- `OBSIDIAN_HOST` should be set to `host.docker.internal` to allow the container to access the Obsidian REST API running on your host machine
- Replace `your_api_key_here` with your actual API key from the Obsidian Local REST API plugin
- The `-i` flag keeps STDIN open for MCP communication
- The `--rm` flag automatically removes the container when it stops
- No `cwd` parameter is needed for Docker setup
- Ensure Docker is running before starting Cursor/VS Code

## Step 4b: Configure MCP in Codex

Codex uses TOML format for MCP server configuration. The configuration file is typically located at `~/.codex/config.toml`.

1. Open or create the Codex configuration file:
   ```bash
   # Create directory if it doesn't exist
   mkdir -p ~/.codex
   
   # Edit the config file
   nano ~/.codex/config.toml
   # or use your preferred editor
   ```

2. Add the Obsidian MCP server configuration. Codex primarily supports Docker-based MCP servers:

### Configuration for Docker-based Setup (Recommended for Codex)

```toml
[mcp_servers.obsidian]
command = "docker"
args = ["run", "-i", "--rm", "-e", "OBSIDIAN_HOST", "-e", "OBSIDIAN_API_KEY", "mcp/obsidian"]
env = { "OBSIDIAN_HOST" = "host.docker.internal", "OBSIDIAN_API_KEY" = "your_api_key_here" }
```

**Important Notes for Codex Docker-based setup:**
- Replace `your_api_key_here` with your actual API key from the Obsidian Local REST API plugin
- `OBSIDIAN_HOST` must be set to `host.docker.internal` (for macOS/Windows) to allow the container to access the Obsidian REST API running on your host machine
- The `args` array passes environment variable names (`-e OBSIDIAN_HOST`, `-e OBSIDIAN_API_KEY`), not values
- The actual values are provided in the `env` table
- The `-i` flag keeps STDIN open for MCP communication
- The `--rm` flag automatically removes the container when it stops
- Ensure Docker is running before starting Codex
- Restart Codex after making configuration changes

**Example complete Codex config.toml:**
```toml
model = "gpt-5.2-codex"
model_reasoning_effort = "high"

[mcp_servers.obsidian]
command = "docker"
args = ["run", "-i", "--rm", "-e", "OBSIDIAN_HOST", "-e", "OBSIDIAN_API_KEY", "mcp/obsidian"]
env = { "OBSIDIAN_HOST" = "host.docker.internal", "OBSIDIAN_API_KEY" = "1deb59b81acd29c5e465604262ab99e9e1bad663c83466f357ae3dbd986aa529" }
```

**Troubleshooting Codex Configuration:**
- **"hostname unresolved" error**: Ensure `OBSIDIAN_HOST` is set to `host.docker.internal` (not a placeholder value)
- **Connection failed**: Verify Docker is running and the `mcp/obsidian` image is available (`docker images | grep mcp/obsidian`)
- **MCP tools not appearing**: Restart Codex after configuration changes
- **API key errors**: Verify the API key matches the one in Obsidian Local REST API plugin settings

## Step 5: Verify Setup

### For Cursor/VS Code:
1. Restart Cursor/VS Code
2. Check for MCP tools in the chat interface (should show available tools)
3. Test by asking the AI assistant to create a test note in Obsidian

### For Codex:
1. Restart Codex after configuration changes
2. Check for MCP tools in the chat interface (should show available Obsidian tools)
3. Test by asking the AI assistant to create a test note in Obsidian
4. If you see "hostname unresolved" errors, verify the Docker configuration matches the example above

## Troubleshooting

### General Issues

- **API key errors**: Verify the API key in Obsidian plugin settings
- **Permission errors**: Ensure the vault path is accessible and writable

### UV-based Setup Issues

- **MCP server not found**: Ensure `uv` is in your PATH (use full path in config)
- **Vault path errors**: Use absolute paths, not relative paths
- **Command not found**: Verify `uv` is installed (run `which uv` in devbox shell)

### Docker-based Setup Issues

- **Docker not running**: Ensure Docker Desktop (or Docker daemon) is running
- **Image not found**: Pull the image with `docker pull mcp/obsidian`
- **Connection refused**: Verify `OBSIDIAN_HOST` is set to `host.docker.internal`
- **Container exits immediately**: Check Docker logs with `docker logs <container_id>`
- **Network issues**: On Linux, `host.docker.internal` may not work. Use `--add-host=host.docker.internal:host-gateway` in docker args or use your host IP address

### Codex-specific Issues

- **"hostname unresolved" error**: 
  - Verify `OBSIDIAN_HOST` in the `env` table is set to `host.docker.internal` (not a placeholder)
  - Ensure the `args` array passes environment variable names (`-e OBSIDIAN_HOST`), not values
  - Check that the `env` table contains the actual values
- **Config file not found**: Codex config is typically at `~/.codex/config.toml`. Create the directory if needed: `mkdir -p ~/.codex`
- **TOML syntax errors**: Verify proper TOML formatting (use `=` not `:` for values, proper table syntax `[mcp_servers.obsidian]`)
- **MCP tools not appearing**: Restart Codex completely after configuration changes
- **Connection timeout**: Ensure Docker is running and the Obsidian Local REST API plugin is enabled in Obsidian

## References

- [Obsidian MCP GitHub Repository](https://github.com/newtype-01/obsidian-mcp)
- [MCP Documentation](https://modelcontextprotocol.io)
- See `claude-and-obsidian.md` for additional setup details

