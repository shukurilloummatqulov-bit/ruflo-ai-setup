#!/bin/bash

# Ruflo AI Agents Complete Setup Script
# Platform: macOS, Linux, WSL
# License: MIT

set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_step() { echo -e "\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n${BLUE}▶ $1${NC}\n${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}\n"; }
log_success() { echo -e "${GREEN}✅ $1${NC}"; }
log_error() { echo -e "${RED}❌ $1${NC}"; exit 1; }
log_warning() { echo -e "${YELLOW}⚠️  $1${NC}"; }

echo -e "${BLUE}"
cat << "EOF"
  ╔═══════════════════════════════════════════════════╗
  ║       🚀 RUFLO AI AGENTS - COMPLETE SETUP 🚀      ║
  ║                                                   ║
  ║  Multi-Agent Orchestration for Claude Code      ║
  ║  GitHub Integration • Neural Learning • Swarms  ║
  ╚═══════════════════════════════════════════════════╝
EOF
echo -e "${NC}\n"

# STEP 1: System Requirements
log_step "STEP 1: Checking System Requirements"

if ! command -v node &> /dev/null; then
    log_error "Node.js not found. Install from https://nodejs.org/ (v20+)"
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 20 ]; then
    log_error "Node.js version must be 20+. Current: $(node -v)"
fi
log_success "Node.js $(node -v) detected"

if ! command -v npm &> /dev/null; then
    log_error "npm not found"
fi
log_success "npm $(npm -v) detected"

if command -v git &> /dev/null; then
    log_success "Git $(git --version | cut -d' ' -f3) detected"
else
    log_warning "Git not found (optional, but recommended)"
fi

# STEP 2: Create Directory Structure
log_step "STEP 2: Creating Directory Structure"

PROJECT_DIR="$HOME/ruflo-projects"
mkdir -p "$PROJECT_DIR"/{src,tests,docs,config,.github/workflows,.claude}
log_success "Created: $PROJECT_DIR"

cd "$PROJECT_DIR"

# STEP 3: GitHub Token Setup
log_step "STEP 3: GitHub Personal Access Token"

echo "Required for GitHub integration"
echo ""
echo "📌 Create token at: https://github.com/settings/tokens/new"
echo ""
echo "Scopes to select:"
echo "  ✓ repo (full control of private repositories)"
echo "  ✓ workflow (update GitHub Action and workflow files)"
echo "  ✓ admin:org_hook (organization hooks)"
echo "  ✓ admin:repo_hook (repository hooks)"
echo ""

read -sp "Enter GitHub Personal Token (ghp_...): " GITHUB_TOKEN
echo ""

if [[ ! "$GITHUB_TOKEN" =~ ^ghp_ ]]; then
    log_error "Invalid token format. Must start with 'ghp_'"
fi

export GITHUB_TOKEN="$GITHUB_TOKEN"
log_success "GitHub token configured"

# STEP 4: Install Ruflo
log_step "STEP 4: Installing Ruflo Globally"

echo "Installing ruflo@latest..."
npm install -g ruflo@latest

if ! command -v npx &> /dev/null; then
    log_error "Ruflo installation failed"
fi
log_success "Ruflo installed successfully"

# STEP 5: Initialize Project
log_step "STEP 5: Initializing Ruflo Project"

echo "Running Ruflo Init Wizard..."
echo ""
npx ruflo@latest init wizard

log_success "Ruflo project initialized"

# STEP 6: System Health Check
log_step "STEP 6: Running System Health Check"

echo "Verifying installation..."
npx ruflo@latest doctor --fix

log_success "System health check passed"

# STEP 7: Setup Claude Code MCP
log_step "STEP 7: Configuring Claude Code MCP Server"

if command -v claude &> /dev/null; then
    echo "Adding Ruflo MCP server..."
    claude mcp add ruflo -- npx ruflo@latest mcp start
    log_success "Claude Code MCP server configured"
else
    log_warning "Claude Code CLI not found"
    echo ""
    echo "Configure manually with:"
    echo "  claude mcp add ruflo -- npx ruflo@latest mcp start"
fi

# STEP 8: Create Configuration Files
log_step "STEP 8: Creating Configuration Files"

