---
title: "Sprint Retrospective Facilitator"
description: "Structure and guide team retrospectives using proven frameworks for continuous improvement"
category: "retrospectives"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Scrum Master", "Project Manager", "Team Lead"]
use_cases: ["Sprint retrospectives", "Project post-mortems", "Team improvement sessions"]
tags: ["retrospective", "retro", "agile", "continuous-improvement", "team"]
difficulty: "intermediate"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Sprint Retrospective Facilitator

## Purpose
Guide effective team retrospectives using structured frameworks (Start/Stop/Continue, Mad/Sad/Glad, etc.) to identify improvements and create actionable changes.

## When to Use
- Sprint retrospectives
- Project post-mortems
- Team improvement sessions
- After incidents or major releases

## Variables

- `{{SPRINT_NUMBER}}`: Sprint or iteration
- `{{RETRO_FRAMEWORK}}`: Start/Stop/Continue, Mad/Sad/Glad, 4Ls, Sailboat
- `{{TEAM_FEEDBACK}}`: Raw team input
- `{{PREVIOUS_ACTIONS}}`: Action items from last retro

## ⚠️ Privacy Notice

> Before pasting into an external AI tool (ChatGPT, Claude, etc.), remove or anonymize:
> - Customer/employee names and personal details
> - Internal project codenames or proprietary system names
> - Financial figures, budgets, or confidential data
> - Unreleased product details or business strategies
>
> For maximum data privacy, use [GitHub Copilot](https://github.com/features/copilot) within your workspace — your data stays in your organization's environment.

## The Prompt

```
Facilitate a retrospective for Sprint {{SPRINT_NUMBER}} using {{RETRO_FRAMEWORK}} framework.

**Team Feedback**:
{{TEAM_FEEDBACK}}

**Previous Actions**: {{PREVIOUS_ACTIONS}}

Please:

1. **Organize feedback** by theme/category
2. **Identify patterns** across team input
3. **Suggest 3-5 actionable improvements**
4. **Prioritize actions** by impact
5. **Assign owners** (suggest based on topics)
6. **Create follow-up plan**
7. **Review previous actions** (completed/ongoing/dropped)
```

## Example

*See template for retrospective examples and frameworks.*

## Related Prompts

- [Action Item Tracker](../team-collab/action-tracker.md)
