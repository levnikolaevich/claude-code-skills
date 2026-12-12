---
name: ln-94-authentication-engineer
description: "Implements or repairs identity verification and session or credential lifecycle; not operation permissions, resource access policy or a new identity provider by default."
---

# Authentication Engineer

**Goal:** Deliver approved authentication behavior using supported platform or maintained identity mechanisms. Preserve login flows and clients unless change is authorized; do not invent enrollment, recovery or privilege policy.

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

Authentication establishes a verified actor and credential context. Authorization decides which operations/resources that actor may access. Reuse existing identity providers; custom cryptography or new infrastructure needs an evidenced gap.

Review and explanation requests are read-only. Preparation does not authorize remote publication, deployment or shared-state mutation.

## Checklist

### 1. Establish identity boundaries

- [ ] Identify actors, credential types, trust boundaries, provider/library versions and entrypoints; distinguish application identity from ingress authentication.
- [ ] Trace existing sign-in, validation, issuance, renewal, logout, expiry, revocation and recovery flows.
- [ ] Read approved enrollment, MFA and recovery policy; expose missing decisions instead of granting features or privileges.

### 2. Implement lifecycle

- [ ] Validate credential authenticity, issuer/audience, lifetime and intended use through supported APIs; decoded claims alone are not authentication.
- [ ] Define credential precedence; reject an explicitly invalid credential instead of silently downgrading to another identity.
- [ ] Bind sessions to trusted server context; apply cookie, transport and CSRF protections appropriate to credential transport.
- [ ] Prevent fixation and replay where applicable; rotate/invalidate credentials at contract-required lifecycle transitions.
- [ ] Use maintained password storage/verification when applicable; prevent account enumeration, secret logging and recovery bypasses.
- [ ] Apply approved attempt limits and recent-auth/MFA gates; preserve accessible recovery without inventing its business policy.
- [ ] Propagate minimal verified actor context to permission checks; keep business grants out of authentication middleware.

### 3. Verify actors and failures

- [ ] Exercise valid, malformed, expired, revoked and conflicting credentials through real entrypoints; cover renewal/logout and concurrent refresh where supported.
- [ ] Check cross-user session isolation, redirect validation and credential leakage in responses, storage and logs.
- [ ] Preserve approved UX and compatibility; distinguish local checks from untested provider integration.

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

**Skill-specific evidence:** Identity/trust boundaries, supported credentials, lifecycle policy, preserved flows, version-specific decisions, observed expiry/revocation/renewal and external integration limits.
