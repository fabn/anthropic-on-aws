---
name: generate:command
description: Generate a production-ready slash command for the current project
argument-hint: "[command-name] [description] [--agents:agent1,agent2]"
---

# Command Generator

Generate a new Claude Code slash command that follows production-ready best practices for workflow orchestration.

## Arguments

$ARGUMENTS

**Format**: `/generate:command "[command-name]" "[description]" [--agents:agent1,agent2]`

If no arguments provided or arguments are incomplete, the command will interactively prompt for:
1. Command name (kebab-case)
2. Command description (what task it performs)
3. Agents to orchestrate (with discovery and smart suggestions)

## Examples

```bash
# With agents specified
/generate:command "explore-site" "Create a command to navigate and analyze a website structure"

# Minimal (will prompt for agent selection)
/generate:command "terraform-plan" "Execute terraform plan and analyze changes"

# Only name (will prompt for everything)
/generate:command "api-workflow"
```

## Interactive Processing Logic

### Step 1: Parse Arguments

Parse provided arguments:
- Extract command name (kebab-case, convert if needed)
- Extract command description/task
- Extract optional --agents flag

### Step 2: Validate & Prompt for Missing Information

**If command name is missing:**
```
Please provide a command name (kebab-case, e.g., 'deploy-api', 'test-workflow'):
```

**If description is missing:**
```
Please describe what this command should do (be specific about the workflow and outcomes):
```

**If --agents flag is missing:**
Prompt with interactive agent selection (see Agent Discovery section below)

## Agent Discovery & Selection

### Scan Available Agents

Automatically discover agents from:
1. **Local project agents**: `.claude/agents/*.md`
2. **Global agents**: `~/.claude/agents/*.md`

Parse agent frontmatter to extract:
- Agent name
- Description
- Model (sonnet/opus/haiku)
- Tools available
- Domain/purpose

### Present Agent Catalog

Display discovered agents categorized by domain:

```
Available Agents:

🔴 Security & Quality:
☐ security-reviewer (opus) - Security vulnerability detection
☐ qa-engineer (sonnet) - Quality assurance and testing
☐ test-generator (sonnet) - TDD test suite generation

🔵 Architecture & Design:
☐ architect (opus) - System architecture design
☐ system-designer (sonnet) - Component architecture
☐ code-archaeologist (sonnet) - Legacy code analysis

🟢 Testing & Validation:
☐ test-generator (sonnet) - Generate test suites
☐ qa-engineer (sonnet) - Quality validation
☐ performance-profiler (sonnet) - Performance analysis

🟡 Documentation:
☐ documentation-agent (sonnet) - Technical documentation
☐ docs-tutorial-agent (sonnet) - Tutorial creation
☐ docs-howto-agent (sonnet) - How-to guides

🟣 Deployment & Automation:
☐ deployment-agent (sonnet) - Deployment orchestration
☐ optimization-engineer (sonnet) - Performance optimization

🔧 Code Operations:
☐ code-reviewer (sonnet) - Code review analysis
☐ ux-optimizer (sonnet) - UX improvements

Which agents should this command use? (multiple selection)
```

### Smart Agent Suggestions

Based on command description keywords, pre-select relevant agents:

**Keywords → Suggested Agents:**
- "terraform", "infrastructure", "aws" → terraform-related agents (if available)
- "security", "vulnerability", "audit" → security-reviewer
- "test", "testing", "coverage" → test-generator, qa-engineer
- "deploy", "deployment", "release" → deployment-agent
- "document", "docs", "readme" → documentation-agent
- "review", "code review" → code-reviewer, security-reviewer
- "architecture", "design" → architect, system-designer
- "performance", "optimize" → performance-profiler, optimization-engineer
- "api", "endpoint" → architect, test-generator, security-reviewer

### Agent Selection Guidelines

```
💡 Agent Selection Best Practices:

Parallel Execution (Recommended):
- Multiple independent agents can work simultaneously
- Faster overall execution
- Each agent provides specialized perspective

Example: @security-reviewer @test-generator @qa-engineer

Sequential Execution (When Needed):
- One agent's output feeds into next agent
- Use when there are dependencies

Example:
1. @code-archaeologist (analyze)
2. @architect (design)
3. @test-generator (create tests)

How many agents? 2-4 is optimal for most workflows.
```

### Agent Orchestration Patterns

**Pattern 1: Cross-Functional Review**
```markdown
Deploy multiple specialist agents in parallel:
@security-reviewer @qa-engineer @performance-profiler @code-reviewer

Each provides independent analysis from their domain expertise.
```

**Pattern 2: Sequential Pipeline**
```markdown
Execute agents in order with dependencies:
1. @code-archaeologist - Analyze existing code
2. @architect - Design improvements
3. @test-generator - Create test coverage
4. @deployment-agent - Deploy changes
```

**Pattern 3: Single Specialist**
```markdown
Use one focused agent for specific task:
@terraform-helper

For highly specialized workflows.
```

## Command Structure Template

Generate command with this structure:

