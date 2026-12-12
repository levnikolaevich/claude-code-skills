---
name: ln-22-current-architecture-documenter
description: "Documents current architecture from implementation evidence; does not propose a target or audit fitness."
---

# Current Architecture Documenter

**Goal:** Produce a trustworthy snapshot of the architecture implemented in the checked-out repository. Document what exists and how it behaves; do not score it, prescribe a target architecture, repair code, or turn intended diagrams into facts.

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
| Snapshot identity and worktree state | Git status, branch, remote, and HEAD | Record the supplied snapshot as `UNVERIFIED` |
| Structure and configuration | Native listing, search, manifests, and direct file reads | Narrow manual inspection |
| Symbols, dependencies, and consumers | Language intelligence or resolved dependency tooling | Search definitions, registrations, imports, and callers |
| Runtime and deployment topology | Entrypoints, IaC, containers, CI, configuration, and runtime evidence | Mark deployment relationships `UNKNOWN` |
| Document mutation | Minimal patch to the approved architecture document | Return `BLOCKED` if no writable path is authorized |

Prefer local evidence over remote repository state. A path, diagram, or naming convention is a lead until executable wiring or an authoritative contract confirms it.

## Artifact Rules

- Reuse a clear current-state architecture document; otherwise use `docs/architecture/current-state.md`.
- Anchor the document to remote, branch, HEAD, worktree state, and observation date.
- Cite material claims with file paths, symbols, commands, or configuration keys.
- Label claims `OBSERVED`, `DOCUMENTED`, `INFERRED`, or `UNKNOWN`.
- Separate actual structure from intended target design and from audit findings.
- Map the declared system scope at a coarse level first, then deepen only what explains its critical behavior; do not expand a bounded request into a repository-wide inventory.
- Prefer responsibility-oriented descriptions over exhaustive file inventories.
- Record the evidence cutoff so readers can distinguish uninspected scope from genuine absence.
- Keep volatile counts or inventories only when they affect architectural understanding.

## Checklist

### 1. Establish the Documentation Contract

- [ ] Resolve repository scope, intended readers, approved destination, required depth, and language.
- [ ] Read repository instructions and record snapshot identity plus dirty-worktree limitations.
- [ ] Search for existing current-state, baseline, target-design, decision, diagram, and deployment artifacts.
- [ ] Reuse an unambiguous current-state document or select the default path without duplicating project knowledge.
- [ ] Keep the run read-only except for the approved architecture document.

### 2. Map the System Breadth

- [ ] Identify languages, frameworks, package roots, generated surfaces, and canonical build or run commands from manifests and CI.
- [ ] Identify users, external systems, entrypoints, applications, services, processes, workers, scheduled jobs, and deployment units.
- [ ] Map major domains or modules, responsibilities, ownership, and dependency direction.
- [ ] Map data stores, caches, queues, files, external APIs, schemas, and systems of record.
- [ ] Record public interfaces, runtime discovery, registration, configuration composition, and environment boundaries.
- [ ] Record build, deploy, scale, and failure boundaries without inferring independence from directory names.

### 3. Trace Critical Behavior

- [ ] Select representative critical flows based on business importance and architectural reach.
- [ ] Trace each flow from actor or trigger through entrypoint, runtime coordination, domain behavior, persistence or integration, and observable outcome.
- [ ] Record synchronous and asynchronous hops, transaction ownership, consistency, retry, timeout, idempotency, and error propagation where evidenced.
- [ ] Describe deployment, startup, shutdown, health, observability, and recovery paths visible from repository evidence.
- [ ] Deepen only subsystems whose complexity or uncertainty affects architectural understanding; keep ordinary implementation detail out of the architecture document.

### 4. Write the Current-State Artifact

- [ ] Write snapshot identity, system context, component inventory, responsibilities, dependency and data flow, runtime topology, critical flows, deployment, ownership, and evidence index.
- [ ] Include the minimum useful diagrams inline or link existing diagram artifacts by path.
- [ ] Distinguish observed implementation from documented intent and explicitly list drift or contradictions without assigning severity.
- [ ] Mark remote-only, runtime-only, organizational, or production facts `UNKNOWN` unless supplied authoritative evidence establishes them; distinguish declared deployment configuration from observed live topology.
- [ ] Preserve sourced manually maintained context with its evidence status; document contradictions and label unsupported historical claims instead of inheriting them as observed facts.

### 5. Verify and Report

- [ ] Verify every citation against inspected snapshot evidence and remove unsupported claims; reopen sources only if they changed or the prior inspection did not establish the claim.
- [ ] Confirm the map explains how critical behavior is discovered, executed, persisted, and deployed.
- [ ] Confirm abstraction levels are not mixed and names remain consistent across prose and diagrams.
- [ ] Bind the current-state account to the inspected revision and relevant dirty/configuration state; identify changes that would make a documented boundary stale.
- [ ] Use `READY` when the snapshot is evidence-backed and useful; use `INCOMPLETE` when material topology remains unknown; use `BLOCKED` when repository identity, scope, or destination cannot be established safely.

## Self-Check

- [ ] **Reconcile before returning.** Resolve all `PENDING`. Check coverage, contradictions, scope, cleanup and verdict/approval rules for every gap. Correct the report or authorized work. Reuse evidence matching revision, dirty changes, configuration, environment and observation window. Repeat only affected checks for changes, failures or unresolved evidence.

## Output Contract

Use the user's language and these labels in order. State each fact once in plain, consistent terms. Prefer active sentences under 20 words, one fact each. For small tasks use one line per field. Link artifacts and omit empty tables.

1. **Result:** Exact skill verdict first, then supported outcome.
2. **Scope:** Coverage, exclusions, baseline and material assumptions.
3. **Evidence:** Skill-specific fields below. Separate facts, inferences and unverified claims.
4. **Verification:** Checks, results, missing evidence and applicable cleanup/external state.
5. **Completion:** `Checklist: X/Y complete` (count only `PROVEN` and `CLEARED`). `Incomplete: None` or each `UNPROVEN` reason, impact and next action. Include residual risks and required decisions.

**Skill-specific evidence:** Artifact path and snapshot identity (remote, branch, HEAD, worktree, date); mapped context, modules, runtime/deployment, data/interfaces, ownership, and critical flows. Identify changed sections/diagrams and claims or areas needing runtime, organizational, or external confirmation with status, inspected evidence, and exact next action.
