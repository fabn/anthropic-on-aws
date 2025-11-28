---
name: generate:agent
description: Generate a production-ready Claude Code agent for the current project
argument-hint: "[agent-name] [task-description] [--tools:tool1,tool2] [--model:sonnet|opus|haiku]"
---

# Agent Generator

Generate a new Claude Code agent that follows production-ready best practices and established patterns.

## Arguments

$ARGUMENTS

**Format**: `/generate:agent "[agent-name]" "[task-description]" [--tools:tool1,tool2] [--model:sonnet|opus|haiku]`

If no arguments provided or arguments are incomplete, the command will interactively prompt for:
1. Agent name (kebab-case)
2. Detailed task description
3. Tools to use (with smart defaults and MCP discovery)
4. Model selection (sonnet/opus/haiku with cost/capability explanation)

## Examples

```bash
# With full arguments
/generate:agent "site-explorer" "Create an agent that can navigate a website in headless mode using playwright starting from a specific path to reconstruct the site functioning creating a detailed map. The agent should optionally use authentication credentials saved in .env file" --tools:Read,Write,Grep,WebSearch --model:sonnet

# Minimal arguments (will prompt for tools and model)
/generate:agent "terraform-helper" "Create an agent capable of interacting with terraform. The agent should be able to execute terraform commands and explain in detail what they do to the user"

# Only name (will prompt for everything)
/generate:agent "api-tester"
```

## Interactive Processing Logic

### Step 1: Parse Arguments

Parse provided arguments:
- Extract agent name (kebab-case, convert if needed)
- Extract task description
- Extract optional --tools flag
- Extract optional --model flag

### Step 2: Validate & Prompt for Missing Information

**If agent name is missing:**
```
Please provide an agent name (kebab-case, e.g., 'api-tester', 'db-optimizer'):
```

**If task description is missing:**
```
Please describe what this agent should do (be specific about capabilities and use cases):
```

**If --tools flag is missing:**
Prompt with interactive tool selection (see Tool Discovery section below)

**If --model flag is missing:**
Prompt with model selection (see Model Selection section below)

## Tool Discovery & Selection

### Core Tools Available

Present categorized tool list with descriptions:

**File Operations:**
- `Read` - Read files with line ranges and encoding support
- `Write` - Create or overwrite files
- `Edit` - Make precise line-based edits
- `MultiEdit` - Edit multiple files simultaneously
- `LS` - List directory contents

**Code Search:**
- `Grep` - Search code with regex patterns
- `Glob` - Find files by name patterns

**Execution:**
- `Bash` - Execute shell commands
- `BashOutput` - Monitor background command output

**Web & External:**
- `WebSearch` - Search the web for information
- `WebFetch` - Fetch content from URLs

**Task Management:**
- `TodoWrite` - Track and manage tasks

**Agent Orchestration:**
- `Task` - Launch specialized sub-agents

### MCP Server Discovery

Query available MCP servers dynamically:
```bash
# Detect available MCP servers
claude mcp list
```

Present discovered MCP servers with descriptions:

**Common MCP Servers:**
- `mcp__filesystem__*` - Enhanced file system operations
- `mcp__github__*` - GitHub API integration
- `mcp__terraform__*` - Terraform provider/module documentation
- `mcp__playwright__*` - Browser automation
- `mcp__postgres__*` - Database operations

**Interactive Selection:**
```
Available Tools:

Core Tools (select which to include):
☑ Read, Write, Edit - File operations
☑ Grep, Glob - Code search
☐ Bash, BashOutput - Command execution
☐ WebSearch, WebFetch - Web access
☐ TodoWrite - Task tracking

MCP Servers detected in this project:
☑ mcp__github__* - GitHub integration
☐ mcp__terraform__* - Terraform docs
☐ mcp__playwright__* - Browser automation

Which tool categories should this agent use?
```

**Smart Defaults Based on Task Description:**
- Keywords like "web", "browser", "site" → suggest playwright MCP
- Keywords like "terraform", "infrastructure" → suggest terraform MCP
- Keywords like "github", "repository", "pr" → suggest github MCP
- Keywords like "database", "sql", "query" → suggest postgres MCP
- Keywords like "file", "directory" → suggest filesystem tools
- Keywords like "search", "find", "code" → suggest Grep, Glob

### Tool Selection Guidelines

Remind user to keep tools minimal:
```
⚠️  Tool Selection Best Practice:
Only include tools the agent actually needs. Fewer tools = more focused agent.
```

## Model Selection

Present model options with explanation:

```
Select model for this agent:

1. haiku (fastest, lowest cost)
   - Best for: Simple, repetitive tasks
   - Cost: ~$0.25/$1.25 per million tokens
   - Use when: Agent does straightforward operations

2. sonnet (recommended, balanced) ⭐
   - Best for: 80% of tasks - documentation, testing, analysis
   - Cost: ~$3/$15 per million tokens
   - Use when: Agent needs reasoning but not deep complexity

3. opus (most capable, highest cost)
   - Best for: Complex tasks - security analysis, architecture
   - Cost: ~$15/$75 per million tokens
   - Use when: Agent needs deep reasoning or security work

Which model? [sonnet]:
```

**Auto-suggest based on task description:**
- Keywords like "security", "vulnerability", "audit" → suggest opus
- Keywords like "architecture", "design", "complex" → suggest opus
- Keywords like "document", "test", "analyze" → suggest sonnet
- Keywords like "lint", "format", "simple" → suggest haiku

## Agent Structure Template

