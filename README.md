# PM Forge Prompts

**A curated library of AI prompts and agents for Product, Project, and Program Managers**

Version 0.1.0 | Last Updated: March 17, 2026

---

## 🎯 Overview

PM Forge Prompts is an open-source collection of battle-tested AI prompts designed to supercharge project management workflows. Whether you're tracking sprints, managing risks, communicating with stakeholders, or planning roadmaps, this library provides ready-to-use prompts that work with ChatGPT, Claude, GitHub Copilot, and other AI assistants.

### Why PM Forge Prompts?

- **🚀 Ready to Use**: Copy-paste prompts that work immediately
- **🔧 Customizable**: Clear variable placeholders for your specific context
- **📊 Comprehensive**: Covers all major PM activities from standups to retrospectives
- **🤝 Methodology-Agnostic**: Works with Agile, Waterfall, Kanban, or hybrid approaches
- **🌐 Platform-Flexible**: Compatible with multiple AI platforms
- **📚 Well-Documented**: Examples and guidance for every prompt

---

## 📋 Quick Start

1. **Browse the library** by PM activity area:
   - [Status & Reporting](templates/status-reporting/) - Daily standups, weekly updates, executive summaries
   - [Risk Management](templates/risk-management/) - Risk assessment, issue tracking, mitigation planning
   - [Stakeholder Communication](templates/stakeholder-comms/) - Update emails, meeting prep, alignment
   - [Planning & Estimation](templates/planning/) - Sprint planning, estimation, capacity planning
   - [Retrospectives](templates/retrospectives/) - Team retros, lessons learned, continuous improvement
   - [Roadmap & Strategy](templates/roadmap/) - Milestone tracking, strategic planning
   - [Team Collaboration](templates/team-collab/) - Meeting facilitation, decision-making, action tracking
   - [Documentation](templates/documentation/) - Knowledge management, documentation generation

2. **Choose a prompt** that fits your need

3. **Copy the template** and replace variables like `{{PROJECT_NAME}}` with your details

4. **Paste into your AI assistant** (ChatGPT, Claude, etc.)

5. **Refine the output** as needed

### Example: Daily Standup Summary

```markdown
See: templates/status-reporting/daily-standup.md

Variables to replace:
- {{TEAM_NAME}}: Your team name
- {{DATE}}: Today's date
- {{RAW_UPDATES}}: Paste team member updates
```

---

## 📂 Library Structure

```
pm-forge-prompts/
├── templates/          # Copy-paste prompt templates
│   ├── status-reporting/
│   ├── risk-management/
│   ├── stakeholder-comms/
│   ├── planning/
│   ├── retrospectives/
│   ├── roadmap/
│   ├── team-collab/
│   └── documentation/
├── agents/             # AI agent configuration files
│   ├── copilot/       # GitHub Copilot agents
│   └── custom/        # Generic agent instructions
├── examples/           # Real-world usage examples
└── integrations/       # Tool-specific integration examples
```

---

## 🎨 Prompt Categories

### Status & Reporting
Generate status updates, standup summaries, and executive reports with consistent formatting and actionable insights.

### Risk Management  
Identify, assess, and track project risks and issues. Create mitigation plans and communicate risk status.

### Stakeholder Communication
Craft clear, context-appropriate messages for different stakeholder groups. Prepare for meetings and alignment sessions.

### Planning & Estimation
Facilitate sprint planning, estimate work effort, plan capacity, and break down complex work.

### Retrospectives
Run effective retrospectives, capture lessons learned, and drive continuous improvement.

### Roadmap & Strategy
Track milestones, plan releases, communicate strategic direction, and manage dependencies.

### Team Collaboration
Facilitate meetings, track decisions, manage action items, and resolve blockers.

### Documentation
Generate and maintain project documentation, knowledge bases, and process guides.

---

## 🤖 Using Agents

For deeper integration, use the AI agent configurations in the `/agents` folder:

- **GitHub Copilot Agents** ([agents/copilot/](agents/copilot/)): Drop `.agent.md` files into your workspace
- **Custom Agent Instructions** ([agents/custom/](agents/custom/)): Generic agent configurations for any platform

