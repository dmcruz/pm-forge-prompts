---
title: "Meeting Prep Assistant"
description: "Prepare agendas, briefing materials, and talking points for stakeholder meetings"
category: "stakeholder-comms"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Team Lead"]
use_cases: ["Planning sessions", "Reviews", "Steering committees", "Executive briefings"]
tags: ["meetings", "agendas", "preparation", "facilitation"]
difficulty: "beginner"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Meeting Prep Assistant

## Purpose
Prepare comprehensive meeting materials including agendas, briefing docs, talking points, and discussion guides to ensure productive stakeholder meetings.

## When to Use
- Sprint planning sessions
- Stakeholder reviews
- Steering committee meetings
- Executive briefings
- Decision-making sessions

## Variables

- `{{MEETING_PURPOSE}}`: Goal of the meeting
- `{{ATTENDEES}}`: Who will attend
- `{{DURATION}}`: Meeting length
- `{{TOPICS_TO_COVER}}`: What needs to be discussed
- `{{DECISIONS_NEEDED}}`: Decisions to make (if any)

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
Help me prepare for a meeting about {{MEETING_PURPOSE}}.

**Attendees**: {{ATTENDEES}}
**Duration**: {{DURATION}}
**Topics**: {{TOPICS_TO_COVER}}
**Decisions Needed**: {{DECISIONS_NEEDED}}

Create meeting materials including:

1. **Agenda** (time-boxed sections)
2. **Pre-read briefing** (context for attendees)
3. **Discussion questions** for each topic
4. **Decision framework** (if decisions needed)
5. **Next steps template** (to capture outcomes)
```

## Example

*See template for detailed examples and customization.*

## Related Prompts

- [Action Item Tracker](../team-collab/action-tracker.md)
- [Decision Log Creator](../team-collab/decision-log.md)
