# Setup Guide: AI-Powered Slidev Template

This guide will help you set up the AI features using slidev-mcp.

## Step 1: Install slidev-mcp

1. Clone the slidev-mcp repository:

```bash
git clone https://github.com/LSTM-Kirigaya/slidev-mcp.git
cd slidev-mcp
```

2. Create and activate virtual environment:

```bash
# Create virtual environment
uv venv

# Activate (choose your OS)
# Windows:
.venv\Scripts\activate

# Linux/macOS:
source .venv/bin/activate
```

3. Install dependencies:

```bash
# Install Python dependencies
uv sync

# Install Playwright browsers
uv run playwright install

# Install Slidev CLI globally (if not already installed)
npm install -g @slidev/cli
```

## Step 2: Configure MCP in Cursor

1. **Find your paths**:
   - Path to slidev-mcp: The absolute path where you cloned the repository
   - Path to Node.js: Usually:
     - Windows: `C:\Program Files\nodejs` or `C:\Program Files (x86)\nodejs`
     - macOS: `/usr/local/bin` or `/opt/homebrew/bin`
     - Linux: `/usr/bin` or `/usr/local/bin`

2. **Update `.cursor/mcp.json`**:
   
   Replace the placeholders:
   - `<REPLACE_WITH_PATH_TO_SLIDEV_MCP>` → Your absolute path to slidev-mcp
   - `<REPLACE_WITH_NODEJS_PATH>` → Your Node.js installation path

   Example (Windows):
   ```json
   {
     "mcpServers": {
       "slidev-mcp": {
         "command": "uv",
         "args": [
           "--directory",
           "E:\\projects\\slidev-mcp",
           "run",
           "servers/themes/academic/server.py"
         ],
         "env": {
           "PATH": "C:\\Program Files\\nodejs;${PATH}"
         }
       }
     }
   }
   ```

   Example (macOS/Linux):
   ```json
   {
     "mcpServers": {
       "slidev-mcp": {
         "command": "uv",
         "args": [
           "--directory",
           "/Users/username/projects/slidev-mcp",
           "run",
           "servers/themes/academic/server.py"
         ],
         "env": {
           "PATH": "/usr/local/bin:${PATH}"
         }
       }
     }
   }
   ```

3. **Restart Cursor** to apply MCP configuration changes.

## Step 3: Verify Setup

1. **Check environment**:
   ```bash
   python --version  # Should be >= 3.13
   node --version     # Should be >= 20.0
   uv --version      # Should show version
   slidev --version  # Should show version
   ```

2. **Test MCP server**:
   ```bash
   cd slidev-mcp
   source .venv/bin/activate  # or .venv\Scripts\activate on Windows
   uv run servers/themes/academic/server.py
   ```
   
   If it starts without errors, the server is working!

## Step 4: Use AI Features in Cursor

Once configured, you can use natural language to create slides:

### Example Prompts:

- "Create a new Slidev presentation about React hooks"
- "Add a slide explaining useState with a code example"
- "Generate a cover slide for a presentation about TypeScript"
- "Update slide 5 with a diagram showing the component lifecycle"

### Available Themes:

You can use different themes by changing the server path in `mcp.json`:
- `servers/themes/academic/server.py` - Academic theme
- `servers/themes/default/server.py` - Default theme
- Check `servers/themes/` directory for more options

## Troubleshooting

### "Node.js not found" error

This happens when MCP clients don't inherit system PATH. Make sure you:
1. Added the `env` section with `PATH` in `mcp.json`
2. Used absolute paths (not relative)
3. Restarted Cursor after configuration changes

### "Playwright browsers not installed"

Run:
```bash
cd slidev-mcp
source .venv/bin/activate
uv run playwright install
```

### Timeout issues on Windows

This is a known issue with stdio mode on Windows. Try:
1. Using HTTP transport mode if your MCP client supports it
2. Using macOS/Linux for development (no issues there)

### Python version issues

Make sure you have Python >= 3.13 installed:
```bash
python --version
```

If you need to upgrade, visit [python.org](https://www.python.org/downloads/).

## Next Steps

- Explore different themes in `servers/themes/`
- Customize MCP tools for your workflow
- Check out [slidev-mcp documentation](https://github.com/LSTM-Kirigaya/slidev-mcp) for advanced usage

