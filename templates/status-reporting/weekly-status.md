---
title: "Weekly Status Report"
description: "Compile comprehensive weekly project status covering progress, blockers, metrics, and next steps"
category: "status-reporting"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Program Manager"]
use_cases: ["Stakeholder updates", "Executive reporting", "Project tracking", "Team alignment"]
tags: ["status", "reporting", "weekly", "stakeholder-communication", "metrics"]
difficulty: "beginner"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Weekly Status Report

## Purpose
Generate comprehensive weekly project status reports that communicate progress, challenges, metrics, and plans in a consistent format suitable for stakeholders, executives, and cross-functional partners.

## When to Use
- **Regular stakeholder updates**: Weekly or bi-weekly project status
- **Executive reporting**: Leadership visibility into project health
- **Cross-functional alignment**: Keep partner teams informed
- **Project tracking**: Document progress over time
- **Milestone preparation**: Build context for milestone reviews

## Variables

- `{{PROJECT_NAME}}`: Name of the project or initiative (e.g., "Mobile App Redesign", "Customer Portal v2")
- `{{REPORTING_PERIOD}}`: Week or date range (e.g., "Week of March 10-16, 2026", "Sprint 24")
- `{{PROJECT_GOALS}}`: High-level objectives (optional, for context)
- `{{PROGRESS_NOTES}}`: Raw notes on what was accomplished this week
- `{{METRICS_DATA}}`: Any relevant metrics, KPIs, or progress indicators
- `{{ISSUES_AND_RISKS}}`: Current blockers, issues, or risks
- `{{NEXT_WEEK_PLANS}}`: Planned activities for next week
- `{{STAKEHOLDER_AUDIENCE}}`: Who will read this (optional - helps tone calibration)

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
Generate a weekly status report for {{PROJECT_NAME}} covering {{REPORTING_PERIOD}}.

**Project Goals**: {{PROJECT_GOALS}}

Please create a comprehensive status report with these sections:

1. **Executive Summary** (2-3 sentences)
   - Overall project health (On Track / At Risk / Off Track)
   - Most significant updates
   - Key decisions or actions needed

2. **Progress This Week**
   - Major accomplishments
   - Milestones hit or missed
   - Deliverables completed

3. **Metrics & KPIs**
   - Progress indicators
   - Trend analysis vs. previous week

4. **Challenges & Blockers**
   - Current issues preventing progress
   - Risks on the horizon
   - Mitigation strategies

5. **Next Week's Plan **
   - Planned deliverables
   - Key activities
   - Expected milestones

6. **Decisions Needed**
   - Items requiring stakeholder input
   - Timeline for decisions

7. **Team & Resource Notes**
   - Capacity changes
   - Dependencies on other teams

**Input Data:**

Progress Notes:
{{PROGRESS_NOTES}}

Metrics:
{{METRICS_DATA}}

Issues/Risks:
{{ISSUES_AND_RISKS}}

Next Week Plans:
{{NEXT_WEEK_PLANS}}

Tailor the tone and detail level for: {{STAKEHOLDER_AUDIENCE}}
```

## Example Usage

### Input

```
Generate a weekly status report for Mobile App Redesign covering Week of March 10-16, 2026 (Sprint 24).

**Project Goals**: Launch redesigned mobile app by May 1, 2026 with improved UX, faster performance, and new payment features.

Please create a comprehensive status report with these sections:

1. **Executive Summary** (2-3 sentences)
   - Overall project health (On Track / At Risk / Off Track)
   - Most significant updates
   - Key decisions or actions needed

2. **Progress This Week**
   - Major accomplishments
   - Milestones hit or missed
   - Deliverables completed

3. **Metrics & KPIs**
   - Progress indicators
   - Trend analysis vs. previous week

4. **Challenges & Blockers**
   - Current issues preventing progress
   - Risks on the horizon
   - Mitigation strategies

5. **Next Week's Plan**
   - Planned deliverables
   - Key activities
   - Expected milestones

6. **Decisions Needed**
   - Items requiring stakeholder input
   - Timeline for decisions

