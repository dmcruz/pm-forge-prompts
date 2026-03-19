---
title: "Action Item Tracker"
description: "Extract and organize action items from meeting notes with clear owners and deadlines"
category: "team-collab"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Team Lead", "Scrum Master"]
use_cases: ["Meeting follow-up", "Accountability tracking", "Commitment management"]
tags: ["action-items", "meetings", "accountability", "tracking", "follow-up"]
difficulty: "beginner"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Action Item Tracker

## Purpose
Extract actionable items from meeting notes, assign clear owners, set deadlines, and create trackable commitments.

## When to Use
- After every meeting
- Sprint planning follow-up
- Retrospective action tracking
- Decision follow-through

## Variables

- `{{MEETING_NOTES}}`: Raw meeting notes or transcript
- `{{MEETING_DATE}}`: When the meeting occurred
- `{{DEFAULT_DEADLINE}}`: Default timeframe if not specified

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
Extract action items from these meeting notes:

**Meeting Date**: {{MEETING_DATE}}
**Notes**:
{{MEETING_NOTES}}

For each action item, provide:

1. **Action** (specific, starts with verb)
2. **Owner** (who is responsible)
3. **Deadline** (when it's due, default: {{DEFAULT_DEADLINE}})
4. **Context** (why this matters)
5. **Status** (Not Started)
6. **Dependencies** (what needs to happen first)

Format as a table for easy tracking.
```

## Example

*See template for action item examples.*

## Related Prompts

- [Decision Log Creator](decision-log.md)
- [Meeting Prep Assistant](../stakeholder-comms/meeting-prep.md)
