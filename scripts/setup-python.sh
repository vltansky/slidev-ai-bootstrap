#!/bin/bash

# Setup script for Python environment and slidev-mcp

set -e

echo "🚀 Setting up Python environment for slidev-mcp..."

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python >= 3.13 first."
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d' ' -f2 | cut -d'.' -f1,2)
REQUIRED_VERSION="3.13"

if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$PYTHON_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
    echo "❌ Python version $PYTHON_VERSION is too old. Please install Python >= 3.13"
    exit 1
fi

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "📦 Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.cargo/bin:$PATH"
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js >= 20.0 first."
    exit 1
fi

NODE_VERSION=$(node --version | cut -d'v' -f2 | cut -d'.' -f1)

if [ "$NODE_VERSION" -lt 20 ]; then
    echo "❌ Node.js version is too old. Please install Node.js >= 20.0"
    exit 1
fi

echo "✅ All prerequisites met!"
echo ""
echo "📝 Next steps:"
echo "1. Clone slidev-mcp repository:"
echo "   git clone https://github.com/LSTM-Kirigaya/slidev-mcp.git"
echo ""
echo "2. Navigate to slidev-mcp directory:"
echo "   cd slidev-mcp"
echo ""
echo "3. Create virtual environment:"
echo "   uv venv"
echo ""
echo "4. Activate virtual environment:"
echo "   source .venv/bin/activate"
echo ""
echo "5. Install dependencies:"
echo "   uv sync"
echo ""
echo "6. Install Playwright browsers:"
echo "   uv run playwright install"
echo ""
echo "7. Install Slidev CLI globally:"
echo "   npm install -g @slidev/cli"
echo ""
echo "8. Update .cursor/mcp.json with your paths"
echo ""
echo "For detailed instructions, see SETUP.md"

