---
name: ln-41-surgical-change-implementer
description: "Implements a scoped feature or bug fix under existing project rules. Excludes upgrades, performance tuning and new cross-cutting policies."
---

# Surgical Change Implementer

**Goal:** Deliver one approved product-code change through the smallest complete solution that satisfies the business outcome. Remove superseded code and avoid speculative abstraction, duplicate mechanisms, and custom infrastructure already provided by the repository or platform.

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
| Scope | Request, plan, repository instructions and Git diff | Bound assumptions. Stop for unresolved product choices |
| Ownership | Trace runtime, callers, schema and configuration | Search definitions and consumers directly |
| Reuse and external behavior | Local code, manifests, locks, installed APIs and official sources | Primary engineering evidence for tradeoffs, otherwise `UNVERIFIED` |
| Edits | Project editors, formatters, package managers and generators | Minimal manual patch preserving user work and generated ownership |
| Verification | Required project gates and runtime checks | Narrow reproduction with explicit gaps. Never waive a required gate |

Limit changes to the causal path and its consumers. Respect explicit file limits. External systems, persistent data, public contracts, UX and unrelated dirty files require explicit authority. Exclude incidental cleanup, redesign, upgrades and tuning.

## Workflow Boundary

A bounded product feature or defect stays in this workflow even when it touches logging, configuration or access checks. A request whose primary outcome is establishing a cross-cutting technical contract belongs to the corresponding foundation capability. Apply existing project contracts here; do not establish a competing policy or require another skill for an incidental change.

An approved durable audit-ledger feature is product implementation: consume its requirements for records, access, retention, integrity and failure behavior, and the operation's consistency contract. Operational logs do not substitute for these guarantees; unresolved policy is not permission to invent defaults.

## Core Rules

- Fix the owning cause once. Reject unsupported adapters, aliases, parallel paths and copied logic. Preserve project policies, architecture, public and security contracts, logging, errors and generated ownership.
- Reject an external package when its dependency, license, security, runtime, bundle, operational, or exit cost exceeds the custom behavior it removes.
- Preserve current user-visible behavior unless the task explicitly changes it. Report every new screen, message, or scenario; never alter an existing flow merely as a refactoring side effect.
- Protect correctness, security, data integrity, diagnosability, accessibility and required compatibility.

## Checklist

### 1. Establish the Change Contract

- [ ] Resolve the requested business outcome, affected users or operators, acceptance evidence, constraints, protected behavior, explicit non-goals, and approved mutation scope.
- [ ] Read applicable instructions, policies, decisions and the named task or plan. Track each requirement once through verification. For a single local fix, one inline requirement → owner → check → result entry suffices.
- [ ] Inspect Git status and the target files before editing; distinguish baseline defects and user-owned changes from work authorized by this task.
- [ ] Trace the actual runtime path from observable entrypoint through owning logic, state, persistence or integrations, and failure handling; do not infer ownership from filenames alone.
- [ ] Bound the inventory to affected contracts, callers, configuration, data, tests, documentation and operations. Stop expanding when ownership, consumer impact and verification are established.
- [ ] Identify decisions affecting product intent, UX, compatibility, data, dependencies, or external state. Use existing task authorization; ask only when a consequential choice is unresolved or would expand scope.
- [ ] Return `BLOCKED` when the business outcome, ownership boundary, safe edit scope, or essential verification cannot be established without inventing intent.

### 2. Choose the Smallest Complete Solution

Evaluate the options in order only until one satisfies the contract at acceptable lifecycle cost. A direct correction to an existing owner can finish at `REUSE_LOCAL`. Do not research hypothetical dependencies after that point.

