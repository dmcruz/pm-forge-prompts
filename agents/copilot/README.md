# GitHub Copilot Agents

AI agent configurations specifically designed for GitHub Copilot integration.

---

## 🎯 Available Agents

### [PM Assistant Agent](pm-assistant.agent.md)
**Difficulty**: Beginner | **File**: `pm-assistant.agent.md`

A general-purpose PM assistant that helps with:
- Status reporting and updates
- Meeting facilitation and notes
- Risk identification and tracking
- Action item management
- Sprint planning support

**Best for**: Daily PM workflows in GitHub/VS Code environment

---

### [Risk Tracker Agent](risk-tracker.agent.md)
**Difficulty**: Beginner | **File**: `risk-tracker.agent.md`

A dedicated risk management agent focused on:
- Identifying and scoring risks (likelihood × impact matrix)
- Creating and maintaining risk registers
- Planning mitigation, prevention, and contingency strategies
- Structuring blocker escalation messages
- Running sprint risk reviews

**Best for**: Sprint-level and project-level risk tracking, escalating blockers to leadership

---

### [Stakeholder Comms Agent](stakeholder-comms.agent.md)
**Difficulty**: Beginner | **File**: `stakeholder-comms.agent.md`

A dedicated communication agent focused on:
- Drafting tailored updates for executives, technical teams, business partners, and customers
- Preparing meeting agendas, briefings, talking points, and decision frameworks
- Communicating scope changes, delays, and pivots professionally
- Writing post-meeting follow-ups with decisions and action items
- Framing sensitive messages (delays, budget overruns) with the right tone

**Best for**: Any communication involving stakeholders — routine updates, meeting prep, change announcements, and difficult conversations

---

### [Sprint Planner Agent](sprint-planner.agent.md)
**Difficulty**: Beginner | **File**: `sprint-planner.agent.md`

A dedicated sprint planning agent focused on:
- Planning sprint backlogs against team capacity and sprint goals
- Breaking down epics and large features into sprint-ready user stories
- Estimating story points using the Fibonacci scale with rationale
- Calculating team capacity factoring in absences and ceremonies
- Identifying dependencies, sequencing, and sprint risks
- Reviewing backlog health (missing criteria, oversized stories)

**Best for**: Sprint planning ceremonies, backlog refinement, capacity planning, and story estimation

---

## 🚀 How to Use GitHub Copilot Agents

### Installation

1. **Download the agent file** (`.agent.md`)
2. **Place in your workspace** at one of these locations:
   - `.github/agents/` (recommended for team sharing)
   - Project root directory
   - `.github/copilot/agents/`

3. **Invoke in VS Code**:
   - Open GitHub Copilot Chat
   - Type `@agent-name` (e.g., `@pm-assistant`)
   - Ask your question or give a command

### Example Usage

```
@pm-assistant Generate a daily standup summary from our #standup Slack channel

@pm-assistant Review these user stories and suggest sprint planning estimates

@pm-assistant Extract action items from this meeting transcript
```

---

## ⚙️ Customizing Copilot Agents

Each agent file has a **Customization** section. Edit these variables:

### Project Context
```yaml
project_name: "Your Project Name"
team_size: 8
methodology: "Scrum" # or Kanban, Hybrid, etc.
sprint_length: "2 weeks"
```

### Tool Integrations
```yaml
tools:
  - issue_tracker: "Jira"
  - repository: "GitHub"
  - communication: "Slack"
  - documentation: "Confluence"
```

### Communication Preferences
```yaml
preferences:
  update_frequency: "daily" # daily, weekly, on-demand
  detail_level: "executive" # technical, executive, balanced
  format: "markdown" # markdown, email, slack
```

---

## 💡 Tips for Effective Agent Use

1. **Be Specific**: "Generate standup summary from notes in input.txt"
2. **Provide Context**: Reference specific files or conversations
3. **Iterate**: Start broad, then ask follow-up questions
4. **Combine with Files**: Agents can read workspace files for context
5. **Chain Requests**: Use agent output as input to next prompt

---

## 🔧 Agent Maintenance

### When to Update Your Agent

- ✅ Project methodology changes
- ✅ Team size or structure changes
- ✅ New tools or integrations adopted
- ✅ Communication preferences evolve
- ✅ Regularly (quarterly review recommended)

### Version Control

Keep agent files in your repository:
```bash
git add .github/agents/pm-assistant.agent.md
git commit -m "Update PM assistant with new sprint format"
```

---

## 📋 Agent Capabilities Matrix

| Capability | PM Assistant | Risk Tracker | Stakeholder Comms | Sprint Planner | Future Agents |
|------------|--------------|--------------|-------------------|---------------|---------------|
| Status Reporting | ✅ | | ✅ | | |
| Risk Analysis | ✅ | ✅ | | | |
| Risk Register | | ✅ | | | |
| Blocker Escalation | ✅ | ✅ | ✅ | | |
| Sprint Risk Review | | ✅ | | ✅ | |
| Meeting Facilitation | ✅ | | ✅ | | |
| Meeting Prep & Briefings | | | ✅ | | |
| Stakeholder Updates | ✅ | | ✅ | | |
| Change Communications | | | ✅ | | |
| Post-Meeting Follow-ups | | | ✅ | | |
| Action Tracking | ✅ | | ✅ | | |
| Sprint Planning | ✅ | | | ✅ | |
| Story Breakdown | | | | ✅ | |
| Capacity Planning | | | | ✅ | |
| Backlog Refinement | | | | ✅ | |
| Story Estimation | | | | ✅ | |
| Roadmap Planning | ⏳ Planned | | | | |
| Retrospective Facilitation | ⏳ Planned | | | | |

---

## 🎨 Advanced: Multi-Agent Workflows

For complex projects, use specialized agents:

```
# Different agents for different domains
@pm-assistant      # General PM tasks
@sprint-planner    # Sprint planning
@risk-tracker      # Risk management
@stakeholder-comms # Communication
```

Switch agents based on the task domain for more focused assistance.

---

## 🔗 Related Resources

- [GitHub Copilot Documentation](https://docs.github.com/en/copilot)
- [Custom Agent Instructions](../custom/) - Platform-agnostic alternatives
- [Prompt Templates](../../templates/) - One-shot prompts
- [Contributing Guide](../../CONTRIBUTING.md) - Submit new agents

---

**Get Started**: Download [PM Assistant Agent](pm-assistant.agent.md) and place it in your workspace!
