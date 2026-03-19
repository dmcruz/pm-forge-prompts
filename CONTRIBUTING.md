# Contributing to PM Forge Prompts

Thank you for your interest in contributing to PM Forge Prompts! This library thrives on community contributions from PMs who want to share effective AI prompts with others.

---

## 🎯 How to Contribute

### Types of Contributions

1. **New Prompts**: Add prompts for PM activities not yet covered
2. **Prompt Improvements**: Enhance existing prompts with better structure or clarity
3. **Examples**: Share real-world usage examples (anonymized)
4. **Documentation**: Improve guides, READMEs, or add tutorials
5. **Bug Reports**: Report issues with existing prompts
6. **Agent Configurations**: Share custom agent setups

---

## 📝 Prompt Quality Standards

All prompts in this library should meet these criteria:

### 1. Clear Objective
- **What it does**: State the prompt's purpose in one sentence
- **When to use it**: Describe the specific scenario or use case
- **Expected outcome**: What the AI should produce

### 2. Well-Structured Metadata
Every prompt must include YAML frontmatter:

```yaml
---
title: "Descriptive Prompt Name"
description: "One-sentence description of what this prompt does"
category: "status-reporting" # or risk-management, stakeholder-comms, etc.
platforms: ["ChatGPT", "Claude", "Copilot", "General"] # Which AI platforms work
personas: ["Product Manager", "Project Manager", "Program Manager"] # Target audience
use_cases: ["Daily standups", "Status tracking"] # Specific scenarios
tags: ["agile", "scrum", "reporting"] # Searchable keywords
difficulty: "beginner" # beginner, intermediate, advanced
version: "1.0.0"
last_updated: "2026-03-17"
---
```

### 3. Clear Variable Placeholders
- Use double curly braces: `{{VARIABLE_NAME}}`
- Use UPPERCASE_WITH_UNDERSCORES for variable names
- Document all variables in a "Variables" section
- Provide example values for each variable

Example:
```markdown
## Variables

- `{{PROJECT_NAME}}`: The name of your project (e.g., "Mobile App Redesign")
- `{{SPRINT_NUMBER}}`: Current sprint number (e.g., "Sprint 12")
- `{{TEAM_SIZE}}`: Number of team members (e.g., "8")
```

### 4. Include Examples
Provide at least one complete example showing:
- **Input**: Sample data with variables filled in
- **Output**: Expected AI response format
- **Customization tips**: How to adapt for different contexts

### 5. Test Across Platforms
- Test prompt with at least 2 different AI platforms
- Note any platform-specific variations or limitations
- Ensure output quality is consistent

---

## 🔧 Submission Process

### For New Prompts

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b prompts/your-prompt-name`
3. **Add your prompt** in the appropriate category folder
4. **Follow the template structure** (see [Template Guide](#prompt-template))
5. **Update the category README** to list your new prompt
6. **Test thoroughly** with multiple AI platforms
7. **Submit a pull request** with:
   - Clear title: "Add [Prompt Name] for [Category]"
   - Description of what problem it solves
   - Test results from different platforms

### For Improvements

1. **Open an issue first** describing the improvement
2. **Get feedback** from maintainers
3. **Make changes** following the same process as new prompts
4. **Reference the issue** in your pull request

### For Bug Reports

Use the issue template to report:
- Which prompt has the issue
- What platform you tested on
- Expected vs. actual behavior
- Steps to reproduce

---

## ✅ Pre-Submission Checklist

Before submitting a new prompt or agent, verify all of the following:

### Quality
- [ ] Prompt has been tested on at least one AI platform and produces useful output
- [ ] All `{{VARIABLES}}` are documented in the Variables section with example values
- [ ] A "When to Use" section is included with clear scenarios
- [ ] A "Related Prompts" section links to relevant templates

### Privacy & Safety
- [ ] No real customer names, employee names, or personal data in examples
- [ ] No real financial figures, internal codenames, or proprietary information in examples
- [ ] All example data is clearly fictional or anonymized (e.g., "Acme Corp", "Sprint 12")
- [ ] A `## ⚠️ Privacy Notice` block is included before `## The Prompt`