- [ ] Before selecting an implementation mechanism, verify that current responsibility, state ownership and dependency direction fit the required behavior; reuse must not preserve a defective boundary.
- [ ] Test `NO_CHANGE` first. An existing solution may need only explanation. Documentation and configuration edits are changes under `DELETE_OR_CONFIGURE`.
- [ ] Test `DELETE_OR_CONFIGURE` for obsolete paths, defaults, redundant state, flags, registrations or settings.
- [ ] Test `REUSE_LOCAL` for an existing helper, component, service, policy, type, enum, constant or integration.
- [ ] Test `USE_PLATFORM_OR_STDLIB` for generic behavior already provided by the runtime, language, framework, browser, database or platform.
- [ ] Test `REUSE_INSTALLED` against declared dependencies and supported APIs before adding a package or custom mechanism.
- [ ] Consider `ADOPT_DEPENDENCY` only when remaining behavior is generic and material; verify current official guidance, maintenance, security, license, compatibility, transitive cost, and removal path.
- [ ] Use `MINIMAL_CUSTOM` for irreducible product policy or a documented capability or lifecycle-cost gap; name the invariant and why applicable simpler options are insufficient.
- [ ] Clear later options with the selection evidence. Compare credible alternatives by lifecycle risk and complexity. Record the choice and why simpler applicable options failed.
- [ ] Challenge the proposed design for symptom patches, duplicated ownership, speculative extension points, premature abstraction, hidden state, avoidable branching, and temporary compatibility that lacks a real consumer.
- [ ] Define the coherent edit set, deletion set, verification, and rollback boundary before changing code.

### 3. Implement Surgically

- [ ] Establish the correct owning boundary, moving responsibilities or consolidating state when the cause requires it; update every affected consumer needed for a complete end-to-end result.
- [ ] Follow repository conventions for naming, types, constants, enums, configuration, errors, logging, security, accessibility, concurrency, transactions, and resource lifecycle.
- [ ] Keep product policy explicit and centralized; do not scatter magic values, duplicated route or event keys, parallel allowlists, or derived state with multiple owners.
- [ ] Use existing dependency and generation workflows; do not hand-edit lockfiles or generated artifacts, add convenience wrappers around already clear APIs, or copy third-party implementation code.
- [ ] Before removal, verify allegedly unused paths against dynamic imports, reflection, registries, configuration, generation, scripts, optional features, and external consumers; static search alone cannot authorize deletion.
- [ ] Remove obsolete branches, helpers, adapters, aliases, flags, exports, configuration, dependencies, documentation, and tests made unnecessary by the retained design.
- [ ] Preserve compatibility only for a verified consumer; make every temporary bridge narrow, observable, owned, time-bounded by a removal trigger, and explicit in the report.
- [ ] For deliberate simplifications with material, non-obvious limits, record current contract fit, supported bounds, an observable revisit trigger, and what to reconsider in a local comment or existing decision record within scope. Do not invent thresholds, mandate markers or registries, or document routine simplicity.
- [ ] For new or changed interfaces whose names and types do not express the contract, document side effects, invariants, error behavior, lifecycle obligations, and non-obvious rationale at the interface; do not narrate implementation.
- [ ] Check the diff for stray formatting, refactoring, UX or contract drift, debug artifacts and unsupported additions. For one local edit use the final diff review. Inspect earlier when changes may mix.

- [ ] When local fixes stop producing progress, revisit the causal model and owning design before adding another patch; retain only changes supported by the revised evidence.

### 4. Build Proportionate Evidence

- [ ] Map each acceptance row and material regression risk to existing evidence before adding tests; assess likelihood, impact, detectability, and blast radius.
- [ ] Choose exactly one portfolio action per affected test or gap: `KEEP`, `ADD`, `UPDATE`, `MERGE`, `DELETE`, or justified `NO_TEST`; remove superseded and low-value testware in the approved scope.
- [ ] For each regression test used to verify a defect fix, show that the same assertions fail because of the original defect and pass with the fix; if either result is unavailable, record why and mark that proof `UNPROVEN`.
- [ ] **Test value and boundary:** For product tests, require every test to detect a concrete defect in this product's business logic and name the protected business outcome. Prefer E2E through user or external-system boundaries; use integration or unit tests only for business scenarios difficult to exercise reliably through E2E. Reject platform, trivial-wiring, implementation-detail, and duplicate proof with no distinct business failure signal. Engineering checks separately prove declared type, architecture, tooling or delivery constraints; validate their rejection and acceptance behavior without inventing a business-test rationale.

