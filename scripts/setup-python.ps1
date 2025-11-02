# Setup script for Python environment and slidev-mcp (Windows PowerShell)

Write-Host "🚀 Setting up Python environment for slidev-mcp..." -ForegroundColor Cyan

# Check if Python is installed
$pythonVersion = python --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Python is not installed. Please install Python >= 3.13 first." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Python found: $pythonVersion"

# Check if uv is installed
if (!(Get-Command uv -ErrorAction SilentlyContinue)) {
    Write-Host "📦 Installing uv..." -ForegroundColor Yellow
    pip install uv
}

# Check if Node.js is installed
if (!(Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Node.js is not installed. Please install Node.js >= 20.0 first." -ForegroundColor Red
    exit 1
}

$nodeVersion = node --version
Write-Host "✅ Node.js found: $nodeVersion"

Write-Host ""
Write-Host "✅ All prerequisites met!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Next steps:" -ForegroundColor Cyan
Write-Host "1. Clone slidev-mcp repository:"
Write-Host "   git clone https://github.com/LSTM-Kirigaya/slidev-mcp.git"
Write-Host ""
Write-Host "2. Navigate to slidev-mcp directory:"
Write-Host "   cd slidev-mcp"
Write-Host ""
Write-Host "3. Create virtual environment:"
Write-Host "   uv venv"
Write-Host ""
Write-Host "4. Activate virtual environment:"
Write-Host "   .venv\Scripts\activate"
Write-Host ""
Write-Host "5. Install dependencies:"
Write-Host "   uv sync"
Write-Host ""
Write-Host "6. Install Playwright browsers:"
Write-Host "   uv run playwright install"
Write-Host ""
Write-Host "7. Install Slidev CLI globally:"
Write-Host "   npm install -g @slidev/cli"
Write-Host ""
Write-Host "8. Update .cursor/mcp.json with your paths"
Write-Host ""
Write-Host "For detailed instructions, see SETUP.md"

