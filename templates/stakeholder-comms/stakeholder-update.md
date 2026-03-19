---
title: "Stakeholder Update Composer"
description: "Create tailored project updates for different stakeholder groups with appropriate detail levels"
category: "stakeholder-comms"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Program Manager"]
use_cases: ["Regular updates", "Change announcements", "Milestone communications", "Alignment"]
tags: ["stakeholder", "communication", "updates", "messaging", "alignment"]
difficulty: "intermediate"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Stakeholder Update Composer

## Purpose
Create tailored project updates adapted to different stakeholder audiences (executives, technical teams, business partners, customers) with appropriate tone, detail level, and focus areas.

## When to Use
- Regular stakeholder updates (weekly, bi-weekly, monthly)
- Milestone announcements
- Scope or timeline changes
- Post-launch updates
- Quarterly business reviews

## Variables

- `{{PROJECT_NAME}}`: Name of project
- `{{UPDATE_CONTENT}}`: Core information to communicate
- `{{STAKEHOLDER_TYPE}}`: Executive / Technical / Business Partner / Customer
- `{{UPDATE_PURPOSE}}`: What you want to achieve with this message
- `{{CALL_TO_ACTION}}`: What you need from stakeholders (optional)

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
Create a stakeholder update for {{PROJECT_NAME}} tailored for {{STAKEHOLDER_TYPE}}.

**Purpose**: {{UPDATE_PURPOSE}}

**Content to Communicate**:
{{UPDATE_CONTENT}}

**Call to Action** (if any): {{CALL_TO_ACTION}}

Please create a message that:

1. **Uses appropriate tone and detail** level for this audience
2. **Leads with what matters most** to this stakeholder type
3. **Structures information** clearly (use headings, bullets, etc.)
4. **Highlights impact** relevant to their concerns
5. **Makes any asks** clear and actionable
6. **Provides next steps** and timeline

Tailor for {{STAKEHOLDER_TYPE}}:
- Executives: Business outcomes, decisions needed, high-level status
- Technical: Implementation details, dependencies, technical challenges
- Business Partners: Operational impact, timelines, coordination needs
- Customers: Benefits, changes to experience, support resources
```

## Example

*See [CONTRIBUTING.md](../../CONTRIBUTING.md) for full example and customization tips.*

## Related Prompts

- [Executive Summary Creator](../status-reporting/executive-summary.md)
- [Weekly Status Report](../status-reporting/weekly-status.md)
- [Meeting Prep Assistant](meeting-prep.md)