Agents provide persistent context and can be customized for your specific project needs.

---

## 🛠️ Recommended Setup for Your Project (GitHub Copilot)

### Project Folder Structure

```
your-project/
├── .github/
│   └── agents/
│       └── pm-assistant.agent.md    ← Copy from pm-forge-prompts
├── docs/
│   └── prompts/
│       └── my-standup.md            ← Optional: save customized prompts
└── ... (rest of your project)
```

### How-To: Get Started in 4 Steps

**Step 1 — Copy the agent file into your project**
```bash
mkdir -p your-project/.github/agents
cp pm-forge-prompts/agents/copilot/pm-assistant.agent.md your-project/.github/agents/
```

**Step 2 — Customize the agent for your project**

Open `.github/agents/pm-assistant.agent.md` and update the project variables:
```yaml
project_name: "Your Project Name"
team_size: 5
methodology: "Scrum"
sprint_length: "2 weeks"
```

**Step 3 — Open your project in VS Code and start Copilot Chat**

In the Copilot Chat panel, the agent is available automatically. Use it like this:
```
Generate a daily standup for Team A-Team, Sprint 3

Analyze risks for next sprint based on [describe context]

Help me plan Sprint 3 with these user stories: [paste stories]
```

**Step 4 — Use templates as needed**

When you need a specific prompt not covered by the agent, refer back to this library:

| Task | Template |
|------|---------|
| Daily standup | `templates/status-reporting/daily-standup.md` |
| Sprint planning | `templates/planning/sprint-planning.md` |
| Risk assessment | `templates/risk-management/risk-assessment.md` |
| Stakeholder update | `templates/stakeholder-comms/stakeholder-update.md` |
| Retrospective | `templates/retrospectives/sprint-retro.md` |

Copy the prompt text, replace the `{{VARIABLES}}`, and paste into Copilot Chat.

### What to Copy vs. What to Reference

| Item | Action | Why |
|------|--------|-----|
| `pm-assistant.agent.md` | ✅ Copy to your project | Needs to be in workspace for Copilot to use |
| Template prompt text | 📋 Copy when needed | Use on-demand, no need to keep in project |
| Full template files | ⬅️ Keep in this repo | Reference only, no need to duplicate |

---

## 🌟 Featured Prompts

| Prompt | Category | Use Case |
|--------|----------|----------|
| [Daily Standup Generator](templates/status-reporting/daily-standup.md) | Status Reporting | Synthesize team updates into actionable summary |
| [Risk Assessment Analyzer](templates/risk-management/risk-assessment.md) | Risk Management | Evaluate and prioritize project risks |
| [Sprint Retrospective Facilitator](templates/retrospectives/sprint-retro.md) | Retrospectives | Structure and guide team retrospectives |
| [Stakeholder Update Composer](templates/stakeholder-comms/stakeholder-update.md) | Communication | Create tailored updates for different audiences |
| [Action Item Tracker](templates/team-collab/action-tracker.md) | Team Collaboration | Extract and track action items from meetings |

---

## 💡 Best Practices

1. **Customize Variables**: Always replace placeholder variables with your specific context
2. **Iterate**: Start with the prompt as-is, then refine based on output quality
3. **Context Matters**: Provide relevant background information for better results
4. **Chain Prompts**: Combine multiple prompts for complex workflows
5. **Save Variations**: Keep versions of customized prompts for recurring tasks
6. **Share Feedback**: Contribute improvements back to the library

---

## 🤝 Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on:

- Submitting new prompts
- Improving existing prompts
- Reporting issues
- Suggesting new categories

---

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🔗 Resources

- **Issues & Feedback**: [GitHub Issues](https://github.com/dmcruz/pm-forge-prompts/issues)
- **Discussions**: [GitHub Discussions](https://github.com/dmcruz/pm-forge-prompts/discussions)
- **Changelog**: [CHANGELOG.md](CHANGELOG.md)

---

## 📊 Version

**Current Version**: 0.1.0 (Initial Release)

See [CHANGELOG.md](CHANGELOG.md) for version history.

---

**Made with ❤️ for Product, Project, and Program Managers everywhere**
