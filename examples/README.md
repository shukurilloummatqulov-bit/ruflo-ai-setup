# Ruflo Examples

## Test Scripts

### Swarm Test

```bash
bash examples/swarm-test.sh
```

Tests:
- Initialize hierarchical swarm
- Spawn coder agent
- Spawn tester agent
- Check swarm status

### GitHub Integration Test

```bash
bash examples/github-test.sh
```

Tests:
- GitHub configuration
- Token validation
- Repository access

## Claude Code Examples

### Swarm Coordination

In Claude Code:
```
/coordination-swarm-init
```

### Code Review

```
/github-code-review
```

### Multi-Agent Development

```
/sparc-architect
/sparc-tdd
/sparc-reviewer
```

### GitHub Automation

```
/github-pr-manager
/github-issue-tracker
/github-release-manager
```

## Command Line Examples

### Initialize Project

```bash
cd ~/ruflo-projects
npx ruflo@latest init wizard
```

### Agent Management

```bash
# List agents
npx ruflo@latest agent list

# Spawn agent
npx ruflo@latest agent spawn --type coder --name my-agent

# Get agent metrics
npx ruflo@latest agent metrics --agent-id [id]
```

### Memory Operations

```bash
# Store pattern
npx ruflo@latest memory store \
  --key "auth-implementation" \
  --value "OAuth2 pattern" \
  --namespace patterns

# Search patterns
npx ruflo@latest memory search \
  --query "authentication" \
  --namespace patterns
```

### Swarm Operations

```bash
# Initialize swarm
npx ruflo@latest swarm init --topology hierarchical

# Spawn swarm
npx ruflo@latest swarm spawn --agents researcher,coder,tester

# Check status
npx ruflo@latest swarm status
```

## Next Steps

1. Run test scripts
2. Try Claude Code commands
3. Explore agent types
4. Build custom workflows
5. Integrate with GitHub
