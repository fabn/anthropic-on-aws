# Generator Commands

Meta-commands for creating project-specific Claude Code components with production-ready best practices.

## Overview

The generator commands help you create custom agents, commands, and hooks tailored to your project's needs. These are **global commands** installed in `~/.claude/commands/` that generate **local, project-specific** components in your project's `.claude/` directory.

**Key Concept**: Install generators globally once, use them to create project-specific components everywhere.

## Available Generators

### `/generate:agent` - Agent Generator
Create specialized Claude Code agents for your project.

**Usage:**
```bash
# Full specification
/generate:agent "site-explorer" "Navigate website in headless mode using playwright to create detailed site map with optional auth from .env" --tools:Read,Write,Grep,WebSearch --model:sonnet

# Minimal (prompts for tools and model)
/generate:agent "terraform-helper" "Execute and explain terraform commands"

# Name only (fully interactive)
/generate:agent "api-tester"
```

**Features:**
- ✅ Interactive tool selection with MCP discovery
- ✅ Smart model selection (haiku/sonnet/opus) with cost breakdown
- ✅ Saves to `.claude/agents/` (project-specific)
- ✅ 150-line limit enforcement
- ✅ Working code examples included
- ✅ Quality validation before saving

### `/generate:command` - Command Generator
Create workflow orchestration commands using agents.

**Usage:**
```bash
# With description
/generate:command "explore-site" "Navigate and analyze website structure"

# Minimal (prompts for agent selection)
/generate:command "terraform-plan" "Execute terraform plan and analyze output"

# Name only (fully interactive)
/generate:command "security-audit"
```

**Features:**
- ✅ Auto-discovers agents from `.claude/agents/` and `~/.claude/agents/`
- ✅ Smart agent suggestions based on command description
- ✅ Parallel vs sequential orchestration guidance
- ✅ Saves to `.claude/commands/` (project-specific)
- ✅ Usage examples generated automatically
- ✅ Error handling included

### `/generate:hook` - Hook Generator
Create lifecycle automation for quality gates and CI/CD.

**Usage:**
```bash
/generate:hook "pre-commit-quality" "PreCommit" --blocking
/generate:hook "security-gates" "PreDeploy" --blocking --agents:security-reviewer
/generate:hook "command-audit" "PreToolUse"
```

**Features:**
- ✅ PreCommit, PreDeploy, PreToolUse, PostToolUse support
- ✅ Language-specific templates (Python, JS, Go, Rust)
- ✅ Agent integration
- ✅ Blocking/non-blocking configuration
- ✅ Saves to `.claude/hooks/` (project-specific)

## Installation

### Prerequisites
```bash
# Ensure Claude Code is installed
claude --version

# Clone repository
git clone https://github.com/aws-samples/anthropic-on-aws.git
cd anthropic-on-aws/advanced-claude-code-patterns
```

### Quick Install (Recommended)
```bash
# Use the intelligent installer
./install.sh
```

The installer will:
- Detect existing installations
- Create backups automatically
- Install/update incrementally
- Verify installation
- Show usage examples

### Manual Install
```bash
# Install all agents globally
rsync -av agents/ ~/.claude/agents/

# Install all commands globally (including generators)
rsync -av commands/ ~/.claude/commands/

# Install hooks globally (optional)
rsync -av hooks/ ~/.claude/hooks/
```

### Verify Installation
```bash
# Test generator commands are available
/generate:agent --help
/generate:command --help
/generate:hook --help

# List installed agents
ls ~/.claude/agents/

# List installed commands
ls ~/.claude/commands/
```

## Usage Workflow

### 1. Start with an Agent
Generate a specialized agent for your project's needs:

```bash
cd my-project/

# Create agent that uses Terraform
/generate:agent "terraform-analyzer" "Analyze terraform configurations and provide recommendations"
```

**Interactive prompts will ask:**
- Which tools to include (with MCP discovery)
- Which model to use (cost/capability breakdown)

**Result:** `.claude/agents/terraform-analyzer.md` created

### 2. Create a Command that Uses It
Generate a command that orchestrates your agent:

```bash
/generate:command "tf-audit" "Complete terraform audit and validation"
```

