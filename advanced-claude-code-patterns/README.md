# Claude Code Advanced Patterns - Complete Implementation Package

> **Transform your development workflow with production-ready Claude Code agents, hooks, and automation patterns**

This comprehensive package provides everything you need to implement advanced Claude Code workflows in your projects, from simple automation to complex enterprise deployments.

## 🎯 What's Included

This package delivers **55+ production-ready components** that you can use immediately:

- **25 Custom Agents** - Specialized AI assistants for architecture, security, performance, testing, UX, documentation, agile roles, and more
- **10 Hook Configurations** - Automated quality gates, lifecycle management, and Python utilities  
- **18 Slash Commands** - Quick actions with argument support including complete Diataxis documentation workflow
- **5 CLAUDE.md Templates** - Project-specific configurations
- **14 Documentation Guides** - Comprehensive implementation instructions
- **MCP Integration Patterns** - External tool integrations

## 🚀 Start Here

### For Different Audiences

| If You Are... | Start With... | Why? |
|--------------|--------------|------|
| **New to Advanced Patterns** | [📖 Quick Start Guide](docs/quick-start.md) | Get running in 5 minutes with practical examples |
| **Building Custom Agents** | [🤖 Agent Development Guide](docs/agents-guide.md) | Learn to create specialized AI assistants |
| **Creating Documentation** | [📝 Documentation Agents](agents/) | Auto-generate tutorials, how-tos, references |
| **Agile Team Support** | [🎯 Agile Agents Guide](docs/agile-agents-guide.md) | Complete agile team in AI agents |
| **Setting Up a Project** | [📁 CLAUDE.md Templates](templates/) | Choose a template for your project type |
| **Debugging Issues** | [🔧 Troubleshooting Guide](docs/troubleshooting.md) | Solve common problems quickly |
| **Learning Best Practices** | [✨ Best Practices Guide](docs/best-practices.md) | Production-ready patterns and tips |

### Quick Navigation Map

```
START HERE
    │
    ├── 📖 docs/quick-start.md (5-minute setup)
    │       ↓
    ├── Choose Your Path:
    │   │
    │   ├── Path 1: Custom Development
    │   │   ├── 🤖 agents/ (Ready-to-use agents)
    │   │   ├── 📚 docs/agents-guide.md (How to create agents)
    │   │   └── 🎮 commands/ (Slash commands)
    │   │
    │   ├── Path 2: Automation & CI/CD
    │   │   ├── 🔗 hooks/ (Lifecycle hooks)
    │   │   ├── 📚 docs/hooks-guide.md (Hook implementation)
    │   │
    │   └── Path 3: Project Setup
    │       ├── 📁 templates/ (CLAUDE.md templates)
    │       ├── 🔌 integrations/ (MCP setup)
    │       └── 📚 docs/best-practices.md (Patterns)
    │
    └── 📚 docs/README.md (Complete documentation index)
```

## 💡 Quick Examples

### Example 1: Add Security Review to Your Project
```bash
# Copy the security reviewer agent
# For global use (all projects):
cp agents/security-reviewer.md ~/.claude/agents/
# OR for this project only:
cp agents/security-reviewer.md .claude/agents/

# Run security review
claude -p "Review my code for OWASP vulnerabilities"
```

### Example 2: Automate PR Reviews
```bash
# Set up GitHub integration
claude mcp add github --env GITHUB_TOKEN=${GITHUB_TOKEN} -- npx @modelcontextprotocol/server-github

# Copy the code review command (global or project):
cp commands/code-review.md ~/.claude/commands/  # Global
# OR
cp commands/code-review.md .claude/commands/    # Project-specific

# Review a PR
claude -p "/code-review PR #123"
```

### Example 3: Generate Smart Documentation
```bash
# Copy the documentation commands and agents
cp commands/docs/*.md ~/.claude/commands/
cp agents/docs-*.md ~/.claude/agents/

# Generate comprehensive documentation with smart routing
# Documentation is created in organized subdirectories:
claude -p "/docs-create 'authentication system' --learning"  # Creates: tutorial + explanation
claude -p "/docs-create 'deploy to AWS' --working"        # Creates: how-to + reference
claude -p "/docs-create 'API endpoints' --complete"       # Creates: complete documentation set
claude -p "/docs-create 'microservices' --understanding" # Creates: explanation + reference
```

