# Slidev + AI Bootstrap Template

A production-ready Slidev presentation template enhanced with AI-powered slide creation via [slidev-mcp](https://github.com/LSTM-Kirigaya/slidev-mcp).

## ✨ Features

- **🎨 Slidev Presentation**: Beautiful, Markdown-based presentations with Vue.js
- **🤖 AI-Powered**: Create slides using natural language through MCP integration
- **📹 Video Management**: Smart video source switching (online/offline modes)
- **🚀 Production Ready**: Optimized for Vercel, Netlify, and static hosting
- **🎯 Best Practices**: Includes Cursor rules, project structure, and workflows

## 🚀 Quick Start

### Prerequisites

- **Node.js** >= 20.0
- **Python** >= 3.13 (for AI features)
- **UV** (Python package manager)
- **pnpm** (or npm/yarn)

### 1. Install Dependencies

```bash
# Install Node.js dependencies
pnpm install
```

### 2. Start Development Server

```bash
pnpm dev
```

Visit `http://localhost:3030` to see your presentation.

### 3. Configure AI Features (Optional)

To enable AI-powered slide creation with Claude/Cursor:

1. **Install slidev-mcp**:
   ```bash
   git clone https://github.com/LSTM-Kirigaya/slidev-mcp.git
   cd slidev-mcp
   uv venv
   source .venv/bin/activate  # Windows: .venv\Scripts\activate
   uv sync
   uv run playwright install
   ```

2. **Configure MCP** in `.cursor/mcp.json` (already included):
   ```json
   {
     "mcpServers": {
       "slidev-mcp": {
         "command": "uv",
         "args": [
           "--directory",
           "<path-to-slidev-mcp>",
           "run",
           "servers/themes/academic/server.py"
         ],
         "env": {
           "PATH": "<path-to-nodejs>;${PATH}"
         }
       }
     }
   }
   ```

3. **Update paths** in `.cursor/mcp.json` with your actual paths.

See `SETUP.md` for detailed instructions.

## 📁 Project Structure

```
.
├── slides.md              # Main presentation file
├── assets/               # Images, videos, and media files
├── components/           # Custom Vue components
├── layouts/             # Custom slide layouts
├── pages/               # Multi-file presentation support
├── scripts/             # Utility scripts
│   ├── toggle-videos.js  # Video source management
│   ├── setup-python.sh  # Python setup (macOS/Linux)
│   └── setup-python.ps1 # Python setup (Windows)
├── .cursor/             # Cursor AI configuration
│   ├── rules/           # Project-specific rules
│   └── mcp.json         # MCP server configuration
├── public/              # Static assets
├── netlify.toml         # Netlify deployment config
└── vercel.json          # Vercel deployment config
```

## 🎬 Video Management

This template includes smart video source management for online/offline viewing:

```bash
# Switch to online (CDN) videos
pnpm run videos:online

# Switch to offline (local) videos
pnpm run videos:offline

# Setup video sources (run once)
pnpm run videos:setup
```

## 🤖 AI Features

### Using slidev-mcp with Cursor

Once configured, you can use natural language to create slides:

- **Create new presentation**: "Create a Slidev presentation about TypeScript"
- **Add slides**: "Add a slide explaining React hooks"
- **Modify slides**: "Update slide 3 with a code example"
- **Generate content**: "Generate a cover slide for my presentation"

### Available MCP Tools

- `check_environment` - Verify dependencies
- `create_slidev` - Initialize new Slidev project
- `load_slidev` - Load existing presentation
- `make_cover` - Create/update cover slide
- `add_page` - Add new slide
- `set_page` - Modify existing slide
- `get_page` - Retrieve slide content
- `websearch` - Gather web content for slides

## 📝 Scripts

```bash
# Development
pnpm dev              # Start dev server
pnpm build            # Build for production
pnpm export           # Export to PDF

# Python setup (for AI features)
pnpm run setup:python      # Setup Python environment (macOS/Linux)
pnpm run setup:python:win # Setup Python environment (Windows)

# Video management
pnpm run videos:setup   # Setup video sources
pnpm run videos:online  # Use online videos
pnpm run videos:offline # Use offline videos
```

## 🚀 Deployment

### Vercel

```bash
vercel
```

Configuration is already set up in `vercel.json`.

### Netlify

```bash
netlify deploy --prod
```

Configuration is already set up in `netlify.toml`.

### Static Export

```bash
pnpm build
# Deploy the `dist/` folder to any static host
```

## 🎯 Best Practices

### Slidev Guidelines

- Keep `slides.md` focused on content
- Use layouts for consistent structure
- Leverage components for reusable UI
- Use presenter notes (`<!-- ... -->`) for speaking points

### AI Integration

- Start with clear prompts
- Use checkpoints when iterating
- Review generated content before committing
- Keep rules concise and focused

## 📚 Resources

- [Slidev Documentation](https://sli.dev/)
- [slidev-mcp Repository](https://github.com/LSTM-Kirigaya/slidev-mcp)
- [Cursor Documentation](https://docs.cursor.com/)
- [MCP Protocol](https://modelcontextprotocol.io/)

## 🤝 Contributing

This is a bootstrap template. Feel free to customize it for your needs!

## 📄 License

MIT

---

**Template Sources**:
- [slidev-mcp](https://github.com/LSTM-Kirigaya/slidev-mcp) - AI integration
- Original project structure and best practices

