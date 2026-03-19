---
title: "Decision Log Creator"
description: "Document key decisions with context, rationale, alternatives considered, and outcomes"
category: "team-collab"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Tech Lead", "Architect"]
use_cases: ["Architecture decisions", "Strategic choices", "Team agreements", "Documentation"]
tags: ["decisions", "documentation", "ADR", "decision-log", "governance"]
difficulty: "beginner"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Decision Log Creator

## Purpose
Create structured decision records (similar to Architecture Decision Records) that capture what was decided, why, what alternatives were considered, and the expected outcomes.

## When to Use
- Architectural decisions
- Product strategy choices
- Technical approach selection
- Team process changes
- Build vs. buy decisions

## Variables

- `{{DECISION_SUMMARY}}`: What was decided
- `{{DECISION_CONTEXT}}`: Why this decision was needed
- `{{ALTERNATIVES}}`: Other options considered
- `{{DECISION_MAKERS}}`: Who made the decision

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
Create a decision log entry for: {{DECISION_SUMMARY}}

**Context**: {{DECISION_CONTEXT}}
**Alternatives Considered**: {{ALTERNATIVES}}
**Decision Makers**: {{DECISION_MAKERS}}

Structure the decision log with:

1. **Title and ID** (brief, numbered)
2. **Date and Status** (Proposed/Accepted/Deprecated)
3. **Context** (what problem does this solve?)
4. **Decision** (what we're doing)
5. **Rationale** (why this option?)
6. **Alternatives Considered** (what else we evaluated)
7. **Consequences** (trade-offs and implications)
8. **Implementation Notes** (how to execute)
9. **Review Date** (when to revisit, if applicable)
```

## Example

*See template for decision log examples.*

## Related Prompts

- [Action Item Tracker](action-tracker.md)
- [Risk Assessment Analyzer](../risk-management/risk-assessment.md)