### Example 4: Set Up Quality Gates
```bash
# Copy the quality gates hook
cp hooks/quality_gates.json ~/.claude/hooks/

# Now commits will automatically run:
# - Code formatting
# - Linting
# - Security scanning
# - Test coverage checks
git commit -m "feat: new feature"
```

## 📦 Package Structure

```
claude-code-advanced-patterns/
│
├── 📖 README.md                    # You are here!
├── 📝 CLAUDE.md                    # Project configuration
├── 🤝 CONTRIBUTING.md              # Contribution guidelines
├── 📄 LICENSE                      # MIT License
│
├── 🤖 agents/                      # 25 production-ready agents
│   ├── system-designer.md         # High-level system architecture (sonnet)
│   ├── tech-evaluator.md          # Technology choice evaluation (sonnet)
│   ├── architecture-documenter.md # Architecture documentation (opus)
│   ├── security-reviewer.md       # OWASP security analysis (opus)
│   ├── performance-profiler.md    # Performance bottleneck analysis (sonnet)
│   ├── optimization-engineer.md   # Performance optimization implementation (opus)
│   ├── test-generator.md          # Test suite creation (sonnet)
│   ├── documentation-agent.md     # Auto documentation (sonnet)
│   ├── docs-tutorial-agent.md     # Learning-oriented docs (sonnet)
│   ├── docs-howto-agent.md        # Task-oriented docs (sonnet)
│   ├── docs-reference-agent.md    # Information-oriented docs (sonnet)
│   ├── docs-explanation-agent.md  # Understanding-oriented docs (sonnet)
│   ├── deployment-agent.md        # CI/CD orchestration (sonnet)
│   ├── code-archaeologist.md      # Legacy code analysis (opus)
│   ├── ux-optimizer.md            # UX/DX optimization (opus)
│   ├── ui-designer.md             # UI implementation (sonnet)
│   ├── project-manager.md         # Product strategy & requirements (opus)
│   ├── scrum-master.md           # Agile facilitation (sonnet)
│   ├── product-owner.md          # Product vision & backlog (opus)
│   ├── business-analyst.md       # Requirements analysis (sonnet)
│   └── qa-engineer.md            # Quality assurance (sonnet)
│
├── 🎮 commands/                    # 18 slash commands with argument support
│   ├── analyze-performance.md     # Performance analysis
│   ├── code-review.md             # Comprehensive review
│   ├── docs/                      # Documentation creation workflow (5)
│   │   ├── docs-create.md         # Documentation orchestrator
│   │   ├── docs-tutorial.md       # Learning-oriented tutorials
│   │   ├── docs-howto.md          # Task-oriented guides
│   │   ├── docs-reference.md      # Technical reference specs
│   │   └── docs-explanation.md    # Understanding-oriented docs
│   ├── epcc/                      # EPCC workflow commands (4)
│   │   ├── epcc-explore.md        # Exploration phase
│   │   ├── epcc-plan.md           # Planning phase
│   │   ├── epcc-code.md           # Coding phase
│   │   └── epcc-commit.md         # Commit phase
│   ├── generate-tests.md          # Test generation
│   ├── permission-audit.md        # Security permissions audit
│   ├── refactor-code.md           # Code refactoring
│   ├── security-scan.md           # Security audit
│   └── tdd/                       # TDD workflow commands (2)
│       ├── tdd-bugfix.md          # TDD bug fixing
│       └── tdd-feature.md         # TDD feature development
│
├── 🔗 hooks/                       # Lifecycle hooks and utilities
│   ├── quality_gates.json         # Pre-commit checks
│   ├── auto_recovery.json         # Error recovery
│   ├── notifications.json         # Team alerts
│   ├── compliance.json            # Regulatory checks
│   ├── performance_monitor.json   # Resource tracking
│   ├── security_gates.json        # Security validations
│   ├── EXIT_CODES_GUIDE.md        # Hook exit code documentation
│   ├── example_settings.json      # Example settings configuration
│   ├── black_formatter.py         # Python code formatter hook
│   ├── python_lint.py             # Python linting hook
│   ├── log_tool_use.py            # Tool usage logging hook
│   ├── use_uv.py                  # UV package manager hook
│   ├── ruff.toml                  # Ruff linter configuration
│   └── utils/                     # Hook utility scripts
│       └── create_audio_files.py  # Audio notification utility
│
├── 📁 templates/                   # 5 CLAUDE.md templates
│   ├── python_web_app.md         # Django/FastAPI
│   ├── data_science.md           # ML/AI projects
│   ├── devops.md                 # Infrastructure
│   ├── microservices.md          # Distributed systems
│   └── enterprise.md             # Large-scale apps
│
├── 🔌 integrations/               # MCP integration guide
│   ├── mcp-integration-guide.md  # How to use MCP servers
│   └── README.md                  # MCP overview
│
├── 📚 docs/                       # 14 comprehensive guides
│   ├── README.md                  # Documentation hub
│   ├── agents-guide.md            # Agent development
│   ├── agile-agents-guide.md      # Agile team agents
│   ├── best-practices.md          # Production patterns
│   ├── commands-guide.md          # Slash commands with arguments
│   ├── epcc-workflow-diagram.md   # EPCC visual diagram
│   ├── epcc-workflow-guide.md     # EPCC methodology
│   ├── extended-thinking-guide.md # Advanced reasoning
│   ├── hooks-guide.md             # Hook implementation
│   ├── model-selection-guide.md   # Sonnet vs Opus strategy
│   ├── permissions-security-guide.md # Security best practices
│   ├── quick-start.md             # 5-minute setup
│   ├── tdd-workflow-guide.md      # Test-driven development
│   ├── troubleshooting.md         # Problem solving
│
└── 📝 use-cases/                   # Developer scenarios
    └── developer-scenarios.md     # Real-world use cases
```

