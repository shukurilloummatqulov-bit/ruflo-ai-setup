# Ruflo AI Agents - Complete Setup Guide

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Installation](#installation)
3. [Configuration](#configuration)
4. [Verification](#verification)
5. [Quick Start](#quick-start)
6. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### System Requirements

- **Node.js**: v20 or higher
- **npm**: v9 or higher
- **Git**: Latest version (recommended)
- **Claude Code**: Latest version
- **OS**: macOS, Linux, WSL, or Windows

### GitHub Account

1. GitHub account (https://github.com)
2. Personal Access Token with scopes:
   - `repo` (full control of private repositories)
   - `workflow` (update GitHub Action and workflow files)
   - `admin:org_hook` (organization hooks)
   - `admin:repo_hook` (repository hooks)

---

## Installation

### macOS / Linux / WSL

```bash
# Clone repository
git clone https://github.com/shukurilloummatqulov-bit/ruflo-ai-setup.git
cd ruflo-ai-setup

# Run setup script
chmod +x setup.sh
./setup.sh
```

### Windows (PowerShell)

```powershell
# Clone repository
git clone https://github.com/shukurilloummatqulov-bit/ruflo-ai-setup.git
cd ruflo-ai-setup

# Run setup script
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\setup.ps1
```

### Manual Installation

```bash
# 1. Create project directory
mkdir -p ~/ruflo-projects
cd ~/ruflo-projects

# 2. Initialize npm
npm init -y

# 3. Set GitHub token
export GITHUB_TOKEN=ghp_your_token_here

# 4. Install Ruflo
npm install -g ruflo@latest

# 5. Initialize Ruflo
npx ruflo@latest init wizard

# 6. Health check
npx ruflo@latest doctor --fix
```

---

## Configuration

### Environment Variables

Create `.env.local` in your project root:

```env
GITHUB_TOKEN=ghp_your_token_here
ANTHROPIC_API_KEY=your_api_key_here
CLAUDE_FLOW_LOG_LEVEL=info
```

### Claude Code Settings

Edit `.claude/settings.json`:

```json
{
  "providers": {
    "github": {
      "token": "${GITHUB_TOKEN}",
      "owner": "your-github-username"
    }
  },
  "mcpServers": {
    "ruflo": {
      "command": "npx",
      "args": ["ruflo@latest", "mcp", "start"]
    }
  }
}
```

### Swarm Configuration

Edit `claude-flow.config.json`:

```json
{
  "agents": {
    "maxConcurrent": 8,
    "timeout": 300000
  },
  "memory": {
    "enabled": true,
    "vectorSearch": true
  }
}
```

---

## Verification

### Check Installation

```bash
# System health check
npx ruflo@latest doctor

# List available agents
npx ruflo@latest agent list

# Test memory system
npx ruflo@latest memory search --query "test"

# Test GitHub integration
npx ruflo@latest config get github
```

### Claude Code Tests

Open Claude Code and try:

```
/coordination-swarm-init
/github-code-review
/sparc-architect
```

---

## Quick Start

### Initialize Swarm

```bash
npx ruflo@latest swarm init --topology hierarchical --max-agents 8
```

### Spawn Agents

```bash
# Create coder agent
npx ruflo@latest agent spawn --type coder --name my-coder

# Create tester agent
npx ruflo@latest agent spawn --type tester --name my-tester

# View agents
npx ruflo@latest swarm status
```

### GitHub Integration

```bash
# Analyze repository
npx ruflo@latest github-repo-analyze

# Code review
npx ruflo@latest github-code-review --pr 123
```

---

## Troubleshooting

### Issue: "command not found: node"

**Solution**: Install Node.js from https://nodejs.org/

```bash
# macOS
brew install node@20

# Ubuntu
sudo apt update && sudo apt install nodejs npm
```

### Issue: "GITHUB_TOKEN not set"

**Solution**: Set environment variable

```bash
export GITHUB_TOKEN=ghp_your_token_here
echo $GITHUB_TOKEN  # Verify
```

### Issue: "Claude Code MCP server not responding"

**Solution**: Restart Claude Code

```bash
claude mcp add ruflo -- npx ruflo@latest mcp start
```

### Issue: "Permission denied: setup.sh"

**Solution**: Make script executable

```bash
chmod +x setup.sh
./setup.sh
```

---

## Performance Targets

| Metric | Target | Status |
|--------|--------|--------|
| HNSW Vector Search | 150x-12,500x faster | ✅ Optimized |
| Agent Spawn | <5ms | ✅ Optimized |
| CLI Startup | <500ms | ✅ Target |
| MCP Response | <100ms | ✅ Target |

---

## Next Steps

1. ✅ Complete setup
2. 🎮 Try Claude Code commands
3. 📚 Read [User Guide](https://github.com/ruvnet/ruflo/blob/main/docs/USERGUIDE.md)
4. 💡 Explore examples in `./examples/`
5. 🚀 Build your first multi-agent workflow

---

## Support

- **GitHub Issues**: https://github.com/ruvnet/ruflo/issues
- **Discord**: https://discord.com/invite/dfxmpwkG2D
- **Documentation**: https://github.com/ruvnet/ruflo
