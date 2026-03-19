---
title: "Story Breakdown Assistant"
description: "Break down large epics or features into implementable user stories with acceptance criteria"
category: "planning"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Business Analyst"]
use_cases: ["Backlog refinement", "Epic decomposition", "Sprint planning prep", "Requirements"]
tags: ["user-stories", "epics", "backlog", "requirements", "acceptance-criteria"]
difficulty: "intermediate"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Story Breakdown Assistant

## Purpose
Decompose large epics or features into small, testable user stories with clear acceptance criteria that can be completed within a sprint.

## When to Use
- Backlog refinement
- Epic planning
- Breaking down complex features
- Creating sprint-ready stories

## Variables

- `{{EPIC_DESCRIPTION}}`: The large feature to break down
- `{{USER_PERSONAS}}`: Who will use this feature
- `{{BUSINESS_VALUE}}`: Why this matters
- `{{TECHNICAL_CONSTRAINTS}}`: Any limits or requirements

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
Break down this epic into user stories: {{EPIC_DESCRIPTION}}

**Users**: {{USER_PERSONAS}}
**Value**: {{BUSINESS_VALUE}}
**Constraints**: {{TECHNICAL_CONSTRAINTS}}

For each story provide:

1. **User story** (As a [persona], I want [action] so that [benefit])
2. **Acceptance criteria** (Given/When/Then format)
3. **Story points estimate** (Fibonacci scale)
4. **Dependencies** on other stories
5. **Definition of Done**

Ensure each story:
- Delivers user value independently
- Can be completed in 1-3 days
- Is testable
- Has clear criteria
```

## Example

*See template for story breakdown examples.*

## Related Prompts

- [Sprint Planning Helper](sprint-planning.md)
