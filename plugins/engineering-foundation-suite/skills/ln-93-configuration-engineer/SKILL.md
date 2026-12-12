---
name: ln-93-configuration-engineer
description: "Establishes configuration ownership, validation, secret boundaries and environment isolation; not credential identity policy or live deployment."
---

# Configuration Engineer

**Goal:** Deliver an approved configuration contract and its parser, injection paths, consumers and checks. Preserve compatibility and environment authority; rotation or shared-runtime restart requires explicit target scope.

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

This workflow owns sourcing, capture and validation. Authentication owns credential semantics; deployment owns environment application. Exact keys/defaults belong to executable owners, not duplicated documentation inventories. Analyzer/checker configuration is owned by the quality-gate outcome; this workflow owns application value sourcing, validation and environment semantics.

Review and explanation requests are read-only. Preparation does not authorize remote publication, deployment or shared-state mutation.

## Checklist

### 1. Trace effective values

- [ ] Trace affected keys through parser, defaults, consumers, examples, CI, build, process and deployment injection.
- [ ] Classify each value as secret, browser-public, runtime, migration/operator or process-only; identify build/startup/runtime capture.
- [ ] Prove precedence, absent/empty/invalid behavior and intended environment identity without printing sensitive values.
- [ ] Inspect aliases and fallback selectors; preserve verified consumers while eliminating unsupported duplicate owners.

### 2. Implement the contract

- [ ] Use native configuration/secret mechanisms; validate required values and relationships before unsafe effects.
- [ ] Keep environment identity, optimization mode and endpoint selection distinct when their meanings differ; labels alone do not prove safe targets.
- [ ] Prevent server-only values entering client bundles, image layers, command arguments or logs; keep examples synthetic.
- [ ] Update parser, consumers and examples together; document removal triggers for necessary transitional aliases.
- [ ] Isolate local/test resources from shared targets; reject ambiguous database/service destinations before mutation.
- [ ] For authorized rotation, establish consumer capture phase, overlap/recovery strategy and verification; invalidate old credentials only after required replacement evidence.

### 3. Verify effective behavior

- [ ] Exercise valid, missing, empty, invalid and competing-source inputs through the owning boundary; assert effective behavior rather than parser internals.
- [ ] Check build versus runtime exposure and restart/rebuild needs using synthetic canaries.
- [ ] Search affected consumers/docs for stale keys, shadow sources and public exposure; preserve unrelated configuration.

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

**Skill-specific evidence:** Key names and owners without values, classification/capture phase, precedence, target identity, consumer changes, compatibility, effective behavior, rotation state and rebuild/restart impact.
