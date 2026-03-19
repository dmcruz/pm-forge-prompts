---
title: "Risk Assessment Analyzer"
description: "Evaluate and prioritize project risks using standardized frameworks with likelihood, impact, and mitigation strategies"
category: "risk-management"
platforms: ["ChatGPT", "Claude", "Copilot", "General"]
personas: ["Product Manager", "Project Manager", "Program Manager"]
use_cases: ["Sprint planning", "Project kickoffs", "Change requests", "Quarterly reviews", "Risk planning"]
tags: ["risk", "assessment", "mitigation", "planning", "project-management"]
difficulty: "intermediate"
version: "1.0.0"
last_updated: "2026-03-17"
---

# Risk Assessment Analyzer

## Purpose
Systematically evaluate project risks using standardized frameworks (likelihood × impact scoring), identify mitigation strategies, and prioritize risk management efforts. Helps teams proactively address potential issues before they become blockers.

## When to Use
- **Project kickoffs**: Identify risks upfront during planning
- **Sprint planning**: Assess risks for upcoming work
- **Change requests**: Evaluate risks of proposed changes
- **Quarterly reviews**: Reassess risk landscape
- **Pre-milestone checks**: Risk review before major releases
- **When concerns arise**: Structured analysis of potential problems

## Variables

- `{{PROJECT_OR_INITIATIVE}}`: Name of project or specific scope (e.g., "Mobile App Redesign", "Q2 Feature Release")
- `{{CONTEXT}}`: Background information about the project/situation
- `{{KNOWN_RISKS}}`: List of potential risks, concerns, or uncertainties
- `{{TIME_HORIZON}}`: When risks might materialize (e.g., "Next 2 sprints", "Next 90 days", "Before launch")
- `{{RISK_APPETITE}}`: How risk-tolerant the project/org is (optional)
- `{{CONSTRAINTS}}`: Budget, timeline, resource constraints that affect risk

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
Analyze project risks for {{PROJECT_OR_INITIATIVE}} over the {{TIME_HORIZON}} timeframe.

**Context**: {{CONTEXT}}

**Known Risks and Concerns**:
{{KNOWN_RISKS}}

**Constraints**: {{CONSTRAINTS}}

Please provide a comprehensive risk assessment with:

1. **Risk Identification**
   - List all identified risks
   - Add any additional risks I may have missed
   - Categorize by type (Technical, Resource, Business, External, Schedule)

2. **Risk Analysis** (for each risk)
   - **Likelihood**: Low / Medium / High (probability of occurring)
   - **Impact**: Low / Medium / High (severity if it occurs)
   - **Risk Score**: Calculated priority (Likelihood × Impact)
   - **Timing**: When this risk might materialize

3. **Risk Prioritization**
   - Rank risks by score (High/High first)
   - Identify top 3-5 critical risks

4. **Mitigation Strategies** (for top risks)
   - **Prevention**: Actions to reduce likelihood
   - **Mitigation**: Actions to reduce impact
   - **Contingency**: Backup plan if risk occurs
   - **Owner**: Who should monitor/manage this risk

5. **Early Warning Indicators**
   - Signals that a risk is materializing
   - Metrics or events to monitor

6. **Risk Summary Dashboard**
   - Overall risk profile (number of High/Medium/Low risks)
   - Trends (increasing or decreasing risk)
   - Recommended actions

Use this scoring framework:
- **Low × Low = 1** (Monitor)
- **Low × Medium = 2** (Monitor)
- **Medium × Low = 2** (Monitor)
- **Low × High = 3** (Plan mitigation)
- **Medium × Medium = 4** (Plan mitigation)
- **High × Low = 3** (Plan mitigation)
- **Medium × High = 6** (Active mitigation required)
- **High × Medium = 6** (Active mitigation required)
- **High × High = 9** (Critical - immediate action)
```

## Example Usage

### Input

```
Analyze project risks for Mobile App Redesign Launch over the Next 60 days (to May 1 launch) timeframe.