**Interactive prompts will ask:**
- Which agents to use (shows your terraform-analyzer + global agents)
- Parallel or sequential execution

**Result:** `.claude/commands/tf-audit.md` created

### 3. Automate with Hooks (Optional)
Add quality gates to enforce standards:

```bash
/generate:hook "terraform-validation" "PreDeploy" --blocking
```

**Result:** `.claude/hooks/terraform-validation.json` created

### 4. Use Your Custom Workflow
```bash
# Use the agent directly
@terraform-analyzer

# Use the command
/tf-audit ./infrastructure

# Hooks run automatically on PreDeploy
```

## Real-World Examples

### Example 1: Website Testing Workflow

```bash
# 1. Create playwright agent
/generate:agent "web-navigator" "Navigate websites using playwright with auth support"
# Select tools: Read, Write, mcp__playwright__*, mcp__filesystem__*
# Select model: sonnet

# 2. Create testing command
/generate:command "test-site" "Comprehensive website testing and validation"
# Select agents: web-navigator, test-generator, qa-engineer
# Type: parallel

# 3. Add pre-deploy hook
/generate:hook "web-tests" "PreDeploy" --blocking --agents:web-navigator

# 4. Use it
/test-site https://example.com
```

### Example 2: Infrastructure Workflow

```bash
# 1. Create terraform agent
/generate:agent "tf-expert" "Terraform operations and analysis"
# Tools: Read, Grep, Bash, mcp__terraform__*
# Model: sonnet

# 2. Create plan analysis command
/generate:command "tf-plan-review" "Execute and analyze terraform plan"
# Agents: tf-expert, security-reviewer
# Type: sequential (tf-expert → security-reviewer)

# 3. Use it
/tf-plan-review ./infrastructure/production
```

### Example 3: API Development Workflow

```bash
# 1. Create API testing agent
/generate:agent "api-validator" "REST API testing and validation"
# Tools: Bash, BashOutput, Read, Write
# Model: sonnet

# 2. Create development command
/generate:command "api-dev-cycle" "Complete API development cycle"
# Agents: api-validator, test-generator, documentation-agent
# Type: parallel

# 3. Add commit hook
/generate:hook "api-quality" "PreCommit" --blocking

# 4. Use it
/api-dev-cycle
```

## Project Structure

After using generators, your project will have:

```
my-project/
└── .claude/
    ├── agents/
    │   ├── terraform-analyzer.md    # Your custom agent
    │   ├── web-navigator.md         # Another custom agent
    │   └── api-validator.md         # Project-specific
    ├── commands/
    │   ├── tf-audit.md              # Your custom command
    │   ├── test-site.md             # Workflow automation
    │   └── api-dev-cycle.md         # Development workflow
    └── hooks/
        ├── terraform-validation.json # Quality gates
        ├── web-tests.json           # Testing automation
        └── api-quality.json         # Pre-commit checks
```

**Meanwhile, global installation provides:**
```
~/.claude/
├── agents/
│   ├── security-reviewer.md        # From this repo
│   ├── test-generator.md           # From this repo
│   ├── architect.md                # From this repo
│   └── ...                         # 23 production agents
├── commands/
│   ├── generate/
│   │   ├── generate-agent.md       # Generator (you're here)
│   │   ├── generate-command.md     # Generator
│   │   └── generate-hook.md        # Generator
│   ├── docs/                       # Documentation commands
│   ├── epcc/                       # EPCC workflow
│   └── tdd/                        # TDD commands
└── hooks/                          # Example hooks
```

## Best Practices

### Agent Design
1. **Single Responsibility**: One clear purpose per agent
2. **Minimal Tools**: Only include tools actually needed (4-8 is ideal)
3. **Right Model**: Haiku for simple, Sonnet for standard, Opus for complex
4. **Working Examples**: Include 2-3 code examples in agent
5. **Under 150 Lines**: Keep agents focused and maintainable

### Command Design
1. **Clear Workflow**: Users understand what will happen
2. **2-4 Agents**: Optimal for most workflows
3. **Parallel When Possible**: Faster execution, multiple perspectives
4. **Sequential When Needed**: When there are dependencies
5. **Concrete Examples**: Show real-world usage