# Create .env.local
cat > .env.local << 'ENV_EOF'
# Ruflo Configuration
GITHUB_TOKEN=your_token_here
ANTHROPIC_API_KEY=your_api_key_here
OPENAI_API_KEY=optional

# Settings
CLAUDE_FLOW_LOG_LEVEL=info
CLAUDE_FLOW_CONFIG=./claude-flow.config.json
ENV_EOF
log_success "Created: .env.local"

# Create settings.json
cat > .claude/settings.json << 'SETTINGS_EOF'
{
  "providers": {
    "anthropic": {
      "apiKey": "${ANTHROPIC_API_KEY}",
      "defaultModel": "claude-3-5-sonnet-20241022"
    },
    "github": {
      "token": "${GITHUB_TOKEN}",
      "owner": "shukurilloummatqulov-bit"
    }
  },
  "mcpServers": {
    "ruflo": {
      "command": "npx",
      "args": ["ruflo@latest", "mcp", "start"],
      "description": "Ruflo core orchestration (40+ tools)"
    },
    "ruv-swarm": {
      "command": "npx",
      "args": ["ruv-swarm", "mcp", "start"],
      "description": "Enhanced swarm coordination (optional)"
    }
  },
  "swarmConfig": {
    "topology": "hierarchical",
    "maxAgents": 8,
    "strategy": "specialized",
    "consensus": "raft"
  },
  "memory": {
    "backend": "hybrid",
    "vectorDimension": 1536,
    "hnswM": 16,
    "hnswEfConstruction": 200
  },
  "hooks": {
    "PreToolUse": { "enabled": true },
    "PostToolUse": { "enabled": true },
    "SessionEnd": { "enabled": true }
  }
}
SETTINGS_EOF
log_success "Created: .claude/settings.json"

# Create claude-flow.config.json
cat > claude-flow.config.json << 'CONFIG_EOF'
{
  "version": "3.6.10",
  "project": {
    "name": "ruflo-ai-setup",
    "description": "Ruflo AI Agents Integration",
    "repository": "https://github.com/shukurilloummatqulov-bit/ruflo-ai-setup"
  },
  "agents": {
    "maxConcurrent": 8,
    "timeout": 300000,
    "retryAttempts": 3
  },
  "memory": {
    "enabled": true,
    "path": "./data/memory",
    "vectorSearch": true
  },
  "security": {
    "strictMode": true,
    "validateInput": true,
    "sanitizeOutput": true
  },
  "logging": {
    "level": "info",
    "format": "json"
  }
}
CONFIG_EOF
log_success "Created: claude-flow.config.json"

# STEP 9: Create GitHub Workflow
log_step "STEP 9: Creating GitHub Actions Workflow"

cat > .github/workflows/ruflo-agents.yml << 'WORKFLOW_EOF'
name: Ruflo AI Agents Automation

on:
  pull_request:
    types: [opened, synchronize, reopened]
  push:
    branches: [main, develop]

jobs:
  ruflo-analysis:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '20'
      
      - name: Install Ruflo
        run: npm install -g ruflo@latest
      
      - name: Run AI Code Review
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
        run: |
          npx ruflo@latest github-code-review \
            --pr ${{ github.event.pull_request.number }}
      
      - name: Run Security Audit
        run: |
          npx ruflo@latest security scan --depth full
      
      - name: Multi-Agent Analysis
        run: |
          npx ruflo@latest swarm init --topology hierarchical
          npx ruflo@latest swarm spawn \
            --agents researcher,coder,tester,reviewer
WORKFLOW_EOF
log_success "Created: .github/workflows/ruflo-agents.yml"

# STEP 10: Create README
log_step "STEP 10: Creating Documentation"

cat > README.md << 'README_EOF'
# 🚀 Ruflo AI Agents Setup

Complete Ruflo AI Agents integration with GitHub and Claude Code.

## ✨ Features

- 🤖 **100+ Specialized Agents** - Coder, Tester, Reviewer, Architect, Security Auditor
- 📡 **Multi-Agent Swarms** - Hierarchical, Mesh, Adaptive topologies
- 🧠 **Neural Learning** - SONA self-learning with pattern memory
- 💾 **Vector Memory** - HNSW-indexed semantic search (150x-12,500x faster)
- 🔌 **MCP Integration** - 110+ tools across 3 servers
- 🐙 **GitHub Integration** - PR reviews, issue tracking, release automation
- ⚡ **Background Workers** - 12 auto-triggered optimization workers