- [ ] **UI test locators:** Use stable project-native semantic locators (roles, accessible names, labels) or explicit IDs/test hooks according to the observable contract and locale strategy. Avoid styling, position, timing, and incidental structure. Treat exact-copy assertions separately when copy is a requirement; do not require product edits solely to add hooks when a robust semantic locator exists.
- [ ] Give temporary characterization or migration tests an owner and retirement trigger; keep quarantine explicit and never count skipped, flaky, or unproven evidence as passing.
- [ ] Run focused checks after the coherent edit, then the repository-required build, lint, type, test, smoke, packaging, and application-start gates relevant to the affected path.
- [ ] Exercise meaningful failure, boundary, authorization, transaction, concurrency, or rollback behavior when the change contract makes it material.

- [ ] **Engineering enforcement:** Map applicable technical rules to executable checks, covered technologies/files, strictness and documented exceptions. Identify missing or ineffective checks and their implementation owner; preserve mandated presets and warning policy. Bind evidence to the actual command and supported environment, not configuration presence. Read-only workflows report gaps without repairing them; guidance-only workflows describe controls without executing or implementing them.

### 5. Prove Completeness and Finalize

- [ ] Complete the existing requirement mapping with final code paths and observed results. Build success or changed files alone cannot prove delivery.
- [ ] Search for stale names, old mechanisms, duplicate routes or registrations, dead exports, compatibility aliases, obsolete configuration and documentation, and unnecessary tests within the affected capability.
- [ ] Account for every changed file in the final diff. Remove only run-owned changes outside the approved outcome or required evidence.
- [ ] Verify the retained solution remains the simplest complete rung after implementation; collapse wrappers, intermediate states, and abstractions that no longer protect a demonstrated invariant.
- [ ] If verification fails, distinguish baseline/environment failures from change-caused defects; repair the latter within scope and rerun affected checks. Keep working until acceptance passes or a concrete prerequisite prevents progress. Mark `KEEP` only with passing required evidence; use `DISCARD` and revert only run-owned edits when the approach is unsuitable or cannot be completed safely, preserving user work.
- [ ] Preserve unrelated user work, clean only run-owned temporary artifacts, and confirm no unapproved external or persisted state changed.
- [ ] Verify the delivered increment works with its required consumers and prior increments; reconcile changed requirements against dependent implementation and acceptance evidence before claiming completeness.
- [ ] Use `DELIVERED` for a kept, fully implemented and verified outcome; `NO_CHANGE` only when the requested outcome already holds without edits; `BLOCKED` when a required decision, proof, safe completion, or restoration path is unavailable. A discarded attempt is not a satisfied request: report the unresolved outcome and restoration state.

## Self-Check

- [ ] **Reconcile before returning.** Resolve all `PENDING`. Check coverage, contradictions, scope, cleanup and verdict/approval rules for every gap. Correct the report or authorized work. Reuse evidence matching revision, dirty changes, configuration, environment and observation window. Repeat only affected checks for changes, failures or unresolved evidence.

## Output Contract

Use the user's language and these labels in order. State each fact once in plain, consistent terms. Prefer active sentences under 20 words, one fact each. For small tasks use one line per field. Link artifacts and omit empty tables.

1. **Result:** Exact skill verdict first, then supported outcome.
2. **Scope:** Coverage, exclusions, baseline and material assumptions.
3. **Evidence:** Skill-specific fields below. Separate facts, inferences and unverified claims.
4. **Verification:** Checks, results, missing evidence and applicable cleanup/external state.
5. **Completion:** `Checklist: X/Y complete` (count only `PROVEN` and `CLEARED`). `Incomplete: None` or each `UNPROVEN` reason, impact and next action. Include residual risks and required decisions.

**Skill-specific evidence:** Business outcome, protected behavior, mutation scope, non-goals, and affected runtime path. Record selected solution rung and evidence for rejecting applicable simpler options. Map acceptance requirement → owning change → observed evidence → result. Include additions/removals, justified compatibility, test portfolio actions and independent oracles, required gates, deviations, cleanup, and unresolved risks; distinguish an already-satisfied request from an unsuccessful reverted attempt.