### Agent-Specific (if submitting an agent)
- [ ] A `## Constraints` section is included defining scope and limitations
- [ ] A `## ⚠️ Disclaimer` section is included before the version footer
- [ ] Agent scope is clearly limited to PM workflows — no legal, financial, or HR advice
- [ ] YAML frontmatter includes `agent_type`, `version`, and `last_updated`

### Documentation
- [ ] Category README is updated to list the new prompt or agent
- [ ] YAML frontmatter is complete and valid
- [ ] Difficulty level is set accurately (beginner / intermediate / advanced)

---

## 📋 Prompt Template

Use this template for new prompts:

```markdown
---
title: "Your Prompt Title"
description: "One-sentence description"
category: "category-name"
platforms: ["ChatGPT", "Claude", "General"]
personas: ["Product Manager", "Project Manager"]
use_cases: ["Specific use case"]
tags: ["tag1", "tag2"]
difficulty: "beginner"
version: "1.0.0"
last_updated: "YYYY-MM-DD"
---

# Prompt Title

## Purpose
Brief description of what this prompt does and why it's useful.

## When to Use
Describe the specific scenario where this prompt is most valuable.

## Variables

- `{{VARIABLE_1}}`: Description and example
- `{{VARIABLE_2}}`: Description and example

## The Prompt

```
[Your actual prompt text here with {{VARIABLES}} clearly marked]
```

## Example Usage

### Input
```
[Show the prompt with sample values filled in]
```

### Expected Output
```
[Show what the AI should produce]
```

## Customization Tips

- How to adapt for different team sizes
- How to adjust for different methodologies
- Alternative use cases

## Platform Notes

**ChatGPT**: Works best with GPT-4
**Claude**: Excellent for longer contexts
**Copilot**: Use in agent mode for persistence

## Related Prompts

- Link to complementary prompts in the library
```

---

## 🗂️ Folder Organization

Place prompts in the correct category:

- `templates/status-reporting/` — Status updates, standups, reports
- `templates/risk-management/` — Risk assessment, issue tracking  
- `templates/stakeholder-comms/` — Communication, alignment
- `templates/planning/` — Estimation, sprint planning, capacity
- `templates/retrospectives/` — Retros, lessons learned
- `templates/roadmap/` — Strategy, milestones, releases
- `templates/team-collab/` — Meetings, decisions, actions
- `templates/documentation/` — Knowledge management

If your prompt doesn't fit existing categories, propose a new category in your PR.

---

## ✅ Pull Request Checklist

Before submitting, ensure:

- [ ] YAML frontmatter is complete and accurate
- [ ] All variables are documented with examples
- [ ] At least one complete example is included
- [ ] Tested on 2+ AI platforms
- [ ] Category README is updated
- [ ] Follows naming convention: `kebab-case.md`
- [ ] No sensitive or proprietary information included
- [ ] Grammar and spelling checked
- [ ] Markdown formatted correctly

---

## 🏷️ Naming Conventions

- **Files**: `kebab-case.md` (e.g., `sprint-planning-helper.md`)
- **Variables**: `{{UPPERCASE_WITH_UNDERSCORES}}` (e.g., `{{TEAM_NAME}}`)
- **Folders**: `kebab-case` (e.g., `status-reporting`)
- **Titles**: "Title Case with Descriptive Name"

---

## 🚫 What Not to Include

- Prompts specific to a single company or proprietary methodology
- Code or technical architecture prompts (not PM-focused)
- Prompts that require paid API access or specific tools
- Offensive, biased, or inappropriate content
- Copyrighted material without permission

---

## 📞 Getting Help

- **Questions**: Open a GitHub Discussion
- **Issues**: Use GitHub Issues
- **General Chat**: Join our community discussions

---

## 🎖️ Recognition

Contributors will be:
- Listed in CHANGELOG.md for each release
- Recognized in the README contributors section
- Invited to help shape the library's direction

---

Thank you for helping make PM Forge Prompts better for everyone! 🙌