```markdown
---
name: {command-name}
description: {Brief one-line description}
argument-hint: "[optional-arg] [--optional-flag]"
---

# {Command Title}

{Detailed explanation of what this command does and when to use it}

## Arguments

$ARGUMENTS

**Expected format**: `/{command-name} [arguments]`

If no arguments provided:
```
{Prompt user for required information}
```

## Agent Orchestration

{If multiple agents - describe parallel execution}
Deploy the following agents to accomplish this task:

{For each selected agent:}
### @{agent-name}
**Purpose**: {What this agent contributes}
**Responsibilities**: {Specific tasks}
**Output**: {What it produces}

{If agents work in parallel:}
All agents execute concurrently for maximum efficiency.

{If agents are sequential:}
## Workflow

1. **Phase 1**: @{agent-1}
   - {What it does}
   - {Output produced}

2. **Phase 2**: @{agent-2}
   - {Uses output from Phase 1}
   - {Additional processing}

3. **Phase 3**: @{agent-3}
   - {Final steps}
   - {Final output}

## Expected Output

{Describe what the command produces:}
- Files created/modified
- Reports generated
- Actions performed
- Results displayed

## Quality Checks

Before completing, verify:
- [ ] {Check 1 based on command purpose}
- [ ] {Check 2}
- [ ] {Check 3}
- [ ] All agents completed successfully
- [ ] Output matches expected format

## Usage Examples

```bash
# Example 1: {Common use case}
/{command-name} {example-args}

# Example 2: {Another use case}
/{command-name} {example-args} --{flag}

# Example 3: {Advanced use case}
/{command-name} {complex-example}
```

## Error Handling

**If {common error condition}:**
```
{Error message}
{Suggested fix}
```

**If agents conflict or fail:**
- Show which agent failed
- Display error details
- Suggest remediation steps

## Related Commands

- `/{related-command-1}` - {What it does}
- `/{related-command-2}` - {What it does}
```

## Save Location

**Default: Local Project**
Save to: `.claude/commands/{command-name}.md`

This makes the command available only in the current project, ideal for project-specific workflows.

**Optional: Global Installation**
If user explicitly requests global availability, also copy to:
`~/.claude/commands/{command-name}.md`

## Post-Generation

After generating command, display:

```
✅ Command created: .claude/commands/{command-name}.md

📋 Command Summary:
   Name: {command-name}
   Agents: {agent-count} agents
   Type: {parallel/sequential}
   Size: {line-count} lines

🚀 How to use:
   /{command-name} [arguments]

🤖 Agents orchestrated:
   - @{agent-1} ({model})
   - @{agent-2} ({model})
   - @{agent-3} ({model})

💡 Example usage:
   /{command-name} {example-args}

🔧 Next steps:
   - Test the command: /{command-name}
   - Add to your workflow
   - Share with team (if useful globally)
```

## Quality Validation

Before saving, automatically verify:
- [ ] Command name is kebab-case and descriptive
- [ ] Description clearly states purpose
- [ ] $ARGUMENTS placeholder used correctly
- [ ] Agent invocations use @agent-name syntax
- [ ] Workflow steps are clear and logical
- [ ] Examples are concrete and runnable
- [ ] Error handling is included
- [ ] Frontmatter is valid YAML

**If validation fails:**
Show warnings and offer to fix:
```
⚠️  Quality Issues Detected:
- Missing $ARGUMENTS placeholder
- No usage examples provided
- Workflow steps unclear

Fix these issues? [Y/n]:
```

## Command Design Principles

When generating command content:

1. **Single Purpose**
   - One clear workflow or task
   - Don't combine unrelated operations

2. **Clear Workflow**
   - Explicit steps from start to finish
   - User understands what will happen

3. **Agent Coordination**
   - Choose parallel vs sequential intentionally
   - Explain why agents are needed

4. **Practical Examples**
   - Show real-world usage
   - Cover common scenarios

5. **Error Recovery**
   - Handle failures gracefully
   - Provide actionable error messages

6. **Composable**
   - Can be combined with other commands
   - Doesn't create side effects unexpectedly

## Parallel vs Sequential Decision Guide

**Use Parallel When:**
- Agents analyze same input independently
- No dependencies between agents
- Want faster execution
- Need multiple perspectives

Example: Security review + code quality + performance analysis

**Use Sequential When:**
- One agent's output feeds next agent
- Clear pipeline of transformations
- Steps must happen in order
- Each step builds on previous

Example: Analyze → Design → Implement → Test → Deploy

**Ask user if unclear:**
```
Should these agents run in parallel or sequence?

Parallel (recommended):
  - Faster execution
  - Independent analysis
  - All agents see same input

Sequential:
  - One step at a time
  - Each agent uses previous output
  - Pipeline workflow

Choice [parallel]:
```

## Error Handling

**If command name conflicts with existing:**
```
⚠️  Command '.claude/commands/{name}.md' already exists.

Options:
1. Overwrite existing command
2. Create with different name: {name}-v2
3. View existing command
4. Cancel

Choice [3]:
```

**If no agents selected:**
```
⚠️  No agents selected for this command.

Options:
1. Create command without agents (manual workflow)
2. Go back to agent selection
3. Cancel

Most commands benefit from agent automation.

Choice [2]:
```

**If agent not found:**
```
⚠️  Agent '@{agent-name}' not found in:
- .claude/agents/
- ~/.claude/agents/

Options:
1. Remove this agent from command
2. Generate this agent first: /generate:agent "{agent-name}"
3. Continue anyway (will fail at runtime)

Choice [2]:
```

**If description is too vague:**
```
⚠️  Command description seems too brief.

A good description includes:
- What workflow or task it performs
- What problem it solves
- When to use it
- What it produces

Please provide more detail:
```

Start by analyzing provided arguments, then interactively collect any missing information with smart agent suggestions and clear workflow guidance. Generate a practical, production-ready command following all structural and quality guidelines.