## 🎓 Learning Path

### Day 1: Quick Start (2-3 hours)
- [ ] Complete [Quick Start Guide](docs/quick-start.md) (30 min)
- [ ] Install Claude Code using NPM or native installer (15 min)
- [ ] Authenticate and configure Claude Code (15 min)
- [ ] Set up your first agent (1 hour)
- [ ] Run a simple command (30 min)

### Day 2: Core Components (3-4 hours)
- [ ] Create a custom hook (1 hour)
- [ ] Configure a basic workflow (1 hour)
- [ ] Test agent composition (1 hour)
- [ ] Explore MCP integrations (1 hour)

### Day 3: Customization (2-3 hours)
- [ ] Build an agent for your specific needs (1 hour)
- [ ] Create project-specific commands (30 min)
- [ ] Design a multi-stage workflow (1 hour)
- [ ] Set up quality gates (30 min)

### Day 4: Advanced Patterns (3-4 hours)
- [ ] Implement EPCC workflow (1 hour)
- [ ] Configure TDD patterns (1 hour)
- [ ] Set up extended thinking (30 min)
- [ ] Create agent personas (1 hour)

### Day 5: Production Ready (2-3 hours)
- [ ] Apply security best practices (1 hour)
- [ ] Set up monitoring hooks (30 min)
- [ ] Configure deployment automation (1 hour)
- [ ] Optimize model selection (30 min)

### Weekend Project: Full Implementation
- [ ] Choose a real project
- [ ] Implement complete agent suite
- [ ] Set up all relevant workflows
- [ ] Document your setup
- [ ] Share with team

## 🚦 Quick Start Checklist

- [ ] Clone this repository:
  ```bash
  git clone https://github.com/aws-samples/anthropic-on-aws.git
  cd anthropic-on-aws/advanced-claude-code-patterns
  ```
- [ ] Install Claude Code (see installation instructions below)
- [ ] Install Advanced Patterns (agents, commands, hooks)
- [ ] Choose a [project template](templates/) that matches your stack
- [ ] Read [best practices](docs/best-practices.md)
- [ ] Join the community for support

## ⚡ Quick Install Advanced Patterns