**Context**: We're redesigning our mobile app (iOS and Android) with new UX, improved performance, and new payment features. Launch date is May 1, 2026. Team of 5 engineers, 1 designer, 1 QA. This is a critical revenue driver - app generates 40% of company revenue. First major app update in 18 months.

**Known Risks and Concerns**:
- Designer taking vacation April 10-17 (1 week before launch)
- Never integrated this payment processor before
- App store review times unpredictable (1-7 days typical)
- Legacy backend APIs sometimes slow (200-500ms response times)
- Small QA team (1 person) for testing both platforms
- No beta testing program currently in place
- Competitive app launching similar features in April
- Push notification infrastructure untested at scale

**Constraints**: 
- Fixed launch date (May 1) - tied to marketing campaign ($50K spent)
- Budget: $250K (80% already spent)
- Cannot add team members at this stage
- Must maintain backward compatibility with current app version

Please provide a comprehensive risk assessment with:
[rest of prompt as above]
```

### Expected Output

```
# Risk Assessment: Mobile App Redesign Launch
**Timeframe**: Next 60 days (March 17 - May 1, 2026)  
**Overall Risk Level**: 🔴 **HIGH** - Multiple critical risks require immediate attention

---

## 1. Risk Identification

### Technical Risks (4)
- T1: Untested payment processor integration
- T2: Legacy API performance issues (200-500ms delays)
- T3: Push notification scalability unknown
- T4: Backward compatibility with current app version

### Resource Risks (2)
- R1: Single designer unavailable during critical pre-launch week
- R2: Single QA resource for dual-platform testing

### Schedule Risks (3)
- S1: Unpredictable app store review times (1-7 days)
- S2: No beta testing buffer to catch issues pre-launch
- S3: Fixed May 1 deadline tied to marketing spend

### External Risks (1)
- E1: Competitor launching similar features in April

### Business Risks (1)
- B1: App generates 40% of revenue - launch issues could impact revenue

**Additional Risks Identified**:
- T5: Rollback plan complexity if critical bugs found post-launch
- R3: Team burnout risk with intense 60-day sprint
- S4: Marketing coordination - feature readiness vs. campaign timing

---

## 2. Risk Analysis

| ID | Risk | Category | Likelihood | Impact | Score | Timing |
|----|------|----------|------------|--------|-------|--------|
| **T1** | Payment integration untested | Technical | **HIGH** | **HIGH** | **9** 🔴 | Weeks 6-8 |
| **S3** | Fixed deadline with no buffer | Schedule | **MEDIUM** | **HIGH** | **6** 🟡 | May 1 |
| **B1** | Revenue impact from failures | Business | **MEDIUM** | **HIGH** | **6** 🟡 | Post-launch |
| **S1** | App store review delays | Schedule | **MEDIUM** | **MEDIUM** | **4** 🟡 | Week 7 |
| **R2** | Single QA bottleneck | Resource | **MEDIUM** | **MEDIUM** | **4** 🟡 | Weeks 5-8 |
| **T2** | API performance issues | Technical | **MEDIUM** | **MEDIUM** | **4** 🟡 | Post-launch |
| **T3** | Push notification scaling | Technical | **LOW** | **HIGH** | **3** 🟢 | Post-launch |
| **E1** | Competitor feature launch | External | **HIGH** | **LOW** | **3** 🟢 | April |
| **R1** | Designer vacation timing | Resource | **HIGH** | **LOW** | **3** 🟢 | Week 4 |
| **S2** | No beta testing program | Schedule | **MEDIUM** | **LOW** | **2** 🟢 | Week 6 |

---

## 3. Top 5 Critical Risks

### 🔴 **CRITICAL PRIORITY**

**#1: Payment Processor Integration (Score: 9)**  
First-time integration with new payment system creates high risk of integration bugs, edge cases, and compliance issues surfacing late.

**#2: Fixed Deadline / No Buffer (Score: 6)**  
May 1 deadline is immovable due to $50K marketing campaign, but no schedule buffer for unexpected issues.

**#3: Revenue Impact from Launch Issues (Score: 6)**  
App drives 40% of company revenue. Serious bugs could impact revenue immediately and damage user trust.

### 🟡 **HIGH PRIORITY**

