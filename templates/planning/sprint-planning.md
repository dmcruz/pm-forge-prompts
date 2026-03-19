---
title: "Sprint Planning Helper"
description: "Facilitate sprint planning sessions by organizing backlog items, estimating effort, and planning capacity"
category: "planning"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Scrum Master", "Project Manager"]
use_cases: ["Sprint planning", "Backlog refinement", "Capacity planning", "Agile ceremonies"]
tags: ["agile", "scrum", "sprint-planning", "estimation", "capacity"]
difficulty: "intermediate"
version: "1.0.0"
last_updated "2026-03-17"
---

# Sprint Planning Helper

## Purpose
Facilitate effective sprint planning by organizing backlog items, estimating effort, identifying dependencies, and planning team capacity.

## When to Use
- Sprint planning ceremonies
- Backlog refinement sessions
- Capacity planning
- Release planning

## Variables

- `{{SPRINT_NUMBER}}`: Sprint identifier
- `{{SPRINT_GOAL}}`: What the sprint should achieve
- `{{TEAM_CAPACITY}}`: Available points/hours
- `{{BACKLOG_ITEMS}}`: Stories/tasks to consider
- `{{DEPENDENCIES}}`: Known dependencies or blockers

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
Help me plan Sprint {{SPRINT_NUMBER}} with goal: {{SPRINT_GOAL}}

**Team Capacity**: {{TEAM_CAPACITY}} points
**Backlog**: {{BACKLOG_ITEMS}}
**Dependencies**: {{DEPENDENCIES}}

Please:

1. **Organize backlog items** by priority and sprint goal alignment
2. **Suggest story point estimates** (use Fibonacci: 1,2,3,5,8,13)
3. **Identify dependencies** and sequencing needs
4. **Recommend sprint commitment** based on capacity
5. **Flag risks** or concerns
6. **Suggest sprint metrics** to track
```

## Example

*See template for detailed sprint planning examples.*

## Related Prompts

- [Story Breakdown Assistant](story-breakdown.md)
- [Risk Assessment Analyzer](../risk-management/risk-assessment.md)