### Prerequisites
Make sure Claude Code is installed first (see [Installing Claude Code](#-installing-claude-code) below).

### Option 1: Intelligent Installer (Recommended)

The intelligent installer supports both global and project-specific installation with AWS Bedrock and pricing optimization:

```bash
# Install globally (available in all projects)
./install.sh --global

# Install globally with AWS Bedrock (EU regions)
./install.sh --global --bedrock

# Install to current project
./install.sh --project .

# Install to specific project with AWS Bedrock
./install.sh --project /path/to/project --bedrock

# Install with Bedrock + enable Opus (higher cost, maximum performance)
./install.sh --global --bedrock --enable-opus
./install.sh --project . --bedrock --enable-opus
```

**What it does:**
- ✅ Supports both global (`~/.claude/`) and project-specific (`.claude/`) installation
- ✅ Installs agents and commands to your target directory
- ✅ Pricing optimization: replaces `model: opus` with `model: sonnet` in agents by default (use `--enable-opus` to keep opus)
- ✅ Updates existing installations intelligently
- ✅ Verifies installation integrity
- ✅ Never modifies original repository files

**Options:**
```bash
./install.sh --global [OPTIONS]                # Install globally to ~/.claude/
./install.sh --project <path> [OPTIONS]        # Install to project <path>/.claude/
  --enable-opus                                # Keep opus model (default: replace with sonnet)
  --help                                       # Show all options and examples
```

**💡 Pricing Optimization:** By default, all `model: opus` entries in agents are replaced with `model: sonnet` to reduce costs by ~70%. Use `--enable-opus` only when maximum performance is required.

**💡 Model Configuration:** After installation, configure model IDs in your `settings.json` (see "Configuring Models for AWS Bedrock" section below).

### Option 2: Manual Install

Install specific components to your project manually:

```bash
# Install to current project
mkdir -p .claude/agents .claude/commands
rsync -av agents/ .claude/agents/
rsync -av commands/ .claude/commands/

# Or install selectively
mkdir -p .claude/agents .claude/commands/generate
cp agents/security-reviewer.md .claude/agents/
cp commands/generate/*.md .claude/commands/generate/
```

**Note:** After manual installation, configure model IDs in your `settings.json` (see "Configuring Models for AWS Bedrock" section below).

### Verify Installation

```bash
# Navigate to your project
cd /path/to/your/project

# Test that agents are available
ls .claude/agents/

# Test generator commands are available
ls .claude/commands/generate/

# Verify model IDs (if using Bedrock)
grep "^model:" .claude/agents/architect.md
```

### Update Installation

To update to the latest version:

```bash
cd advanced-claude-code-patterns
git pull

# Update global installation (maintains same configuration)
./install.sh --global --bedrock              # If using Bedrock
./install.sh --global                        # If using Anthropic API

# Or update specific project installation
./install.sh --project /path/to/project --bedrock   # If using Bedrock
./install.sh --project /path/to/project              # If using Anthropic API
```

### What Gets Installed

**Global Installation** (`~/.claude/`):
- **25 Production Agents**: Architecture, security, testing, documentation, agile roles, performance
- **22 Commands**: Including `/generate:agent`, `/generate:command`, `/generate:hook` generators
- Available in **all projects** on your system
- Ideal for personal development workflow

**Project Installation** (`<project-path>/.claude/`):
- Same agents and commands as global installation
- Project-specific configuration
- Each project can use different settings (Bedrock vs API, Opus enabled/disabled)
- Ideal for team projects with specific requirements

**All installations include:**
- Agents automatically configured for your chosen platform (Anthropic API or AWS Bedrock)
- Model IDs optimized for pricing by default (Opus → Sonnet 4.5)
- Generator commands to create custom agents, commands, and hooks

**Note**: Global and project installations can coexist. Project-specific agents take precedence over global ones.

See [commands/generate/README.md](commands/generate/README.md) for detailed generator documentation.

## 📦 Installing Claude Code

### Prerequisites
- A terminal or command prompt
- Node.js 18 or newer (for NPM install method)

### Installation Options

#### Option 1: NPM Install (Recommended if you have Node.js)
```bash
npm install -g @anthropic-ai/claude-code
```

#### Option 2: Native Install (Beta)

**macOS, Linux, or WSL:**
```bash
curl -fsSL claude.ai/install.sh | bash
```

**Windows PowerShell:**
```powershell
irm https://claude.ai/install.ps1 | iex
```

### After Installation

1. Start Claude Code by running `claude` in your project directory:
```bash
cd your-project
claude
```

2. On first run, you'll be prompted to authenticate with your Anthropic account

3. Test the installation:
```bash
claude --version
```

For more details on credential management and configuration, see the [official Claude Code documentation](https://docs.anthropic.com/en/docs/claude-code).

## 🔧 Configuring Models for AWS Bedrock

After installing Claude Code and the advanced patterns, configure your `settings.json` to use AWS Bedrock models. The configuration maps the short model names (haiku, sonnet, opus) to specific Bedrock model IDs in your region.

### Configuration Location

The `settings.json` file can be placed:
- **Globally**: `~/.claude/settings.json` (applies to all projects)
- **Per-project**: `<project-path>/.claude/settings.json` (overrides global settings for that project)

### Example Configuration for EU Region

```json
{
  "env": {
    "CLAUDE_CODE_USE_BEDROCK": "1",
    "AWS_REGION": "eu-north-1",
    "BEDROCK_SONNET_MODEL_ID": "eu.anthropic.claude-sonnet-4-5-20250929-v1:0",
    "BEDROCK_HAIKU_MODEL_ID": "eu.anthropic.claude-haiku-4-5-20251001-v1:0",
    "BEDROCK_OPUS_MODEL_ID": "eu.anthropic.claude-opus-4-1-20250805-v1:0",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "eu.anthropic.claude-sonnet-4-5-20250929-v1:0",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "eu.anthropic.claude-haiku-4-5-20251001-v1:0",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "eu.anthropic.claude-opus-4-1-20250805-v1:0"
  }
}
```

### Configuration Variables Explained

| Variable | Description | Example |
|----------|-------------|---------|
| `CLAUDE_CODE_USE_BEDROCK` | Enable Bedrock mode | `"1"` |
| `AWS_REGION` | AWS region for Bedrock | `"eu-north-1"`, `"us-east-1"` |
| `BEDROCK_SONNET_MODEL_ID` | Bedrock model ID for Sonnet | `"eu.anthropic.claude-sonnet-4-5-20250929-v1:0"` |
| `BEDROCK_HAIKU_MODEL_ID` | Bedrock model ID for Haiku | `"eu.anthropic.claude-haiku-4-5-20251001-v1:0"` |
| `BEDROCK_OPUS_MODEL_ID` | Bedrock model ID for Opus | `"eu.anthropic.claude-opus-4-1-20250805-v1:0"` |
| `ANTHROPIC_DEFAULT_SONNET_MODEL` | Default Sonnet model | Same as `BEDROCK_SONNET_MODEL_ID` |
| `ANTHROPIC_DEFAULT_HAIKU_MODEL` | Default Haiku model | Same as `BEDROCK_HAIKU_MODEL_ID` |
| `ANTHROPIC_DEFAULT_OPUS_MODEL` | Default Opus model | Same as `BEDROCK_OPUS_MODEL_ID` |

### Model ID Format by Region

The model ID format varies by region:

**EU Regions** (eu-north-1, eu-central-1):
```
eu.anthropic.claude-{model}-{version}-v1:0
```

**US Regions** (us-east-1, us-west-2):
```
anthropic.claude-{model}-{version}-v1:0
```

### Regional Configuration Examples

**US East (us-east-1):**
```json
{
  "env": {
    "CLAUDE_CODE_USE_BEDROCK": "1",
    "AWS_REGION": "us-east-1",
    "BEDROCK_SONNET_MODEL_ID": "anthropic.claude-sonnet-4-5-20250929-v1:0",
    "BEDROCK_HAIKU_MODEL_ID": "anthropic.claude-haiku-4-5-20251001-v1:0",
    "BEDROCK_OPUS_MODEL_ID": "anthropic.claude-opus-4-1-20250805-v1:0",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "anthropic.claude-sonnet-4-5-20250929-v1:0",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "anthropic.claude-haiku-4-5-20251001-v1:0",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "anthropic.claude-opus-4-1-20250805-v1:0"
  }
}
```

**Asia Pacific (ap-southeast-1):**
```json
{
  "env": {
    "CLAUDE_CODE_USE_BEDROCK": "1",
    "AWS_REGION": "ap-southeast-1",
    "BEDROCK_SONNET_MODEL_ID": "anthropic.claude-sonnet-4-5-20250929-v1:0",
    "BEDROCK_HAIKU_MODEL_ID": "anthropic.claude-haiku-4-5-20251001-v1:0",
    "BEDROCK_OPUS_MODEL_ID": "anthropic.claude-opus-4-1-20250805-v1:0",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "anthropic.claude-sonnet-4-5-20250929-v1:0",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "anthropic.claude-haiku-4-5-20251001-v1:0",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "anthropic.claude-opus-4-1-20250805-v1:0"
  }
}
```

### How It Works

1. **Short Names in Agents**: Agents use short names (`model: sonnet`, `model: opus`, `model: haiku`)
2. **Environment Variables Map**: Claude Code reads the environment variables and maps short names to full Bedrock model IDs
3. **Regional Support**: Different regions use different ID formats (EU regions prefix with `eu.`)

### Verifying Configuration

After creating your `settings.json`:

```bash
# Test with a simple prompt
claude "Hello, which model are you using?"

# Check if Bedrock is configured correctly
cat ~/.claude/settings.json  # or .claude/settings.json for project-specific

# Verify environment variables are loaded
claude --help  # Should work without errors
```

### Troubleshooting

**Issue**: Models not found or authentication errors
- **Solution**: Verify your AWS credentials are configured (`aws configure`)
- Check that the model IDs match your region's format
- Ensure `CLAUDE_CODE_USE_BEDROCK="1"` is set

**Issue**: Wrong model being used
- **Solution**: Check that both `BEDROCK_*_MODEL_ID` and `ANTHROPIC_DEFAULT_*_MODEL` variables are set to the same value

**Issue**: Permission denied errors
- **Solution**: Verify your IAM role/user has permissions to invoke Bedrock models in your region

## 💰 Model Selection Strategy

This package implements smart model selection for cost optimization:

- **Sonnet (Default)**: Used for routine tasks - 80% of operations
  - Test generation
  - Documentation
  - Simple refactoring
  - Deployment automation

- **Opus (Complex Tasks)**: Reserved for sophisticated analysis - 20% of operations
  - Security vulnerability detection
  - Performance optimization
  - Legacy code archaeology
  - Complex debugging

**Result**: 70% cost reduction while maintaining quality!

## 🏆 Real-World Use Cases

This package addresses these production scenarios:

### Security & Compliance
- Automated OWASP security reviews
- GDPR/HIPAA compliance checking
- Secret detection and rotation
- Vulnerability scanning

### Development Efficiency
- Automated test generation with 80%+ coverage
- Smart code refactoring
- API documentation generation
- Legacy code modernization
- Purpose-driven documentation (tutorials, how-tos, references, explanations)

### Operations & Deployment
- CI/CD pipeline orchestration
- Incident response automation
- Performance monitoring
- Progressive deployments

### Team Collaboration
- Automated code reviews
- Developer onboarding
- Knowledge documentation
- Best practice enforcement


## 🤝 Contributing

We welcome contributions! Areas where you can help:

- Additional agent templates
- New workflow patterns
- Integration examples
- Documentation improvements
- Bug fixes and optimizations

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

### Quick Contribution Guide
1. Fork the repository: https://github.com/aws-samples/anthropic-on-aws
2. Create your feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m 'feat: Add amazing feature'`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 📚 Additional Resources

### Documentation
- [Complete Documentation](docs/README.md)
- [API Reference](docs/api-reference.md)
- [Video Tutorials](#) (Coming Soon)

### Community
- [GitHub Repository](https://github.com/aws-samples/anthropic-on-aws/tree/main/advanced-claude-code-patterns) - This project's repository
- [GitHub Discussions](https://github.com/anthropics/claude-code/discussions) - Official Claude Code discussions
- [Discord Server](#)
- [Stack Overflow Tag](https://stackoverflow.com/questions/tagged/claude-code)

### Official Resources
- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code)
- [Anthropic Blog](https://www.anthropic.com/blog)
- [Model Documentation](https://docs.anthropic.com)

## 📄 License

This project is provided under the MIT License. See [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

Built with insights from the Claude Code community and production deployments across various organizations.

---

## 🚀 Ready to Transform Your Development Workflow?

**Start with the [Quick Start Guide](docs/quick-start.md) →**

Or jump directly to:
- 🤖 [Create Your First Agent](docs/agents-guide.md#creating-your-first-agent)
- 🔗 [Set Up Automation Hooks](docs/hooks-guide.md#quick-start)

---

*Questions? Check the [Troubleshooting Guide](docs/troubleshooting.md) or open an issue.*

**Version**: 2.0.0 | **Last Updated**: 2025-08-10 | **Status**: 🎉 COMPLETE & PRODUCTION READY
**Latest Update**: Major cleanup - removed Python implementations, added argument support to all commands, fixed workflow agent references