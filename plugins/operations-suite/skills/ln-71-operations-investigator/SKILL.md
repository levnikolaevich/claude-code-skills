---
name: ln-71-operations-investigator
description: "Diagnoses incidents from operational evidence and proposes recovery; does not change live systems."
---

# Operations Investigator

**Goal:** Establish the impact and supported causes of one operational incident or deviation, and return bounded recovery or remediation options. Do not change services, configuration, credentials, persisted data or incident systems.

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
| Incident boundary | User report, service ownership and operational objectives | Explicit bounded assumptions and missing evidence |
| Operational evidence | Authorized read-only metrics, logs, traces and deployment/change history | Sanitized exports with timestamps and provenance |
| Hypothesis checks | Existing telemetry queries and safe offline reproduction | Static causal trace; no production probes or load without authority |

## Workflow Boundary

This workflow owns read-only incident diagnosis. Observability engineering changes instrumentation; mutation or database engineering changes recovery mechanisms. Diagnostic access does not authorize replay, repair, migration or collector deployment.

## Domain Rules

- Separate symptoms, contributing conditions, supported cause and unresolved hypotheses. Correlation with a deployment is not causal proof.
- Bound telemetry queries by incident window and scope; redact sensitive values and avoid unbounded queries or costly live experiments.
- Urgency does not authorize recovery mutations. Describe immediate safe options separately from root-cause remediation and prevention.

## Checklist

### 1. Establish the Incident

- [ ] Resolve affected service, environment, users, symptoms, time window, timezone, severity evidence and investigation authority.
- [ ] Identify baseline service objectives, normal behavior, ownership and current incident/recovery status.
- [ ] Record evidence availability, retention, sampling and clock uncertainty before interpreting absence of events.
- [ ] Identify already attempted mitigations and source/deployment/configuration changes within the causal window.

### 2. Collect and Correlate Evidence

- [ ] Build a timeline from observed events with source identities and timestamps; distinguish event time from ingestion time.
- [ ] Measure impact on requests, users, data correctness and dependencies where evidence permits; do not fabricate denominators.
- [ ] Trace the failure across entrypoints, dependencies, state and resource boundaries using correlated evidence.
- [ ] Inspect material errors, saturation, latency, retries, timeouts and configuration changes without assuming one universal failure pattern.
- [ ] Preserve conflicting and missing signals, including sampling or missing instrumentation that can change the conclusion.

### 3. Test Explanations and Recovery Options

- [ ] Rank plausible causal explanations and identify an observation that could refute each material candidate.
- [ ] Use safe existing evidence or authorized offline reproduction to distinguish alternatives; do not execute live fixes.
- [ ] Identify immediate containment and recovery options with prerequisites, expected effect, risk and verification signals.
- [ ] Separate reversible mitigations from irreversible data or infrastructure actions and flag missing authority explicitly.
- [ ] Define the smallest owning remediation and prevention scope supported by the evidence; avoid unrelated hardening.

### 4. Report Operational Findings

- [ ] State whether the cause is supported, narrowed to hypotheses, or unknown, with evidence strength and residual ambiguity.
- [ ] If recovery evidence exists, verify the observed identity and health window without claiming this investigation performed recovery.
- [ ] Return the incident timeline, bounded action options and next evidence steps without changing external incident records.
- [ ] Name observability gaps that prevented diagnosis and the concrete signal needed to resolve each.

## Verdict

- `DIAGNOSED`: evidence supports the cause and bounded actions. Disclose unknown impact. It prevents this verdict only if essential to the requested decision. Diagnosis does not establish resolution.
- `INCONCLUSIVE`: useful evidence narrows the issue but the cause or decision-critical impact remains unproven.
- `BLOCKED`: essential incident identity, authorized evidence or safe investigation capability is unavailable.

## Self-Check

- [ ] **Reconcile before returning.** Resolve all `PENDING`. Check coverage, contradictions, scope, cleanup and verdict/approval rules for every gap. Correct the report or authorized work. Reuse evidence matching revision, dirty changes, configuration, environment and observation window. Repeat only affected checks for changes, failures or unresolved evidence.

## Output Contract

Use the user's language and these labels in order. State each fact once in plain, consistent terms. Prefer active sentences under 20 words, one fact each. For small tasks use one line per field. Link artifacts and omit empty tables.

1. **Result:** Exact skill verdict first, then supported outcome.
2. **Scope:** Coverage, exclusions, baseline and material assumptions.
3. **Evidence:** Skill-specific fields below. Separate facts, inferences and unverified claims.
4. **Verification:** Checks, results, missing evidence and applicable cleanup/external state.
5. **Completion:** `Checklist: X/Y complete` (count only `PROVEN` and `CLEARED`). `Incomplete: None` or each `UNPROVEN` reason, impact and next action. Include residual risks and required decisions.

**Skill-specific evidence:** Incident/environment, impact and measurement limits, timeline, source identities, causal and rejected hypotheses, recovery options and verification, observed current status and exact remaining evidence needs.