7. **Team & Resource Notes**
   - Capacity changes
   - Dependencies on other teams

**Input Data:**

Progress Notes:
- Completed user authentication flow (iOS and Android)
- Deployed search performance improvements (40% faster)
- Design finalized for payment screens
- Started biometric login integration
- QA identified 2 UI bugs in auth flow, both fixed

Metrics:
- Sprint velocity: 42 points (target: 40)
- Code coverage: 78% (up from 74%)
- Bug count: 8 open (down from 12)
- Features complete: 24/35 (69%)
- Days to launch: 45 days

Issues/Risks:
- Production API keys delayed by DevOps team (blocking payment testing)
- Mobile designer taking 1 week vacation starting March 23
- iOS App Store review process typically takes 2-3 days (risk to May 1 deadline if we submit late April)

Next Week Plans:
- Complete biometric login (iOS and Android)
- Integration testing for payment flow
- Begin App Store submission preparation
- User acceptance testing for auth flow
- Performance testing on lower-end devices

Tailor the tone and detail level for: Engineering leadership and product executives
```

### Expected Output

```
# Weekly Status Report: Mobile App Redesign
**Period**: March 10-16, 2026 (Sprint 24) | **Launch Target**: May 1, 2026

---

## Executive Summary

**Status**: 🟡 **AT RISK** - Project tracking well technically but facing resource constraints and integration dependencies.

This week we completed the authentication flow across both platforms and achieved significant performance improvements (40% faster search). However, DevOps delays on production API keys are blocking payment testing, and upcoming vacation coverage creates a design capacity gap. We need expedited API access to stay on track for May 1 launch.

**Action Required**: Escalate production API key provisioning to DevOps leadership.

---

## Progress This Week

### Major Accomplishments
✅ **Authentication Flow Complete** - User login/signup fully implemented on iOS and Android  
✅ **Search Performance** - Deployed 40% speed improvement to staging  
✅ **Payment UI Finalized** - All payment screen designs approved and handed off  
✅ **Biometric Login Started** - Integration work in progress  
✅ **Quality Improvements** - Resolved 4 bugs, 2 new ones found and fixed immediately  

### Milestone Status
- ✅ Sprint 24 Goal: Auth flow completion (ACHIEVED)
- ⏳ Sprint 25 Goal: Payment integration (AT RISK due to API keys)

---

## Metrics & KPIs

| Metric | This Week | Last Week | Trend | Target |
|--------|-----------|-----------|-------|--------|
| **Sprint Velocity** | 42 points | 39 points | ↗️ +8% | 40 points |
| **Features Complete** | 24/35 (69%) | 21/35 (60%) | ↗️ +9% | 100% by Apr 26 |
| **Code Coverage** | 78% | 74% | ↗️ +4% | 80% |
| **Open Bugs** | 8 | 12 | ↗️ -33% | <5 by launch |
| **Days to Launch** | 45 days | 52 days | ⏰ | May 1, 2026 |

**Analysis**: Team velocity is strong and trending up. Bug count decreasing as expected. Feature completion at 69% with 45 days remaining is on track but leaves little margin for error.

---

## Challenges & Blockers

### 🚨 Critical Blocker
**DevOps API Keys Delay** (Priority: P0)
- **Impact**: Blocking payment flow integration testing
- **Status**: Requested 10 days ago, still pending
- **Mitigation**: Escalated to engineering leadership; daily follow-up in place
- **Risk**: Could slip payment feature by 1 week if not resolved by March 20

### ⚠️ Resource Constraints
**Designer Vacation** (Priority: P1)
- **Impact**: Lead mobile designer out March 23-29 (1 week)
- **Mitigation**: Critical design work front-loaded to this week; design backlog prioritized
- **Risk**: Minor - error states and edge cases may need to wait until return

### 📊 Timeline Risk
**App Store Review Buffer** (Priority: P2)
- **Context**: iOS review typically takes 2-3 days
- **Risk**: If we submit after April 26, May 1 launch is at high risk
- **Mitigation**: Planning submission for April 23 with 8-day buffer

