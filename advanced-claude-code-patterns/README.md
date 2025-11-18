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

The intelligent installer installs agents and commands to a specific project with support for AWS Bedrock and pricing optimization:

```bash
# Install to current project with Anthropic API
./install.sh .

# Install to specific project with AWS Bedrock (EU regions)
./install.sh /path/to/project --bedrock

# Install with Bedrock + enable Opus (higher cost, maximum performance)
./install.sh . --bedrock --enable-opus
```

**What it does:**
- ✅ Installs to project-specific `.claude/` directory
- ✅ Automatically transforms model IDs for AWS Bedrock
- ✅ Pricing optimization: disables Opus by default (uses Sonnet 4.5)
- ✅ Updates existing installations intelligently
- ✅ Verifies installation integrity
- ✅ Never modifies original repository files

**Options:**
```bash
./install.sh <project-path>                    # Install with Anthropic API
./install.sh <project-path> --bedrock          # Use AWS Bedrock model IDs (EU)
./install.sh <project-path> --enable-opus      # Enable Opus (default: false)
./install.sh --help                            # Show all options and examples
```

**Model Mappings:**

Anthropic API (default):
- `sonnet` → `sonnet`
- `opus` → `opus` (or `sonnet` if --enable-opus=false)
- `haiku` → `haiku`

AWS Bedrock (--bedrock):
- `sonnet` → `anthropic.claude-sonnet-4-5-20250929-v1:0`
- `opus` → `anthropic.claude-opus-4-1-20250805-v1:0` (or sonnet-4-5 if --enable-opus=false)
- `haiku` → `anthropic.claude-haiku-4-5-20251001-v1:0`

**💡 Pricing Tip:** By default, Opus agents use Sonnet 4.5 to reduce costs by ~70%. Use `--enable-opus` only when maximum performance is required.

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

**Note:** Manual installation does NOT transform model IDs for Bedrock or optimize pricing. Use the intelligent installer for these features.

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

To update to the latest version in your project:

```bash
cd advanced-claude-code-patterns
git pull

# Update your project (maintains same configuration)
./install.sh /path/to/your/project --bedrock  # If using Bedrock
./install.sh /path/to/your/project             # If using Anthropic API
```

### What Gets Installed

**Project Installation** (`<project-path>/.claude/`):
- **25 Production Agents**: Architecture, security, testing, documentation, agile roles, performance
- **22 Commands**: Including `/generate:agent`, `/generate:command`, `/generate:hook` generators
- All agents automatically configured for your chosen platform (Anthropic API or AWS Bedrock)
- Model IDs optimized for pricing by default (Opus → Sonnet 4.5)

**Additional Capabilities** (using installed generators):
- Create custom agents with `/generate:agent`
- Create custom commands with `/generate:command`
- Create custom hooks with `/generate:hook`

**Note**: Installation is project-specific. Each project can have different configurations (Bedrock vs API, Opus enabled/disabled).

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