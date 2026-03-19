# Changelog

All notable changes to PM Forge Prompts will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [0.1.0] - 2026-03-17

### 🎉 Initial Release

First public release of PM Forge Prompts - A curated library of AI prompts for Product, Project, and Program Managers.

### Added

#### Documentation
- Main README with library overview and quick start guide
- CONTRIBUTING.md with prompt quality standards and submission guidelines
- LICENSE (MIT)
- .gitignore for documentation projects

#### Folder Structure
- `/templates` - Copy-paste prompt templates organized by PM activity
- `/agents` - AI agent configuration files for deeper integration
- `/examples` - Real-world usage examples
- `/integrations` - Tool-specific integration examples (planned)

#### Prompt Categories (8 total)
- **Status & Reporting**: Daily standups, weekly updates, executive summaries
- **Risk Management**: Risk assessment, issue tracking, mitigation planning
- **Stakeholder Communication**: Updates, meeting prep, alignment
- **Planning & Estimation**: Sprint planning, estimation, capacity planning
- **Retrospectives**: Team retros, lessons learned, continuous improvement
- **Roadmap & Strategy**: Milestone tracking, strategic planning
- **Team Collaboration**: Meeting facilitation, decision-making, action tracking
- **Documentation**: Knowledge management, documentation generation

#### Initial Prompt Library (12 prompts)

**Status & Reporting** (3)
- Daily Standup Generator - Synthesize team updates into actionable summaries
- Weekly Status Report - Compile comprehensive weekly project status
- Executive Summary Creator - Generate executive-level project briefs

**Risk Management** (2)
- Risk Assessment Analyzer - Evaluate and prioritize project risks
- Issue Escalation Helper - Structure and communicate project issues

**Stakeholder Communication** (2)
- Stakeholder Update Composer - Create tailored updates for different audiences
- Meeting Prep Assistant - Prepare agendas and briefing materials

**Planning** (2)
- Sprint Planning Helper - Facilitate sprint planning sessions
- Story Breakdown Assistant - Break down epics into implementable stories

**Retrospectives** (1)
- Sprint Retrospective Facilitator - Structure and guide team retrospectives

**Team Collaboration** (2)
- Action Item Tracker - Extract and organize action items from meetings
- Decision Log Creator - Document key decisions with context

#### Agent Configurations (2)
- PM Assistant Agent (GitHub Copilot) - General purpose PM helper
- Status Reporter Agent (Custom) - Automated status reporting

### Platform Support
- ChatGPT (GPT-4 recommended)
- Claude (all versions)
- GitHub Copilot
- Platform-agnostic (generic prompts)

### Methodology Support
- Agile/Scrum
- Kanban
- Waterfall
- Hybrid/Flexible approaches

---

## [Unreleased]

### Planned for 0.2.0
- Additional prompts for roadmap and documentation categories
- Integration examples for Jira, Asana, Linear
- Video tutorials and usage examples
- Community-contributed prompts
- Multi-language support (starting with Spanish, French)

---

## Release Notes Format

### Types of Changes
- **Added**: New features, prompts, or capabilities
- **Changed**: Updates to existing prompts or documentation
- **Deprecated**: Features/prompts that will be removed in future versions
- **Removed**: Deleted features or prompts
- **Fixed**: Bug fixes or corrections
- **Security**: Security-related changes

---

**Note**: Version numbers follow [Semantic Versioning](https://semver.org/):
- MAJOR version for incompatible changes to prompt structure
- MINOR version for new prompts or categories
- PATCH version for bug fixes and minor improvements