---

## Next Week's Plan (March 17-23)

### Key Deliverables
1. **Biometric Login** - Complete iOS and Android implementation
2. **Payment Integration** - Full integration testing (pending API keys 🚨)
3. **App Store Prep** - Begin submission materials and compliance review
4. **UAT Launch** - User acceptance testing for authentication flow
5. **Performance Testing** - Validate on low-end devices (iPhone 12, Android mid-range)

### Expected Milestones
- Sprint 25 Day 3: Biometric login feature complete
- Sprint 25 Day 5: Payment integration testing complete (if unblocked)

---

## Decisions Needed

| Decision | Deadline | Stakeholder | Context |
|----------|----------|-------------|---------|
| **Expedite production API keys** | March 18 | Engineering VP | Critical path blocker for payment testing |
| **Launch date contingency** | March 25 | Product Leadership | If API delay extends, do we slip launch or descope payment? |
| **Design coverage plan** | March 20 | Product, Design | Approve backlog prioritization during designer absence |

---

## Team & Resource Notes

### Current Team
- iOS: 1 engineer (Sarah) - full capacity
- Android: 1 engineer (Mike) - full capacity  
- Backend: 1 engineer (Jennifer) - full capacity
- QA: 1 engineer (David) - full capacity
- Design: 1 designer (Lisa) - **vacation March 23-29**

### Dependencies
- **External**: DevOps team (production API keys) - BLOCKING
- **Internal**: None currently

### Capacity Notes
- Team performing above velocity target
- No planned time off besides designer vacation
- Sprint 25 loaded at 95% capacity (healthy)

---

## Appendix: Sprint Burndown

*[Attach burndown chart or link to dashboard if available]*

---

**Next Report**: March 23, 2026  
**Questions?**: Contact [Project Manager Name]
```

## Customization Tips

### For Different Audiences
- **Executive Leadership**: Emphasize executive summary, decisions needed, risks
- **Engineering Teams**: Add technical details, architecture decisions, code metrics
- **Product Stakeholders**: Focus on feature progress, user impact, release readiness
- **Cross-functional Partners**: Highlight dependencies, integration points, timelines

### For Different Project Phases
- **Planning Phase**: Emphasize scope definition, estimation, risk identification
- **Execution Phase**: Focus on velocity, feature completion, blocker removal
- **Launch Prep**: Stress testing, compliance, go-live readiness, rollback plans
- **Post-Launch**: Emphasize adoption metrics, bug rates, user feedback

### Metric Customization
Add project-specific KPIs:
- **Engineering**: velocity, code coverage, build success rate, performance metrics
- **Product**: user engagement, feature adoption, NPS, retention
- **Sales/Marketing**: pipeline impact, lead generation, revenue attribution

### Frequency Variations
- **Daily**: Lighter format, focus on immediate blockers and progress
- **Bi-weekly**: More comprehensive, trend analysis over 2 weeks
- **Monthly**: Strategic view, milestone achievement, budget/resource analysis

## Platform Notes

**ChatGPT**: Excellent at formatting tables and creating executive summaries. GPT-4 better at nuanced risk analysis.

**Claude**: Superior at identifying implicit risks and suggesting mitigations. Great at maintaining consistent tone across sections.

**Copilot**: Works well when metrics are in workspace files (CSV, JSON). Can reference historical reports for trend analysis.

**General AI**: Any platform works. For best results, provide specific numbers and dates rather than vague descriptions.

## Related Prompts

- [Daily Standup Generator](daily-standup.md) - Daily team sync summaries
- [Executive Summary Creator](executive-summary.md) - High-level briefings
- [Risk Assessment Analyzer](../risk-management/risk-assessment.md) - Deep-dive on project risks
- [Stakeholder Update Composer](../stakeholder-comms/stakeholder-update.md) - Tailored stakeholder messaging

---

**Pro Tip**: Create a template in your tool of choice (Notion, Confluence, Google Docs) and paste AI-generated content into it weekly. This builds a historical record and makes trend tracking easier!
