# AI Agent Configurations

AI agent configuration files for deeper integration with GitHub Copilot and other AI platforms.

---

## 🤖 What Are Agents?

Unlike one-shot prompt templates, AI agents provide **persistent context** and can be customized for your specific project needs. They maintain awareness of your project structure, team practices, and PM preferences across multiple interactions.

---

## 📂 Agent Types

### [GitHub Copilot Agents](copilot/)
`.agent.md` files that configure GitHub Copilot with PM-specific knowledge and workflows.

**Available**: 1 agent
- PM Assistant Agent

**How to use**: Place `.agent.md` files in your workspace's `.github/` folder or directly in your project root.

---

### [Custom Agent Instructions](custom/)
Generic agent instruction files that work with ChatGPT, Claude, and custom AI implementations.

**Available**: 1 agent
- Status Reporter Agent

**How to use**: Copy instructions into your AI assistant's custom instructions or system prompt.

---

## 🎯 When to Use Agents vs. Templates

| Use **Templates** when... | Use **Agents** when... |
|---------------------------|------------------------|
| One-off tasks | Recurring workflows |
| Quick status updates | Ongoing project assistance |
| Specific output format needed | Conversational guidance needed |
| Sharing prompts with others | Personal workspace customization |
| Platform-agnostic approach | Deep platform integration |

---

## 🚀 Quick Start with Agents

### GitHub Copilot Agents

1. Choose an agent from the [copilot/](copilot/) folder
2. Copy the `.agent.md` file to your workspace
3. Recommended location: `.github/agents/` or project root
4. Invoke in VS Code: `@agentname` in the chat
5. Agent will use context from your project files

### Custom Agents

1. Choose an agent from the [custom/](custom/) folder
2. Open your AI assistant's settings
3. Find "Custom Instructions" or "System Prompt"
4. Paste the agent instructions
5. Customize variables like `{{PROJECT_NAME}}`

---

## ⚙️ Customizing Agents

All agents include customization sections. Common customizations:

- **Project Context**: Name, team size, methodology
- **Tools & Integrations**: Jira, Asana, GitHub, etc.
- **Communication Preferences**: Update frequency, detail level
- **Team Practices**: Standup format, review cadence
- **Escalation Paths**: Who to notify for different issues

---

## 💡 Agent Best Practices

1. **Start Simple**: Use default configuration first, customize later
2. **Update Regularly**: Keep agent context current with project changes
3. **One Agent Per Domain**: PM assistant, Code reviewer, Documentation helper (don't combine too much)
4. **Test Thoroughly**: Validate agent responses before relying on them
5. **Version Control**: Track agent configurations in your repo
6. **Share with Team**: Standardize agents across team members

---

## 🔧 Advanced: Building Custom Agents

Want to create your own PM agent? Include these sections:

### 1. Role & Expertise
Define what the agent knows and does

### 2. Context Awareness
What project information does it need?

### 3. Core Capabilities
What tasks can it perform?

### 4. Response Format
How should it structure outputs?

### 5. Constraints & Limitations
What should it avoid or be cautious about?

### 6. Interaction Style
How should it communicate with the user?

See [CONTRIBUTING.md](../CONTRIBUTING.md) for detailed agent contribution guidelines.

---

## 📊 Agent Comparison

| Agent Name | Type | Best For | Difficulty |
|------------|------|----------|------------|
| [PM Assistant](copilot/pm-assistant.agent.md) | Copilot | General PM tasks | Beginner |
| [Status Reporter](custom/status-reporter.instructions.md) | Custom | Automated status generation | Beginner |

More agents coming soon!

---

## 🔗 Related Resources

- [Prompt Templates](../templates/) - One-shot prompts for specific tasks
- [Examples](../examples/) - Real-world agent usage examples
- [Contributing Guide](../CONTRIBUTING.md) - How to submit new agents

---

**Get Started**: Choose an agent type above and explore the available configurations!
