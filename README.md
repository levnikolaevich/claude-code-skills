# Claude-Codex Skills

Plan a feature, fix a bug or review a release with a workflow that defines what the agent may change and how to verify the result. Install only the plugins you need. Each skill works on its own in Claude Code and Codex.

[Project page](https://levnikolaevich.com/projects/claude-code-skills) · [Install](#install) · [Full catalog](#lifecycle-and-plugins)

## Choose a route

Choose the plugin by the result you want. For everyday development, start with Implementation. Add Quality Assurance for independent reviews or Engineering Foundation for shared technical controls.

| Your task | Plugin | Result |
|---|---|---|
| Is this idea worth building? | `product-discovery-suite` | Opportunity assessment, requirements, or interaction design. |
| How should this system change? | `architecture-suite` | System map, design decision, or migration plan. |
| Is this plan ready to implement? | `delivery-planning-suite` | Reviewed plan, ordered work, and test strategy. |
| Fix a bug, upgrade a dependency or enforce a code rule. | `implementation-suite` | Scoped change with verification and remaining gaps. |
| What could go wrong with this delivery or codebase? | `quality-assurance-suite` | Evidence-backed findings or scoped acceptance tests. |
| Get this change published or deployed. | `delivery-suite` | Authorized publication or deployment, verified at its destination. |
| Why did this fail, or did the feature help? | `operations-suite` | Incident diagnosis or product outcome assessment. |
| Can I trust the instructions in this skill? | `skill-maintenance-suite` | Skill boundaries, consistency, and distribution review. |
| Prepare Docker containers, configuration, access control or recovery. | `engineering-foundation-suite` | Native technical contracts and verified changes. |

## Install

Add the marketplace once. Replace `implementation-suite` in the install command with any [plugin ID](#choose-a-route).

### Claude Code

```sh
claude plugin marketplace add levnikolaevich/claude-code-skills
claude plugin install implementation-suite@levnikolaevich-skills-marketplace
```

For this checkout only, append `--scope local` to the install command. Follow the reload prompt or start a new session.

### Codex

```sh
codex plugin marketplace add levnikolaevich/claude-code-skills
codex plugin add implementation-suite@levnikolaevich-skills-marketplace
```

Start a new session after installing. Use `codex plugin list` or `claude plugin list` to check the plugin, then confirm the skill appears in the session.

### Try a task

Ask naturally, for example “Fix the discount calculation and preserve the rounding rules.” To choose the skill explicitly, prefix that request with the command for your client.

| Claude Code | Codex |
|---|---|
| `/implementation-suite:ln-41-surgical-change-implementer` | `$ln-41-surgical-change-implementer` |

[Personal defaults](templates/user-instructions/README.md) are optional. Installing plugins leaves your global instructions unchanged.

## Lifecycle and plugins

<!-- catalog:start -->
### Product Discovery Suite

Assess demand, write requirements and design user flows before implementation.

| Index | Skill | Purpose |
|---:|---|---|
| 11 | [Opportunity Evaluator](plugins/product-discovery-suite/skills/ln-11-opportunity-evaluator/SKILL.md) | Evaluates new product opportunities through demand, channels and economics before committing to build. |
| 12 | [Product Requirements Builder](plugins/product-discovery-suite/skills/ln-12-product-requirements-builder/SKILL.md) | Defines product requirements, business rules and acceptance criteria for a committed intent; edits product docs only. |
| 13 | [Interaction Design Builder](plugins/product-discovery-suite/skills/ln-13-interaction-design-builder/SKILL.md) | Designs user flows, interaction states and mockups for a defined product scope; does not implement UI code. |

### Architecture Suite

Map the current system, compare designs, record decisions and plan safe migrations.

| Index | Skill | Purpose |
|---:|---|---|
| 21 | [System Design Baseline Builder](plugins/architecture-suite/skills/ln-21-system-design-baseline-builder/SKILL.md) | Defines measurable architecture drivers and constraints before system design; edits architecture docs only. |
| 22 | [Current Architecture Documenter](plugins/architecture-suite/skills/ln-22-current-architecture-documenter/SKILL.md) | Documents current architecture from implementation evidence; does not propose a target or audit fitness. |
| 23 | [System Design Proposal Builder](plugins/architecture-suite/skills/ln-23-system-design-proposal-builder/SKILL.md) | Designs target system boundaries, contracts and tradeoffs from requirements; does not plan tasks or implement. |
| 24 | [Architecture Decision Recorder](plugins/architecture-suite/skills/ln-24-architecture-decision-recorder/SKILL.md) | Records one architecture decision with alternatives, consequences and status; does not design the whole system. |
| 25 | [Architecture Diagram Builder](plugins/architecture-suite/skills/ln-25-architecture-diagram-builder/SKILL.md) | Creates evidence-backed current or target architecture diagrams; not UI design. |
| 26 | [Architecture Migration Planner](plugins/architecture-suite/skills/ln-26-architecture-migration-planner/SKILL.md) | Plans architecture migrations with compatibility, data safety, rollout and recovery; does not execute them. |

### Delivery Planning Suite

Sequence delivery, design a risk-based test strategy or review an implementation plan without editing files.

| Index | Skill | Purpose |
|---:|---|---|
| 31 | [Delivery Plan Builder](plugins/delivery-planning-suite/skills/ln-31-delivery-plan-builder/SKILL.md) | Builds dependency-ordered delivery plans from requirements and repository evidence; read-only. |
| 32 | [Test Strategy Planner](plugins/delivery-planning-suite/skills/ln-32-test-strategy-planner/SKILL.md) | Plans risk-based test portfolios and acceptance evidence; does not write or execute tests. |
| 33 | [Plan Reviewer](plugins/delivery-planning-suite/skills/ln-33-plan-reviewer/SKILL.md) | Reviews a proposed implementation plan for missing decisions, infeasible steps and untested risks. Read-only, before coding. |

### Implementation Suite

Fix bugs, implement features, upgrade dependencies, optimize performance and enforce quality checks.

| Index | Skill | Purpose |
|---:|---|---|
| 41 | [Surgical Change Implementer](plugins/implementation-suite/skills/ln-41-surgical-change-implementer/SKILL.md) | Implements a scoped feature or bug fix under existing project rules. Excludes upgrades, performance tuning and new cross-cutting policies. |
| 42 | [Dependency Upgrader](plugins/implementation-suite/skills/ln-42-dependency-upgrader/SKILL.md) | Upgrades dependencies in reversible batches with version-specific compatibility and regression checks. |
| 43 | [Code Modernizer](plugins/implementation-suite/skills/ln-43-code-modernizer/SKILL.md) | Modernizes a bounded capability to reduce demonstrated maintenance cost; not routine upgrades or performance tuning. |
| 44 | [Performance Optimizer](plugins/implementation-suite/skills/ln-44-performance-optimizer/SKILL.md) | Profiles and improves a measured performance bottleneck; retains only verified improvements. |
| 45 | [Benchmark Comparator](plugins/implementation-suite/skills/ln-45-benchmark-comparator/SKILL.md) | Compares tools or implementations through controlled benchmarks and independent correctness checks. |
| 46 | [Quality Gate Engineer](plugins/implementation-suite/skills/ln-46-quality-gate-engineer/SKILL.md) | Sets up or reviews lint, type and architecture checks in project commands. Excludes product fixes and deployment pipelines. |

### Quality Assurance Suite

Review changes, audit code, data access, architecture or documentation, and build acceptance tests.

| Index | Skill | Purpose |
|---:|---|---|
| 51 | [Acceptance Test Builder](plugins/quality-assurance-suite/skills/ln-51-acceptance-test-builder/SKILL.md) | Builds, updates or retires scoped acceptance tests and verifies execution; does not repair product code. |
| 52 | [Delivery Reviewer](plugins/quality-assurance-suite/skills/ln-52-delivery-reviewer/SKILL.md) | Reviews a completed change or diff for unmet requirements, regressions and release risk. Read-only, scoped to the change. |
| 53 | [Documentation Auditor](plugins/quality-assurance-suite/skills/ln-53-documentation-auditor/SKILL.md) | Audits documentation and comments for trust, coverage, consistency and freshness; read-only. |
| 54 | [Codebase Auditor](plugins/quality-assurance-suite/skills/ln-54-codebase-auditor/SKILL.md) | Audits cross-cutting codebase health, security and maintainability; not a single-change review or specialist audit. |
| 55 | [Test Suite Auditor](plugins/quality-assurance-suite/skills/ln-55-test-suite-auditor/SKILL.md) | Audits existing tests for risk coverage, reliable oracles and maintenance value; does not edit tests. |
| 56 | [Architecture Auditor](plugins/quality-assurance-suite/skills/ln-56-architecture-auditor/SKILL.md) | Audits implemented architecture boundaries, dependencies, ownership and state lifecycles; not target design or plan review. |
| 57 | [Persistence Auditor](plugins/quality-assurance-suite/skills/ln-57-persistence-auditor/SKILL.md) | Audits queries, transactions, consistency and persistence resource lifetimes; read-only. |

### Delivery Suite

Prepare and verify repository updates, tagged releases, deployment pipelines, rollouts and announcements.

| Index | Skill | Purpose |
|---:|---|---|
| 61 | [Repository Publisher](plugins/delivery-suite/skills/ln-61-repository-publisher/SKILL.md) | Commits, pushes and remotely verifies authorized repository changes; does not create releases. |
| 62 | [Release Publisher](plugins/delivery-suite/skills/ln-62-release-publisher/SKILL.md) | Prepares and publishes an explicitly requested tagged GitHub release; does not deploy applications. |
| 63 | [Deployment Engineer](plugins/delivery-suite/skills/ln-63-deployment-engineer/SKILL.md) | Prepares delivery pipelines and remote infrastructure. Deploys only with authorization. Excludes local packaging and standalone code checks. |
| 64 | [Community Announcer](plugins/delivery-suite/skills/ln-64-community-announcer/SKILL.md) | Drafts or publishes authorized, fact-checked GitHub Discussions announcements; does not create releases. |

### Operations Suite

Investigate an incident or assess a feature’s impact from operational evidence without changing live systems.

| Index | Skill | Purpose |
|---:|---|---|
| 71 | [Operations Investigator](plugins/operations-suite/skills/ln-71-operations-investigator/SKILL.md) | Diagnoses incidents from operational evidence and proposes recovery; does not change live systems. |
| 72 | [Product Outcome Evaluator](plugins/operations-suite/skills/ln-72-product-outcome-evaluator/SKILL.md) | Evaluates observed product outcomes against a prior hypothesis; does not run experiments or change user treatment. |

### Skill Maintenance Suite

Review skill selection, instructions, context costs and packaging. Distinguish static findings from measured outcomes.

| Index | Skill | Purpose |
|---:|---|---|
| 81 | [Skill Reviewer](plugins/skill-maintenance-suite/skills/ln-81-skill-reviewer/SKILL.md) | Reviews agent skills for trigger accuracy, instruction value, context costs and packaging. Read-only. Excludes product code. |

### Engineering Foundation Suite

Configure containers, settings, authentication, permissions, error handling, diagnostics, recovery and database changes.

| Index | Skill | Purpose |
|---:|---|---|
| 91 | [Engineering Baseline Builder](plugins/engineering-foundation-suite/skills/ln-91-engineering-baseline-builder/SKILL.md) | Writes project engineering guidelines and recurring procedures for the actual stack. Guidance only, excluding tooling and product changes. |
| 92 | [Container Engineer](plugins/engineering-foundation-suite/skills/ln-92-container-engineer/SKILL.md) | Builds or reviews container images and local runtime packaging for reliable startup and shutdown. Excludes remote deployment. |
| 93 | [Configuration Engineer](plugins/engineering-foundation-suite/skills/ln-93-configuration-engineer/SKILL.md) | Establishes configuration ownership, validation, secret boundaries and environment isolation; not credential identity policy or live deployment. |
| 94 | [Authentication Engineer](plugins/engineering-foundation-suite/skills/ln-94-authentication-engineer/SKILL.md) | Implements or repairs identity verification and session or credential lifecycle; not operation permissions, resource access policy or a new identity provider by default. |
| 95 | [Resource Authorization Engineer](plugins/engineering-foundation-suite/skills/ln-95-resource-authorization-engineer/SKILL.md) | Implements permissions and tenant or owner scoped resource access while preserving approved grants; not authentication or role redesign. |
| 96 | [Error Handling Engineer](plugins/engineering-foundation-suite/skills/ln-96-error-handling-engineer/SKILL.md) | Implements error handling, cancellation and safe recovery messages. Excludes telemetry and retry coordination. |
| 97 | [Observability Engineer](plugins/engineering-foundation-suite/skills/ln-97-observability-engineer/SKILL.md) | Implements structured diagnostics, correlation and justified metrics or traces; not incident investigation or a mandatory telemetry platform. |
| 98 | [Mutation Reliability Engineer](plugins/engineering-foundation-suite/skills/ln-98-mutation-reliability-engineer/SKILL.md) | Implements atomic writes, idempotency and recovery after interrupted operations. Excludes schema migration and general job infrastructure. |
| 99 | [Database Lifecycle Engineer](plugins/engineering-foundation-suite/skills/ln-99-database-lifecycle-engineer/SKILL.md) | Prepares and verifies schema migrations, database roles and isolated recovery or test resources; not query tuning or runtime mutation orchestration. |
<!-- catalog:end -->

## Update an installed plugin

For a Git-backed marketplace, refresh the catalog, then update your plugin:

```text
claude plugin marketplace update levnikolaevich-skills-marketplace
claude plugin update implementation-suite@levnikolaevich-skills-marketplace

codex plugin marketplace upgrade levnikolaevich-skills-marketplace
codex plugin add implementation-suite@levnikolaevich-skills-marketplace
```

For a local-directory marketplace, update its checkout first, then refresh the installed plugin; Codex marketplace upgrade supports Git sources only. Follow Claude's reload/restart instruction and start a new Codex session. Source edits alone do not refresh the installed cache or an existing session.

## License

[MIT](LICENSE)
