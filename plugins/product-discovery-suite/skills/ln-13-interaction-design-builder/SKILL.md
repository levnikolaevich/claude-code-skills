---
name: ln-13-interaction-design-builder
description: "Designs user flows, interaction states and mockups for a defined product scope; does not implement UI code."
---

# Interaction Design Builder

**Goal:** Create or update authorized interaction-design artifacts that make a product journey usable and implementable while preserving protected experience. Do not edit product code or publish designs externally without authority.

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
| Requirements and experience | Accepted product intent, existing UI and design conventions | User-supplied scenarios; essential missing intent is BLOCKED |
| Interaction evidence | Browser, screenshots, accessibility inspection and existing design files | Textual state/flow specification with explicit visual limits |
| Design artifacts | Available design editor or local document/diagram capability | Authorized Markdown or HTML mockup; no required design service |

## Domain Rules

- Reuse the established design source and system. Choose the smallest artifact that resolves the interaction decision; do not force high-fidelity mockups.
- A prototype is design evidence, not production implementation or proof of usability with real users. Label simulated data and untested assumptions.
- Preserve requirement identifiers and distinguish existing, proposed and authorized user-facing changes.

## Checklist

### 1. Frame the Experience

- [ ] Identify actors, journeys, tasks, devices, locales, accessibility needs and approved artifact destinations.
- [ ] Inspect relevant requirements, existing flows, design conventions and protected user work.
- [ ] Record observed UX separately from proposed improvements and unresolved product decisions.
- [ ] Select specification, wireframe or interactive mockup depth according to the decisions the artifact must resolve.

### 2. Design Flows and States

- [ ] Describe entry, navigation, progress, completion and exit paths for each in-scope journey.
- [ ] Specify controls, actions, feedback, information hierarchy and meaningful interaction transitions.
- [ ] Design applicable empty, loading, partial-success, error, retry, cancellation and recovery states.
- [ ] Define validation timing and actionable error messages without exposing sensitive internal information.
- [ ] Account for destructive actions, permission changes and recovery without adding confirmation to harmless interactions.
- [ ] Specify responsive behavior and content expansion for relevant devices and locales.

### 3. Make the Design Implementable

- [ ] Define keyboard navigation, focus transitions, accessible names, announcements and non-color cues where applicable.
- [ ] Reuse established components and tokens; explain any new pattern through a concrete unmet user need.
- [ ] Map requirements to interaction states, copy and observable acceptance; mark missing business rules instead of inventing them.
- [ ] Create the authorized artifact and label simulated behavior, assumptions and unresolved alternatives.

### 4. Validate the Journey

- [ ] Walk every critical path and meaningful recovery route through the actual artifact; inspect rendered mockups when produced.
- [ ] Check consistency of navigation, state transitions, copy, focus and requirement coverage at the selected fidelity.
- [ ] Separate artifact inspection from usability research; record which claims need real user evidence.
- [ ] Preserve unrelated design content and report implementation constraints and decision-changing gaps.

- [ ] Verify each applicable product constraint is represented in a journey and acceptance evidence: localization/content expansion, keyboard/focus, motion, non-color cues and target sizes from the approved policy; do not invent fixed languages or dimensions.

## Verdict

- `READY`: critical interactions are specified and verified at the agreed fidelity with no consequential unresolved design decision.
- `INCOMPLETE`: the artifact exists but named interaction or acceptance gaps prevent readiness.
- `BLOCKED`: essential intent, safe artifact authority or a necessary capability has no credible substitute.

## Self-Check

- [ ] **Reconcile before returning.** Resolve all `PENDING`. Check coverage, contradictions, scope, cleanup and verdict/approval rules for every gap. Correct the report or authorized work. Reuse evidence matching revision, dirty changes, configuration, environment and observation window. Repeat only affected checks for changes, failures or unresolved evidence.

## Output Contract

Use the user's language and these labels in order. State each fact once in plain, consistent terms. Prefer active sentences under 20 words, one fact each. For small tasks use one line per field. Link artifacts and omit empty tables.

1. **Result:** Exact skill verdict first, then supported outcome.
2. **Scope:** Coverage, exclusions, baseline and material assumptions.
3. **Evidence:** Skill-specific fields below. Separate facts, inferences and unverified claims.
4. **Verification:** Checks, results, missing evidence and applicable cleanup/external state.
5. **Completion:** `Checklist: X/Y complete` (count only `PROVEN` and `CLEARED`). `Incomplete: None` or each `UNPROVEN` reason, impact and next action. Include residual risks and required decisions.

**Skill-specific evidence:** Artifact and fidelity, requirement-to-flow/state mapping, authorized UX changes, component reuse, accessibility behavior, inspection results and untested usability assumptions. When a flow has more than a few states and the host renders Markdown diagrams, add one Mermaid state or flow diagram; keep the text complete without it.