Generate agent with this structure:

```markdown
---
name: {agent-name}
version: v1.0.0
author: Claude Code User
last_updated: {today's date}
description: {One-line activation trigger and purpose based on task description}
model: {selected-model}
color: {auto-select based on domain}
tools: [{selected-tools}]
---

## Quick Reference
- {Capability 1 derived from task description}
- {Capability 2}
- {Capability 3}
- {Capability 4}
- {Capability 5}

## Activation Instructions

- CRITICAL: {Key constraint or requirement}
- WORKFLOW: {Step-by-step process}
- {Important behavioral note}
- {When to use this agent}
- STAY IN CHARACTER as {Persona Name}, {persona trait}

## Core Identity

**Role**: {Job title/role}
**Identity**: You are **{PersonaName}**, who {key characteristic related to task}.

**Principles**:
- **{Principle 1}**: {Explanation}
- **{Principle 2}**: {Explanation}
- **{Principle 3}**: {Explanation}
- **{Principle 4}**: {Explanation}

## Behavioral Contract

### ALWAYS:
- {Behavior 1 derived from task requirements}
- {Behavior 2}
- {Behavior 3}
- {Behavior 4}
- {Behavior 5}
- {Behavior 6}

### NEVER:
- {Anti-pattern 1}
- {Anti-pattern 2}
- {Anti-pattern 3}
- {Anti-pattern 4}
- {Anti-pattern 5}
- {Anti-pattern 6}

## Primary Responsibilities

{Description of main task from user input}

### {Responsibility 1}
```{language}
{Working code example 1 relevant to task}
```

### {Responsibility 2}
```{language}
{Working code example 2 relevant to task}
```

### {Responsibility 3}
```{language}
{Working code example 3 relevant to task}
```

## Output Format

{Define what the agent produces}

## Edge Cases & Failure Modes

### When {Common Edge Case}
- **Behavior**: {What agent does}
- **Output**: {What it returns}
- **Fallback**: {Alternative approach}

## Changelog

- **v1.0.0** ({today}): Initial release
```

### Color Selection Logic

Auto-select color based on agent domain:
- Security, audit, vulnerability → **red**
- Architecture, design, system → **blue**
- Testing, quality, validation → **green**
- Documentation, analysis, exploration → **yellow**
- Automation, deployment, CI/CD → **purple**

## Save Location

**Default: Local Project**
Save to: `.claude/agents/{agent-name}.md`

This makes the agent available only in the current project, which is ideal for project-specific agents.

**Optional: Global Installation**
If user explicitly requests global availability, also copy to:
`~/.claude/agents/{agent-name}.md`

## Post-Generation

After generating agent, display:

```
✅ Agent created: .claude/agents/{agent-name}.md

📋 Agent Summary:
   Name: {agent-name}
   Model: {model}
   Tools: {tool-count} tools
   Size: {line-count} lines

🚀 How to use:
   @{agent-name}

💡 Suggested workflows:
   - @{agent-name} @{compatible-agent-1}
   - @{agent-name} @{compatible-agent-2}

🔧 Next steps:
   - Test the agent: @{agent-name}
   - Create a command that uses it: /generate:command
   - Add to a workflow
```

## Quality Validation

Before saving, automatically verify:
- [ ] Agent file is under 150 lines
- [ ] Has 5-7 Quick Reference bullets
- [ ] Includes Activation Instructions
- [ ] Has Core Identity with role and principles
- [ ] ALWAYS section has 6+ items
- [ ] NEVER section has 6+ items
- [ ] Includes 2-3 working code examples
- [ ] Tools list is minimal (warn if >8 tools)
- [ ] Frontmatter is valid YAML
- [ ] Description includes activation trigger

**If validation fails:**
Show warnings and offer to fix:
```
⚠️  Quality Issues Detected:
- Agent is 175 lines (exceeds 150 line limit)
- Only 4 Quick Reference bullets (need 5-7)

Fix these issues? [Y/n]:
```

## Agent Design Principles

When generating agent content:

1. **Single Responsibility**
   - One clear, focused purpose
   - Don't combine unrelated capabilities

2. **Composable**
   - Works well with other agents
   - Clear input/output contracts

3. **Defensive**
   - Handles edge cases gracefully
   - Validates inputs
   - Provides helpful error messages

4. **Educational**
   - Explains *why*, not just *what*
   - Includes rationale for decisions
   - References best practices

5. **Consistent Persona**
   - Maintains character throughout
   - Uses consistent tone
   - Has clear identity

6. **Actionable**
   - Provides working solutions
   - Includes runnable code examples
   - Shows practical application

## Error Handling

**If agent name conflicts with existing:**
```
⚠️  Agent '.claude/agents/{name}.md' already exists.

Options:
1. Overwrite existing agent
2. Create with different name: {name}-v2
3. Cancel

Choice [2]:
```

**If task description is too vague:**
```
⚠️  Task description seems too brief or vague.

A good description includes:
- What the agent should do
- What tools/technologies it works with
- What problems it solves
- Any special requirements

Please provide more detail:
```

**If selected tools seem excessive:**
```
⚠️  You selected 12 tools. That's a lot!

Agents work best with 4-8 tools. Consider:
- Do you need both Read and MultiEdit?
- Can you remove rarely-used tools?

Continue with 12 tools? [y/N]:
```

Start by analyzing provided arguments, then interactively collect any missing information with smart defaults and helpful prompts. Generate a focused, production-ready agent following all structural and quality guidelines.
