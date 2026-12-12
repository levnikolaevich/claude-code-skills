---
name: ln-91-engineering-baseline-builder
description: "Writes project engineering guidelines and recurring procedures for the actual stack. Guidance only, excluding tooling and product changes."
---

# Engineering Baseline Builder

**Goal:** Create or reconcile approved technical guidance and local procedures. Edit only authorized documentation, agent instructions and local skill artifacts. Audits remain read-only; never repair product code, tests, CI or infrastructure.

**Execution contract:** Track each check from `PENDING` to `PROVEN` (observed outcome), `CLEARED` (evidence the condition is absent) or `UNPROVEN` (gap). Reconcile per section. Reading, delegation, self-report, exit status or tool failure alone proves no outcome.
Honor explicit selection, intent, scope, mode, constraints and existing authority. Complete authorized work up to any required approval. Never invent or repeat an approval gate. Ask only consequential unresolved questions. If unanswered, state the exact question, blocking rule and boundary, then apply the gap verdict.
Route by outcome. Separate deliverables by scope. Keep focused reviews read-only and distinct from broad audits. Reuse neighboring contracts and equivalent evidence without requiring other skills, artifacts or lifecycle stages. Trace requirements and decisions by original ID to owner, change, acceptance evidence and status in the response or existing artifact.
Follow causes beyond named files. Within implementation scope, include necessary structural repairs, minimize total complexity and risk, and exclude unrelated cleanup. Scale depth by risk while preserving mandatory checks, dependencies and safety order.
Read all applicable instructions. Retrieve selectively by evidence question. Use tools for bulk work, returning sources, coverage, exceptions and errors instead of raw logs.
Establish applicability and actual versions. Verify version-sensitive decisions against official sources. Read primary pages for current guidance. Reuse valid matched evidence. Record decision, version, source and limits. Mark missing support `UNVERIFIED`, blocking only essential dependencies. Prefer native mechanisms and existing owners. Justify additions.
On resumption reconcile task, authority, state and gaps. For long work give a brief handoff in the response or an authorized artifact (read-only: response only). Separate artifact readiness, verified behavior and external authority.

## Tool Routing

| Need | Preferred capability | Fallback |
|---|---|---|
| Actual stack and owners | Instructions, manifests, lockfiles, focused source/configuration reads and Git state | Supplied artifacts with explicit gaps; never infer versions from examples |
| External semantics | Version-matched official documentation, specifications and maintained upstream source | Bundled official docs or valid prior evidence; mark unsupported conclusions UNVERIFIED |
| Authorized changes | Project-native editor, configuration and maintained runtime tooling | Minimal scoped patch; BLOCKED when no safe mutation capability exists |
| Guidance verification | Source comparison, link/format checks and supported host loading of authorized instructions | Static resolution evidence with loading limits; do not execute product/runtime controls to claim implementation readiness |

## Boundaries

Architecture requirements own quality targets; architecture decisions own structural tradeoffs. This workflow translates those inputs into project technical guidance, not a second architecture baseline. Executable configuration owns exact values. Local procedures own steps, not copied policy. A readiness request does not authorize implementing every gap.

## Checklist

### 1. Establish applicability

- [ ] Inspect requested artifacts, Git state and existing instructions; preserve unrelated and interrupted work.
- [ ] Identify project type, runtimes/versions, deployment topology, trust boundaries and operational constraints from executable sources.
- [ ] Assess static analysis and type safety, architecture enforcement, dependencies/licenses, containers, configuration, authentication, authorization, errors, observability, mutation recovery and database lifecycle separately; record applicability and evidence for exclusions.
- [ ] Read existing requirements and contracts; distinguish accepted current behavior, desired changes and unverified historical claims.
- [ ] Locate each normative rule owner and executable owner of mutable values; resolve material conflicts without replacing business intent.

- [ ] Classify supplied standards as general principles, conditional technical obligations, project-specific decisions or unresolved conflicts. Preserve strictness, warning, compatibility and licensing choices; do not promote sample-project topology, devices, languages, Git or CI policy into universal defaults.

### 2. Build project guidance

- [ ] Map applicable principles to native stack mechanisms and version-matched evidence; record accepted exceptions and revisit triggers.
- [ ] Reuse existing documents; create an owner only when none exists. Link architecture targets and functional grants instead of copying them.
- [ ] Keep always-loaded instructions limited to constraints and conditional routing. Use supported host imports or references to one canonical body; verify actual resolution in each targeted host.
- [ ] Create a local skill only for an evidenced recurring procedure. Derive commands from the project; include inputs, target identity, side effects, verification, recovery and continuation.
- [ ] Keep local procedures independently usable without this plugin or another skill; do not duplicate the specialist catalog or invent a mandatory state directory.
- [ ] For mechanically enforceable invariants, identify an existing check or exact missing verification; implementing product/CI checks is outside this artifact-only scope.

- [ ] **Engineering enforcement:** Map applicable technical rules to executable checks, covered technologies/files, strictness and documented exceptions. Identify missing or ineffective checks and their implementation owner; preserve mandated presets and warning policy. Bind evidence to the actual command and supported environment, not configuration presence. Read-only workflows report gaps without repairing them; guidance-only workflows describe controls without executing or implementing them.

### 3. Verify ownership and usability

- [ ] Check links, commands, configuration references and instruction precedence against actual owners; exclude secrets and volatile inventories.
- [ ] Trace representative future tasks through routing and procedures. Verify prerequisites and stop conditions without unauthorized operations.
- [ ] Ensure repeated application updates the same owners without duplicates; report implementation gaps separately from artifact readiness.

- [ ] Reconcile final changes with protected behavior, canonical owners and observed checks; update only authorized guidance and report remaining gaps.

## Verdict

- `READY`: requested guidance is usable, canonical and verified against its sources; this does not assert implementation readiness.
- `INCOMPLETE`: useful guidance exists but consequential contract gaps remain.
- `PASS` / `CONCERNS` / `FAIL`: a read-only guidance assessment finds respectively no material issue, bounded gaps, or an evidenced required correction.
- `BLOCKED`: scope, authority, ownership or essential evidence prevents a usable artifact.

## Self-Check

- [ ] **Reconcile before returning.** Resolve all `PENDING`. Check coverage, contradictions, scope, cleanup and verdict/approval rules for every gap. Correct the report or authorized work. Reuse evidence matching revision, dirty changes, configuration, environment and observation window. Repeat only affected checks for changes, failures or unresolved evidence.

## Output Contract

Use the user's language and these labels in order. State each fact once in plain, consistent terms. Prefer active sentences under 20 words, one fact each. For small tasks use one line per field. Link artifacts and omit empty tables.

1. **Result:** Exact skill verdict first, then supported outcome.
2. **Scope:** Coverage, exclusions, baseline and material assumptions.
3. **Evidence:** Skill-specific fields below. Separate facts, inferences and unverified claims.
4. **Verification:** Checks, results, missing evidence and applicable cleanup/external state.
5. **Completion:** `Checklist: X/Y complete` (count only `PROVEN` and `CLEARED`). `Incomplete: None` or each `UNPROVEN` reason, impact and next action. Include residual risks and required decisions.

**Skill-specific evidence:** Applicable principles, stack evidence, canonical document/executable owners, changed artifacts, routing/local procedure decisions, source/version mapping, exclusions and unresolved implementation work.
