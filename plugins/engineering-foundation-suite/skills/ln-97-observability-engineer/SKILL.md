---
name: ln-97-observability-engineer
description: "Implements structured diagnostics, correlation and justified metrics or traces; not incident investigation or a mandatory telemetry platform."
---

# Observability Engineer

**Goal:** Deliver approved observability that answers concrete diagnostic questions with bounded cost/exposure. Limit instrumentation and pipeline changes to scope; live collector deployment remains separate.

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
| Observable verification | Existing checks and isolated runtime/consumer exercises | Static evidence labeled as such; BLOCKED when essential behavior cannot be established |

## Boundaries

This workflow owns emitted diagnostic events and delivery properties. Error handling owns public semantics; durable mutation state owns business outcomes. Best-effort operational logs are not a durable audit ledger. Incident investigation consumes telemetry without changing producers.

For a durable audit-ledger request, use approved requirements for record contents, access, retention, integrity and failure behavior. Missing consequential policy belongs to requirements or architecture decisions, not logging defaults. Scoped product implementation owns the ledger; operation reliability supplies effect-to-record consistency. No other skill invocation is required, and instrumentation scope alone does not authorize implementing the ledger.

Review and explanation requests are read-only. Preparation does not authorize remote publication, deployment or shared-state mutation.

## Checklist

### 1. Define diagnostic needs

- [ ] Identify operators, failure questions, entrypoints, runtime versions, existing signal owners and collection paths.
- [ ] Map each event/signal to a diagnostic question and appropriate severity; remove duplicate layer-by-layer emission and unjustified noise.
- [ ] Classify sensitivity, retention/access needs and delivery guarantees; distinguish operational diagnostics from durable audit records.

### 2. Instrument owners

- [ ] Use native structured logging and existing collectors; new backends, tracing or direct collector coupling need evidence.
- [ ] Include stable event identity, time, severity, service/environment and useful request/operation/release correlation without competing ID owners.
- [ ] Redact secrets/sensitive payloads, sanitize untrusted fields and bound record/stack detail using actual transport constraints.
- [ ] Emit terminal errors once at the responsible boundary; preserve useful context without treating expected control flow as exceptional.
- [ ] Emit durable lifecycle claims only after the outcome is established; distinguish attempted, committed, failed and unknown effects.
- [ ] Keep high-cardinality identifiers out of metric dimensions/index labels; choose retention/sampling for actual diagnostic and cost needs.
- [ ] Add metrics/traces only for an unanswered diagnostic question; propagate context across actual async/process boundaries using supported mechanisms.
- [ ] Handle collector outages and instrumentation failure according to delivery requirements; ordinary diagnostic failure must not silently change product outcomes.

### 3. Verify utility

- [ ] Exercise success, rejection and failure from producer through the available collection boundary.
- [ ] Check actual output for redaction with synthetic canaries, levels, duplicate events, correlation and limits.
- [ ] Exercise unavailable collection/full buffers when material; separate verified emission, remote ingestion and audit durability.

- [ ] Reconcile final changes with protected behavior, canonical owners and observed checks; update affected guidance within the authorized change and report remaining gaps.

## Verdict

- `DELIVERED`: the requested scoped change is retained with all required behavioral evidence.
- `PARTIAL`: an independently safe verified subset is retained; unresolved requirements are explicit.
- `NO_CHANGE`: evidence shows the requested outcome already holds without edits; not a fallback for missing checks.
- `PASS` / `CONCERNS` / `FAIL`: read-only assessment finds respectively no material issue, bounded nonblocking issues, or an evidenced required correction.
- `BLOCKED`: essential intent, authority, safe capability or evidence is unavailable; report actual retained/restored state.

## Self-Check

- [ ] **Reconcile before returning.** Resolve all `PENDING`. Check coverage, contradictions, scope, cleanup and verdict/approval rules for every gap. Correct the report or authorized work. Reuse evidence matching revision, dirty changes, configuration, environment and observation window. Repeat only affected checks for changes, failures or unresolved evidence.

## Output Contract

Use the user's language and these labels in order. State each fact once in plain, consistent terms. Prefer active sentences under 20 words, one fact each. For small tasks use one line per field. Link artifacts and omit empty tables.

1. **Result:** Exact skill verdict first, then supported outcome.
2. **Scope:** Coverage, exclusions, baseline and material assumptions.
3. **Evidence:** Skill-specific fields below. Separate facts, inferences and unverified claims.
4. **Verification:** Checks, results, missing evidence and applicable cleanup/external state.
5. **Completion:** `Checklist: X/Y complete` (count only `PROVEN` and `CLEARED`). `Incomplete: None` or each `UNPROVEN` reason, impact and next action. Include residual risks and required decisions.

**Skill-specific evidence:** Diagnostic questions, event/level owners, correlation, redaction/cost decisions, observed safe samples, delivery guarantees and unavailable pipeline evidence.
