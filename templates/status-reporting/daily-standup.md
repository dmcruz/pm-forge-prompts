---
title: "Daily Standup Generator"
description: "Synthesize raw team member updates into a clean, actionable daily standup summary"
category: "status-reporting"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Scrum Master"]
use_cases: ["Async standups", "Distributed teams", "Meeting preparation"]
tags: ["agile", "scrum", "daily-standup", "status", "team-sync"]
difficulty: "beginner"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Daily Standup Generator

## Purpose
Transform individual team member updates (from Slack, email, or async messages) into a structured, actionable daily standup summary that highlights progress, identifies blockers, and surfaces coordination needs.

## When to Use
- **Async-first teams**: Compile written updates into a unified summary
- **Distributed teams**: Synthesize updates across time zones
- **Before sync meetings**: Prepare agenda focusing on critical items
- **Daily ritual**: Create consistent team visibility into progress
- **Remote teams**: Replace or supplement synchronous standups

## Variables

- `{{TEAM_NAME}}`: The name of your team (e.g., "Mobile Engineering", "Product Team Alpha")
- `{{DATE}}`: Today's date (e.g., "March 17, 2026", "2026-03-17")
- `{{SPRINT_OR_ITERATION}}`: Current sprint number or iteration (e.g., "Sprint 24", "Week 12")
- `{{RAW_UPDATES}}`: Paste individual team member updates exactly as written
- `{{FORMAT_PREFERENCE}}`: Optional - specify output format (e.g., "Slack message", "Email", "Markdown")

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
I need you to synthesize daily standup updates for {{TEAM_NAME}} on {{DATE}} ({{SPRINT_OR_ITERATION}}).

Below are the raw updates from team members. Please create a structured standup summary that includes:

1. **Progress Highlights**: Key accomplishments from yesterday/last update
2. **Today's Focus**: What the team is working on today
3. **Blockers & Risks**: Issues preventing progress (if any)
4. **Coordination Needs**: Items requiring collaboration or decisions
5. **Action Items**: Specific next steps with owners

Format the output as {{FORMAT_PREFERENCE}}.

Here are the raw updates:

{{RAW_UPDATES}}

Please:
- Group related work together
- Highlight blockers prominently
- Identify cross-team dependencies
- Flag items needing immediate attention
- Keep it concise but informative
```

## Example Usage

### Input

```
I need you to synthesize daily standup updates for Mobile Engineering Team on March 17, 2026 (Sprint 24).

Below are the raw updates from team members. Please create a structured standup summary that includes:

1. **Progress Highlights**: Key accomplishments from yesterday/last update
2. **Today's Focus**: What the team is working on today
3. **Blockers & Risks**: Issues preventing progress (if any)
4. **Coordination Needs**: Items requiring collaboration or decisions
5. **Action Items**: Specific next steps with owners

Format the output as Slack message.

Here are the raw updates:

Sarah (iOS): Yesterday finished user auth flow UI. Today working on biometric login integration. No blockers.

Mike (Android): Completed API integration for profile updates yesterday. Today testing payment flow. BLOCKED: Need production API keys from DevOps team.

Jennifer (Backend): Yesterday deployed search performance improvements to staging. Today reviewing Mike's PR and starting push notification service. No blockers.

David (QA): Tested auth flow on iOS - found 2 UI bugs, filed as MOBILE-445 and MOBILE-446. Today will test Android payment flow once Mike's done. Need clarity on acceptance criteria for biometric login.

Lisa (Design): Finalized payment confirmation screens yesterday. Today working on error state designs. Would like to sync with Sarah on biometric UX flow.

Please:
- Group related work together
- Highlight blockers prominently
- Identify cross-team dependencies
- Flag items needing immediate attention
- Keep it concise but informative
```

### Expected Output

```
📅 **Mobile Engineering Daily Standup - March 17, 2026 (Sprint 24)**

**🎯 Progress Highlights**
• User authentication flow UI completed (iOS)
• API integration for profile updates done (Android)
• Search performance improvements deployed to staging (Backend)
• Auth flow testing complete - 2 bugs identified and filed (QA)
• Payment confirmation screens finalized (Design)

**👷 Today's Focus**
• Biometric login integration (Sarah - iOS)
• Payment flow testing (Mike - Android)
• Push notification service development (Jennifer - Backend)
• Android payment flow testing (David - QA)
• Error state design work (Lisa - Design)

**🚨 BLOCKERS & RISKS**
⚠️ **URGENT**: Mike (Android) needs production API keys from DevOps for payment testing

**🤝 Coordination Needs**
• Sarah + Lisa: Sync needed on biometric login UX flow
• David needs acceptance criteria clarification for biometric login (likely from Sarah)
• David will test Mike's payment flow once ready (coordinate timing)

**✅ Action Items**
1. DevOps team: Provide production API keys to Mike (Android) - **URGENT**
2. Sarah: Clarify biometric login acceptance criteria for David (QA)
3. Sarah + Lisa: Schedule quick sync on biometric UX (15 min)
4. Jennifer: Review Mike's PR today
5. All: Address bugs MOBILE-445, MOBILE-446 (logged by David)

**📊 Team Health**
5 team members active | 1 critical blocker | 3 coordination points | Sprint on track
```

## Customization Tips

### For Different Team Sizes
- **Small teams (2-5)**: Keep format simpler, less grouping needed
- **Large teams (10+)**: Group by feature/workstream, summarize at higher level

### For Different Methodologies
- **Scrum**: Include sprint goal progress, burndown mention
- **Kanban**: Focus on WIP limits, flow metrics
- **Hybrid**: Adapt sections based on team practices

### Different Output Formats
- **Slack/Teams**: Use emojis, keep punchy with bullet points
- **Email**: More formal tone, fuller sentences
- **Jira/Linear**: Link to tickets, use ticket IDs
- **Meeting prep**: Add discussion prompts, time estimates

### Additional Analysis
Add to prompt: "Also identify:
- Sprint goal alignment
- Risk of missed commitments
- Team capacity concerns
- Technical debt indicators"

## Platform Notes

**ChatGPT**: Works excellent with GPT-4 for nuanced coordination needs identification. GPT-3.5 works but may miss subtle dependencies.

**Claude**: Particularly good at identifying implicit coordination needs and suggesting action items. Handles very long update threads well.

**Copilot**: Best when raw updates are in workspace files. Can reference previous standups for context.

**General AI**: Any platform with good summarization capabilities will work. Provide clear examples if using less sophisticated models.

## Related Prompts

- [Weekly Status Report](weekly-status.md) - For broader weekly summaries
- [Action Item Tracker](../team-collab/action-tracker.md) - Track action items over time
- [Meeting Prep Assistant](../stakeholder-comms/meeting-prep.md) - Prepare for sync meetings
- [Issue Escalation Helper](../risk-management/issue-escalation.md) - Escalate critical blockers

---

**Pro Tip**: Save customized versions of this prompt for your team's regular cadence. Update only the date and raw updates each day for consistency!
