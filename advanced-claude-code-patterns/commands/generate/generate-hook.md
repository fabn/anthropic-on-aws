---
name: generate:hook
description: Generate production-ready hook configuration for the current project
argument-hint: "[hook-name] [hook-type] [--blocking] [--agents:agent1,agent2]"
---

# Hook Configuration Generator

Generate a new Claude Code hook configuration that follows production-ready best practices for lifecycle automation.

## Arguments

- **hook-name**: Kebab-case name for the hook (e.g., "pre-commit-quality", "security-gates")
- **hook-type**: Type of hook - PreCommit, PreDeploy, PreToolUse, PostToolUse
- **--blocking**: Hook should block on failure (default: true for PreCommit/PreDeploy)
- **--agents**: Comma-separated list of agents to invoke (optional)

## Processing Logic

If arguments are missing, ask user to provide:
1. Hook name and purpose
2. Hook type (when it triggers)
3. Whether it should block on failure
4. Commands or agents to execute
5. What to validate/check

## Hook Types Explained

### PreCommit Hooks
Execute before git commits to enforce quality:
- Code formatting (black, prettier, etc.)
- Linting (flake8, eslint, etc.)
- Type checking (mypy, TypeScript)
- Unit tests
- Coverage checks

### PreDeploy Hooks
Execute before deployments to ensure safety:
- Security scans (@security-reviewer)
- Integration tests
- Dependency vulnerability checks
- Performance benchmarks
- Architecture validation

### PreToolUse Hooks
Execute before specific Claude Code tools:
- Bash command validation
- File write warnings
- Sensitive file protection
- Command audit logging

### PostToolUse Hooks
Execute after specific Claude Code tools:
- Success notifications
- Failure recovery
- Metrics collection
- Backup creation

## Hook Configuration Structure

```json
{
  "name": "Hook Name",
  "description": "What this hook does",
  "hooks": {
    "PreCommit": [
      {
        "type": "command",
        "command": "shell command to run",
        "blocking": true,
        "description": "What this check does"
      },
      {
        "type": "agent",
        "agent": "agent-name",
        "blocking": true,
        "args": "--flags",
        "description": "What this agent validates"
      }
    ]
  }
}
```

## Common Hook Patterns

### Quality Gates (PreCommit)
```json
{
  "name": "Code Quality Gates",
  "description": "Enforce code quality before commits",
  "hooks": {
    "PreCommit": [
      {
        "type": "command",
        "command": "black --check .",
        "blocking": true,
        "description": "Verify Python code formatting"
      },
      {
        "type": "command",
        "command": "pytest tests/ --quiet",
        "blocking": true,
        "description": "Run test suite"
      },
      {
        "type": "agent",
        "agent": "test-generator",
        "blocking": false,
        "args": "--verify-coverage",
        "description": "Check test coverage (warning only)"
      }
    ]
  }
}
```

### Security Gates (PreDeploy)
```json
{
  "name": "Security Validation",
  "description": "Security checks before deployment",
  "hooks": {
    "PreDeploy": [
      {
        "type": "agent",
        "agent": "security-reviewer",
        "blocking": true,
        "args": "--strict --check-dependencies",
        "description": "Comprehensive security scan"
      },
      {
        "type": "command",
        "command": "safety check --json",
        "blocking": true,
        "description": "Check for known CVEs"
      },
      {
        "type": "command",
        "command": "bandit -r . -f json",
        "blocking": true,
        "description": "Python security linting"
      }
    ]
  }
}
```

### Command Auditing (PreToolUse)
```json
{
  "name": "Command Audit Trail",
  "description": "Log all commands for compliance",
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "echo '${command}' >> .claude/audit.log",
            "blocking": false,
            "description": "Log bash commands"
          }
        ]
      },
      {
        "matcher": "Write",
        "hooks": [
          {
            "type": "command",
            "command": "test -f ${file_path} && echo 'WARNING: Overwriting ${file_path}'",
            "blocking": false,
            "description": "Warn on file overwrites"
          }
        ]
      }
    ]
  }
}
```

### Automated Recovery (PostToolUse)
```json
{
  "name": "Auto Recovery",
  "description": "Automatically fix common failures",
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Bash",
        "condition": "failed",
        "hooks": [
          {
            "type": "agent",
            "agent": "code-archaeologist",
            "args": "--diagnose-failure",
            "blocking": false,
            "description": "Analyze failure and suggest fixes"
          }
        ]
      }
    ]
  }
}
```

## Hook Execution Patterns

### Command Hooks
Execute shell commands:
```json
{
  "type": "command",
  "command": "pytest tests/ --cov --cov-fail-under=80",
  "blocking": true,
  "description": "Test suite with coverage requirement"
}
```

### Agent Hooks
Invoke Claude Code agents:
```json
{
  "type": "agent",
  "agent": "security-reviewer",
  "blocking": true,
  "args": "--check-dependencies --strict",
  "description": "Security audit with dependency scan"
}
```