### Hook Design
1. **Fast Execution**: PreCommit hooks under 30 seconds
2. **Appropriate Blocking**: Critical checks block, warnings don't
3. **Clear Feedback**: Explain what failed and why
4. **Language-Specific**: Tailor to project's stack
5. **Idempotent**: Safe to run multiple times

## Updating

### Update Global Installation
```bash
cd advanced-claude-code-patterns
git pull
./install.sh
```

The intelligent installer will:
- Detect what's changed
- Backup existing files
- Update only modified components
- Preserve your custom modifications

### Update Specific Component
```bash
# Update just agents
rsync -av agents/ ~/.claude/agents/

# Update just commands
rsync -av commands/ ~/.claude/commands/
```

## Troubleshooting

### Generator Commands Not Found
```bash
# Verify installation
ls ~/.claude/commands/generate/

# Re-install if needed
rsync -av commands/ ~/.claude/commands/

# Test
/generate:agent --help
```

### Generated Component Not Working
```bash
# For agents
ls .claude/agents/          # Check it was created
cat .claude/agents/my-agent.md  # Verify content

# For commands
ls .claude/commands/
cat .claude/commands/my-cmd.md

# For hooks
ls .claude/hooks/
cat .claude/hooks/my-hook.json
jq . .claude/hooks/my-hook.json  # Validate JSON
```

### MCP Tools Not Discovered
```bash
# List available MCP servers
claude mcp list

# Debug MCP connectivity
claude --mcp-debug

# Add missing MCP server
claude mcp add terraform -- npx @modelcontextprotocol/server-terraform
```

### Agent/Command Conflicts
```bash
# List all agents (global + local)
ls ~/.claude/agents/ .claude/agents/

# Local agents override global
# Rename conflicting agent to avoid issues
mv .claude/agents/test.md .claude/agents/my-test.md
```

## Advanced Usage

### Generate Agent with Specific MCP
```bash
# For Terraform projects
/generate:agent "tf-pro" "Advanced terraform operations"
# When prompted, select: mcp__terraform__* tools

# For GitHub workflows
/generate:agent "gh-automator" "GitHub automation"
# When prompted, select: mcp__github__* tools

# For browser automation
/generate:agent "web-bot" "Web automation and testing"
# When prompted, select: mcp__playwright__* tools
```

### Create Multi-Agent Pipelines
```bash
/generate:command "full-stack-deploy" "Complete deployment pipeline"
# Select agents in order:
# 1. @test-generator (verify tests)
# 2. @security-reviewer (scan vulnerabilities)
# 3. @performance-profiler (benchmark)
# 4. @deployment-agent (deploy)
# Choose: Sequential execution
```

### Organize by Category
```bash
# Create category directories
mkdir -p .claude/commands/terraform
mkdir -p .claude/commands/api
mkdir -p .claude/commands/deploy

# Generate into categories
# Then manually move generated commands
mv .claude/commands/tf-*.md .claude/commands/terraform/
```

## Contributing

### Report Issues
If you find bugs or have suggestions:
https://github.com/aws-samples/anthropic-on-aws/issues

### Extend Generators
To add new generator features:
1. Fork repository
2. Modify generator commands
3. Test thoroughly
4. Submit pull request

## Quick Reference Card

```bash
# GENERATE AGENTS (project-specific)
/generate:agent "name" "description" --tools:X,Y --model:sonnet

# GENERATE COMMANDS (project-specific)
/generate:command "name" "description" --agents:X,Y

# GENERATE HOOKS (project-specific)
/generate:hook "name" "PreCommit|PreDeploy" --blocking

# INSTALL (run once globally)
./install.sh

# UPDATE (re-run to update)
cd advanced-claude-code-patterns && git pull && ./install.sh

# VERIFY
ls ~/.claude/agents/    # See global agents
ls ~/.claude/commands/  # See global commands
ls .claude/agents/      # See project agents
ls .claude/commands/    # See project commands
```

---

**Remember**: Generators are global (installed once), components they create are local (per-project). This keeps your projects independent while sharing the tooling.