**#4: App Store Review Timing (Score: 4)**  
Historical 1-7 day review window creates uncertainty. If rejected, resubmission could miss May 1.

**#5: Single QA Resource (Score: 4)**  
One QA engineer testing two platforms plus payment flows is a bottleneck that could miss critical bugs.

---

## 4. Mitigation Strategies

### #1: Payment Processor Integration 🔴

**Prevention**:
- Start integration testing THIS WEEK (don't wait)
- Create comprehensive test plan covering all payment scenarios
- Engage payment processor's support team for integration guidance
- Set up staging environment that mirrors production

**Mitigation**:
- Plan for 2 weeks of payment testing (not 1 week)
- Have backend engineer dedicated to payment integration support
- Document all edge cases and error scenarios

**Contingency**:
- **Soft launch option**: Launch app without payment features if critical bugs found
- Prepare communication: "Payment features rolling out in phases"
- Have rollback plan to previous payment system

**Owner**: Lead Backend Engineer + PM

**Early Warning Indicators**:
- Integration tests failing after 1 week
- Payment processor support unresponsive
- Discovery of undocumented API behaviors
- Compliance/PCI concerns surfacing

---

### #2: Fixed Deadline / No Buffer 🔴

**Prevention**:
- Build submission ready by April 23 (8-day buffer instead of waiting until April 28)
- Front-load testing to weeks instead of pre-launch rush
- Create daily go/no-go checkpoint meetings starting April 15

**Mitigation**:
- Negotiate with marketing: Soft launch vs. hard deadline
- Prepare phased rollout: Launch to 10% users on May 1, scale to 100% over 1 week
- Have feature flags for all new features (can disable if bugs found)

**Contingency**:
- **Plan B**: Delay marketing campaign by 1 week ($50K sunk cost is fallacy - worse to launch broken app)
- **Plan C**: Launch iOS only on May 1, Android week later if needed

**Owner**: PM + Marketing Lead

**Early Warning Indicators**:
- Still finding major bugs by April 20
- App store submission delayed past April 23
- QA completion tracking behind schedule

---

### #3: Revenue Impact 🔴

**Prevention**:
- Implement robust monitoring and alerting pre-launch
- Staged rollout: 10% → 25% → 50% → 100% over 1 week
- Maintain old app version as backup for 30 days

**Mitigation**:
- Feature flags for all new features (instant disable capability)
- 24/7 on-call rotation during launch week
- Clear rollback procedure documented and tested

**Contingency**:
- Instant rollback to previous app version if critical issues
- Communication plan for customers if rollback needed
- Revenue projection adjustment if launch delayed

**Owner**: Engineering Lead + CFO (revenue monitoring)

---

### #4: App Store Review Timing 🟡

**Prevention**:
- Submit beta builds to Apple TestFlight NOW to test review process
- Ensure app meets all App Store guidelines (compliance review this week)
- Plan submission for April 23 (8-day buffer before May 1)

**Mitigation**:
- Have iOS developer on standby during review period for quick fixes
- Prepare expedited review request justification (if available)

**Contingency**:
- If rejected with minor issues: 24-hour turnaround on fixes
- If rejected with major issues: Activate Plan B (delay launch)

**Owner**: iOS Lead Engineer

---

### #5: Single QA Resource 🟡

**Prevention**:
- Developers write comprehensive automated tests (unit + integration)
- Implement test automation for payment flows THIS WEEK
- Engineers do cross-platform testing (iOS eng tests Android, vice versa)

**Mitigation**:
- Bring in external QA contractor for final 2 weeks (cost: ~$5K)
- Prioritize test coverage: Payment > Performance > Edge features
- Recruit beta testers from friendly customers (25-50 users)

**Contingency**:
- If critical bugs emerge post-launch, pause rollout at 10% until resolved

**Owner**: QA Engineer + Engineering Lead

---

## 5. Early Warning Indicators

Monitor these signals weekly:

| Indicator | Green | Yellow | Red |
|-----------|-------|--------|-----|
| **Payment Integration** | Tests passing | Some edge cases failing | Integration blocked |
| **App Store Prep** | Compliant | Minor issues found | Major violations |
| **QA Coverage** | >80% test coverage | 60-80% coverage | <60% coverage |
| **Bug Count** | <5 open P0/P1 bugs | 5-10 P0/P1 bugs | >10 P0/P1 bugs |
| **Schedule** | Ahead/on time | 1-2 days behind | >3 days behind |

**Escalate immediately if Yellow indicators don't improve within 3 days.**

---

## 6. Risk Summary Dashboard

### Risk Profile
- 🔴 **Critical (Score 9)**: 1 risk
- 🟡 **High (Score 4-6)**: 5 risks
- 🟢 **Medium (Score 2-3)**: 4 risks
- **Total Risks**: 10 identified

### Risk Trends
- **Increasing Risks**: Payment integration risk growing (no progress yet)
- **Decreasing Risks**: None currently
- **New Risks**: Competitor launch (discovered this week)

### Overall Assessment
**This project has HIGH RISK** with one critical risk (payment integration) and multiple compounding medium risks. The fixed deadline with no buffer amplifies all other risks.

---

## Recommended Actions (Next 7 Days)

**IMMEDIATE (This Week)**:
1. ✅ Start payment integration testing (highest priority)
2. ✅ Submit TestFlight build to test Apple review process
3. ✅ Engage external QA contractor for final 2 weeks
4. ✅ Front-load designer work before vacation (April 10-17)
5. ✅ Set up feature flags for all new features

**WEEK 2-3**:
6. ✅ Recruit 25-50 beta testers from friendly customers
7. ✅ Complete payment integration testing
8. ✅ Performance test legacy APIs under load
9. ✅ Document and test rollback procedures

**ONGOING**:
10. ✅ Daily risk review starting April 10
11. ✅ Weekly stakeholder communication on risk status
12. ✅ Maintain mitigation plan updates

---

**Next Risk Review**: March 24, 2026 (weekly cadence until launch)
```

## Customization Tips

### Risk Frameworks

**Standard 3x3 Matrix** (used above):
- Likelihood: Low (1) / Medium (2) / High (3)
- Impact: Low (1) / Medium (2) / High (3)
- Score: 1-9

**5x5 Matrix** (more granular):
- Likelihood: Very Low (1) / Low (2) / Medium (3) / High (4) / Very High (5)
- Impact: Negligible (1) / Minor (2) / Moderate (3) / Major (4) / Severe (5)
- Score: 1-25

**Custom Scoring** (add to prompt):
"Use our company risk framework: [describe framework]"

### Risk Categories

Adjust categories based on your domain:
- **Software**: Technical, Security, Data, Integration, Performance
- **Hardware**: Supply Chain, Manufacturing, Quality, Regulatory
- **Marketing**: Brand, Channel, Competition, Market, Regulatory
- **Financial**: Market, Credit, Operational, Liquidity, Compliance

### Different Time Horizons

- **Immediate (1-2 weeks)**: Focus on blockers and critical path items
- **Short-term (1-3 months)**: Sprint and release planning
- **Long-term (3-12 months)**: Strategic and organizational risks
- **Ongoing**: Continuous risk monitoring and updates

## Platform Notes

**ChatGPT**: GPT-4 excellent at identifying non-obvious risks you might have missed. Good at nuanced mitigation strategy suggestions.

**Claude**: Superior at risk categorization and structured analysis. Particularly good at identifying cascading risks.

**Copilot**: Best when project risks are documented in workspace files (previous risk registers, project docs).

**General AI**: Works on most platforms, but sophisticated risk analysis benefits from advanced models.

## Related Prompts

- [Issue Escalation Helper](issue-escalation.md) - Communicate risks to stakeholders
- [Weekly Status Report](../status-reporting/weekly-status.md) - Include risk status in updates
- [Sprint Planning Helper](../planning/sprint-planning.md) - Factor risks into planning
- [Executive Summary Creator](../status-reporting/executive-summary.md) - Summarize risks for leadership

---

**Pro Tip**: Conduct risk assessments at regular intervals (sprint start, monthly, pre-milestone) and track how risks evolve over time. Create a risk register document and update it continuously!