## 📋 Quick Start

```bash
# 1. Clone this repo
git clone https://github.com/shukurilloummatqulov-bit/ruflo-ai-setup.git
cd ruflo-ai-setup

# 2. Run setup
chmod +x setup.sh
./setup.sh

# 3. Initialize project
cd ~/ruflo-projects
npx ruflo@latest init wizard

# 4. Test installation
npx ruflo@latest doctor
```

## 🎮 Claude Code Commands

```
/coordination-swarm-init        # Initialize swarm
/coordination-agent-spawn       # Create specialized agent
/sparc-architect                # Design architecture
/sparc-tdd                      # Test-driven development
/github-code-review             # Automated code review
/github-code-review-swarm       # Multi-agent review
/hive-mind-init                 # Hive mind consensus
/memory-search                  # Search memory patterns
```

## 📚 Documentation

- [User Guide](https://github.com/ruvnet/ruflo/blob/main/docs/USERGUIDE.md)
- [GitHub](https://github.com/ruvnet/ruflo)
- [Examples](docs/EXAMPLES.md)

## 🔧 Configuration

Key files:
- `.env.local` - Environment variables
- `.claude/settings.json` - Claude Code settings
- `claude-flow.config.json` - Ruflo configuration
- `.github/workflows/ruflo-agents.yml` - GitHub Actions

## 🆘 Troubleshooting

```bash
# System health check
npx ruflo@latest doctor --fix

# View available agents
npx ruflo@latest agent list

# Test memory system
npx ruflo@latest memory search --query "test"
```

## 📈 Performance

- ⚡ **HNSW Vector Search**: 150x-12,500x faster than brute-force
- 🎯 **Agent Spawn**: <5ms per agent
- 💨 **CLI Startup**: <500ms
- 🧠 **Neural Adaptation**: <0.05ms per adapt cycle

## 📝 License

MIT - See LICENSE file

## 🤝 Support

- [GitHub Issues](https://github.com/ruvnet/ruflo/issues)
- [Discord Community](https://discord.com/invite/dfxmpwkG2D)
- [Email Support](mailto:support@ruv.io)

README_EOF
log_success "Created: README.md"

# STEP 11: Create Examples
log_step "STEP 11: Creating Example Scripts"

mkdir -p examples

cat > examples/swarm-test.sh << 'SWARM_EOF'
#!/bin/bash
echo "Testing Ruflo Swarm..."
npx ruflo@latest swarm init --topology hierarchical --max-agents 8
npx ruflo@latest agent spawn --type coder --name my-coder
npx ruflo@latest agent spawn --type tester --name my-tester
npx ruflo@latest swarm status
echo "✅ Swarm test complete"
SWARM_EOF
chmod +x examples/swarm-test.sh
log_success "Created: examples/swarm-test.sh"

cat > examples/github-test.sh << 'GITHUB_EOF'
#!/bin/bash
echo "Testing GitHub Integration..."
npx ruflo@latest config get github
echo "✅ GitHub integration test complete"
GITHUB_EOF
chmod +x examples/github-test.sh
log_success "Created: examples/github-test.sh"

# FINAL SUMMARY
log_step "🎉 SETUP COMPLETE!"

echo ""
echo "${GREEN}Your Ruflo installation is ready!${NC}"
echo ""
echo "📂 Project directory: $PROJECT_DIR"
echo ""
echo "🚀 Next Steps:"
echo "   1. cd ~/ruflo-projects"
echo "   2. Open Claude Code"
echo "   3. Type: / (slash command)"
echo "   4. Try: /coordination-swarm-init"
echo ""
echo "📖 Learn More:"
echo "   - User Guide: https://github.com/ruvnet/ruflo/blob/main/docs/USERGUIDE.md"
echo "   - Examples: ./examples/"
echo "   - Config: .claude/settings.json"
echo ""
echo "💡 Quick Commands:"
echo "   npx ruflo@latest agent list"
echo "   npx ruflo@latest swarm init --topology hierarchical"
echo "   npx ruflo@latest memory search --query 'patterns'"
echo "   npx ruflo@latest doctor"
echo ""
echo "🆘 Need Help?"
echo "   npx ruflo@latest doctor --fix"
echo ""
