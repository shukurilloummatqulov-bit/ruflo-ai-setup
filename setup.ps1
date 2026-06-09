# Ruflo AI Agents Setup for Windows PowerShell
# License: MIT

$ErrorActionPreference = "Stop"

$Green = "`e[32m"
$Blue = "`e[34m"
$Red = "`e[31m"
$Yellow = "`e[33m"
$NC = "`e[0m"

function Log-Step { Write-Host "`n$Blue$('='*50)`n$Blue▶ $($args[0])$NC`n$Blue$('='*50)`n" }
function Log-Success { Write-Host "$Green✅ $($args[0])$NC" }
function Log-Error { Write-Host "$Red❌ $($args[0])$NC"; exit 1 }
function Log-Warning { Write-Host "$Yellow⚠️  $($args[0])$NC" }

Write-Host "$Blue"
Write-Host "  ╔═══════════════════════════════════════════════════╗"
Write-Host "  ║       🚀 RUFLO AI AGENTS - COMPLETE SETUP 🚀      ║"
Write-Host "  ║                                                   ║"
Write-Host "  ║  Multi-Agent Orchestration for Claude Code      ║"
Write-Host "  ║  GitHub Integration • Neural Learning • Swarms  ║"
Write-Host "  ╚═══════════════════════════════════════════════════╝"
Write-Host "$NC`n"

# Check Node.js
Log-Step "Checking Node.js"
try {
    $nodeVersion = (node -v).Substring(1).Split('.')[0]
    if ([int]$nodeVersion -lt 20) {
        Log-Error "Node.js version must be 20+. Current: $(node -v)"
    }
    Log-Success "Node.js $(node -v) detected"
} catch {
    Log-Error "Node.js not found. Install from https://nodejs.org/ (v20+)"
}

# Create directories
Log-Step "Creating Directory Structure"
$ProjectDir = "$env:USERPROFILE\ruflo-projects"
@(
    $ProjectDir,
    "$ProjectDir\src",
    "$ProjectDir\tests",
    "$ProjectDir\docs",
    "$ProjectDir\config",
    "$ProjectDir\.github\workflows",
    "$ProjectDir\.claude"
) | ForEach-Object {
    New-Item -ItemType Directory -Path $_ -Force | Out-Null
}
Log-Success "Created: $ProjectDir"

cd $ProjectDir

# GitHub Token
Log-Step "GitHub Personal Access Token"
Write-Host "Visit: https://github.com/settings/tokens/new"
Write-Host "Scopes: repo, workflow, admin:org_hook, admin:repo_hook"
$GITHUB_TOKEN = Read-Host "Enter GitHub token (ghp_...)"

if (-not $GITHUB_TOKEN.StartsWith("ghp_")) {
    Log-Error "Invalid token format. Must start with 'ghp_'"
}

$env:GITHUB_TOKEN = $GITHUB_TOKEN
Log-Success "GitHub token configured"

# Install Ruflo
Log-Step "Installing Ruflo"
Write-Host "Installing ruflo@latest..."
npm install -g ruflo@latest
Log-Success "Ruflo installed"

# Initialize
Log-Step "Initializing Ruflo Project"
npx ruflo@latest init wizard
Log-Success "Ruflo initialized"

# Health check
Log-Step "System Health Check"
npx ruflo@latest doctor --fix
Log-Success "Health check passed"

# Setup Claude Code MCP
Log-Step "Configuring Claude Code MCP"
if (Get-Command claude -ErrorAction SilentlyContinue) {
    claude mcp add ruflo -- npx ruflo@latest mcp start
    Log-Success "Claude Code MCP configured"
} else {
    Log-Warning "Claude Code CLI not found - configure manually"
    Write-Host "Run: claude mcp add ruflo -- npx ruflo@latest mcp start"
}

Log-Step "🎉 Setup Complete!"
Write-Host "Project directory: $ProjectDir"
Write-Host "Next: cd $ProjectDir && npx ruflo@latest swarm init"