### Python Script Hooks
Execute custom Python scripts:
```json
{
  "type": "command",
  "command": "python hooks/custom_validator.py ${file_path}",
  "blocking": true,
  "description": "Custom validation logic"
}
```

### Conditional Hooks
Only trigger on specific conditions:
```json
{
  "matcher": "Edit",
  "condition": "file_path.endsWith('.py')",
  "hooks": [
    {
      "type": "command",
      "command": "black ${file_path}",
      "blocking": false,
      "description": "Auto-format Python on edit"
    }
  ]
}
```

## Language-Specific Hook Examples

### Python Project
```json
{
  "PreCommit": [
    {"type": "command", "command": "black --check .", "blocking": true},
    {"type": "command", "command": "isort --check-only .", "blocking": true},
    {"type": "command", "command": "flake8 .", "blocking": true},
    {"type": "command", "command": "mypy . --strict", "blocking": false},
    {"type": "command", "command": "pytest tests/", "blocking": true}
  ]
}
```

### JavaScript/TypeScript Project
```json
{
  "PreCommit": [
    {"type": "command", "command": "npm run lint", "blocking": true},
    {"type": "command", "command": "npm run type-check", "blocking": true},
    {"type": "command", "command": "npm test -- --coverage", "blocking": true},
    {"type": "command", "command": "npm run build", "blocking": true}
  ]
}
```

### Go Project
```json
{
  "PreCommit": [
    {"type": "command", "command": "go fmt ./...", "blocking": true},
    {"type": "command", "command": "go vet ./...", "blocking": true},
    {"type": "command", "command": "golangci-lint run", "blocking": true},
    {"type": "command", "command": "go test ./... -cover", "blocking": true}
  ]
}
```

### Rust Project
```json
{
  "PreCommit": [
    {"type": "command", "command": "cargo fmt --check", "blocking": true},
    {"type": "command", "command": "cargo clippy -- -D warnings", "blocking": true},
    {"type": "command", "command": "cargo test", "blocking": true},
    {"type": "command", "command": "cargo build --release", "blocking": false}
  ]
}
```

## Save Locations

### Global Hooks (All Projects)
```bash
~/.claude/hooks/[hook-name].json
```

### Project-Specific Hooks
```bash
.claude/hooks/[hook-name].json
```

### Settings Integration
Add to `.claude/settings.json`:
```json
{
  "hooks": {
    "enabled": true,
    "configurations": [
      "hooks/quality-gates.json",
      "hooks/security-gates.json"
    ]
  }
}
```

## Supporting Scripts

For complex validation, create Python scripts:

```python
#!/usr/bin/env python3
# hooks/custom_validator.py

import sys
import subprocess

def validate(file_path):
    """Custom validation logic."""
    # Perform checks
    if not validation_passes:
        print(f"❌ Validation failed: {reason}")
        return False
    print(f"✅ Validation passed: {file_path}")
    return True

if __name__ == "__main__":
    file_path = sys.argv[1]
    success = validate(file_path)
    sys.exit(0 if success else 1)
```

Reference in hook:
```json
{
  "type": "command",
  "command": "python hooks/custom_validator.py ${file_path}",
  "blocking": true,
  "description": "Run custom validation"
}
```

## Quality Checks

Before saving, verify:
- [ ] Hook name is descriptive and kebab-case
- [ ] Hook type is valid (PreCommit, PreDeploy, PreToolUse, PostToolUse)
- [ ] All commands are executable
- [ ] Blocking behavior is appropriate
- [ ] Descriptions explain what each check does
- [ ] JSON syntax is valid
- [ ] Variable substitutions use correct syntax (${variable})
- [ ] Agent names match existing agents

## Performance Considerations

### Hook Execution Time
- Keep PreCommit hooks under 30 seconds
- PreDeploy can be longer (2-3 minutes)
- Use non-blocking for slow checks

### Optimization Strategies
```json
{
  "type": "command",
  "command": "pytest tests/unit/ --quiet",
  "blocking": true,
  "description": "Run fast unit tests only (defer integration tests)"
}
```

### Parallel Execution
```json
{
  "parallel": true,
  "hooks": [
    {"type": "command", "command": "npm run lint"},
    {"type": "command", "command": "npm test"}
  ]
}
```

## Post-Generation Steps

After generating hook:
1. Show complete JSON configuration
2. Explain installation: Copy to `~/.claude/hooks/` or `.claude/hooks/`
3. Show settings.json integration
4. Test hook with: `claude --test-hooks`
5. Provide example trigger scenario
6. Document any required dependencies (linters, etc.)

## Troubleshooting Guide

Include troubleshooting section:
```markdown
## Common Issues

1. **Hook not triggering**
   - Verify hook is in settings.json
   - Check JSON syntax with `jq . hooks/[name].json`

2. **Command not found**
   - Ensure tool is installed: `which [tool]`
   - Add to PATH or use absolute path

3. **Always blocking**
   - Check "blocking": true/false setting
   - Verify exit codes (0 = success)
```

Start by asking user for missing arguments, then generate the complete hook configuration following all guidelines.
