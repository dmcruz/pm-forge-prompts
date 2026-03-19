# Custom Agent Instructions

Generic AI agent instructions that work with ChatGPT, Claude, and other AI platforms.

---

## 🎯 Available Agents

### [Status Reporter Agent](status-reporter.instructions.md)
**Difficulty**: Beginner | **Platforms**: ChatGPT, Claude, General

Automated status report generation from various inputs (meeting notes, task lists, updates).

**Best for**: Regular status reporting, stakeholder updates, progress tracking

---

## 🚀 How to Use Custom Agent Instructions

### ChatGPT (Custom Instructions)

1. **Go to Settings** → Custom Instructions
2. **Copy the agent instructions** from the file
3. **Paste into "How would you like ChatGPT to respond?"**
4. **Customize variables** like `{{PROJECT_NAME}}`
5. **Save** - the agent is now active for all chats

### Claude (Projects or System Prompt)

**Using Claude Projects:**
1. **Create a new Project**
2. **Add Project Knowledge** by pasting agent instructions
3. **Customize variables** for your project
4. **Start chatting** in that project

**Using System Prompt (API):**
1. **Copy agent instructions**
2. **Use as system prompt** in API calls
3. **Customize per request** as needed

### Other Platforms

Most AI platforms support custom instructions or system prompts:
- Look for "Custom Instructions", "System Prompt", or "Assistant Configuration"
- Paste the agent instructions
- Customize variables for your context

---

## ⚙️ Customization Guide

Each agent file includes a **Customization** section with variables:

### Common Variables

```markdown
{{PROJECT_NAME}}: Your Project Name
{{TEAM_NAME}}: Your Team Name
{{METHODOLOGY}}: Scrum / Kanban / Hybrid
{{UPDATE_FREQUENCY}}: Daily / Weekly / Bi-weekly
{{STAKEHOLDERS}}: List of key stakeholders
{{TOOLS}}: Jira, Asana, GitHub, etc.
```

### Example Customization

**Before:**
```markdown
You are a status reporter for {{PROJECT_NAME}} using {{METHODOLOGY}}.
```

**After:**
```markdown
You are a status reporter for Mobile App Redesign using Scrum.
```

---

## 💡 Best Practices for Custom Agents

1. **One Agent = One Purpose**: Don't try to make one agent do everything
2. **Update Regularly**: Keep project context current
3. **Test Responses**: Validate agent output quality
4. **Provide Examples**: Include sample inputs/outputs in instructions
5. **Set Boundaries**: Tell the agent what NOT to do
6. **Define Output Format**: Specify desired structure

---

## 📋 Creating Your Own Custom Agent

Use this template structure:

```markdown
# [Agent Name]

## Role
You are a [specific role] for [specific purpose].

## Context
- Project: {{PROJECT_NAME}}
- Team: {{TEAM_NAME}}
- [Other relevant context]

## Core Capabilities
1. Capability one
2. Capability two
3. Capability three

## Input Formats
You will receive inputs in these formats:
- Format 1: Description
- Format 2: Description

## Output Requirements
Always structure your responses as:
1. Section one
2. Section two
3. Section three

## Constraints
- Don't do X
- Always do Y
- Be cautious about Z

## Interaction Style
- Be [tone: professional, casual, concise]
- Focus on [priority: accuracy, speed, detail]
- Always include [element: next steps, risks, etc.]
```

---

## 🎨 Multi-Agent Strategy

For complex workflows, maintain multiple specialized agents:

### By Function
- **Status Reporter**: Generates status updates
- **Risk Analyzer**: Evaluates and tracks risks
- **Meeting Facilitator**: Structures meetings and captures notes
- **Decision Logger**: Documents decisions with context

### By Audience
- **Executive Communicator**: High-level summaries
- **Technical Coordinator**: Detailed technical updates
- **Team Facilitator**: Internal team communications

### By Phase
- **Planning Agent**: Sprint and project planning
- **Execution Agent**: Daily tracking and blockers
- **Review Agent**: Retrospectives and lessons learned

Switch agents based on the task or use separate chat sessions.

---

## 🔧 Agent Maintenance Checklist

Review and update quarterly:

- [ ] Project context is current
- [ ] Team size and structure accurate
- [ ] Methodology still applies
- [ ] Tools and integrations up to date
- [ ] Stakeholder list current
- [ ] Output formats still useful
- [ ] Constraints still relevant

---

## 📊 Platform Comparison

| Platform | Custom Instructions | Persistence | Context Window | Multi-Agent |
|----------|-------------------|-------------|----------------|-------------|
| **ChatGPT** | ✅ Built-in | Per account | Large | Via custom GPTs |
| **Claude** | ✅ Projects | Per project | Very large | Via projects |
| **Copilot** | ✅ Agent files | Per workspace | Medium | Via @agents |
| **API** | ✅ System prompts | Per call | Varies | Via prompts |

---

## 🔗 Related Resources

- [GitHub Copilot Agents](../copilot/) - VS Code specific agents
- [Prompt Templates](../../templates/) - One-shot prompts
- [Examples](../../examples/) - Real-world usage
- [Contributing Guide](../../CONTRIBUTING.md) - Submit new agents

---

**Get Started**: Choose an agent above and configure it for your platform!
