---
name: ln-95-resource-authorization-engineer
description: "Implements permissions and tenant or owner scoped resource access while preserving approved grants; not authentication or role redesign."
---

# Resource Authorization Engineer

**Goal:** Deliver approved operation/resource authorization with negative access evidence. Preserve grant matrix and observable behavior unless explicitly changed; unresolved grants are product decisions, never permission defaults.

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

Authentication supplies trusted actor context. This workflow owns permission evaluation and resource scope for each independently protected object. Roles may group permissions; attributes/relationships express resource policy. Do not mandate a policy engine, RLS or role taxonomy.

For access check/use races, this workflow owns the authorization predicate and when it must hold. Consume the operation's atomicity mechanism; do not define a second transaction or retry policy.

Review and explanation requests are read-only. Preparation does not authorize remote publication, deployment or shared-state mutation.

## Checklist

### 1. Recover policy

- [ ] Inventory detail, list, search, download/export, creation, mutation, bulk, nested and background entrypoints.
- [ ] Recover actors, operation permissions, role grants, owner/tenant relationships and exceptions from approved policy and actual behavior; identify contradictions.
- [ ] Bind actor attributes to verified server context; client identifiers select resources but never prove authorization.

### 2. Enforce the contract

- [ ] Deny unknown operations, missing required attributes and unmatched policy; centralize policy ownership without empty wrappers.
- [ ] Check operation permission and resource scope at server owning boundaries; UI visibility/layout is not access control.
- [ ] Apply authorization predicates to initial retrieval and collections where needed to prevent existence/row leaks; allow valid empty collections.
- [ ] Authorize every resource in compound, nested, file and bulk operations; reading metadata does not imply download or write permission.
- [ ] Derive creation/reassignment ownership from trusted actor and validated resolved records; reject forged tenant/owner fields.
- [ ] Close check/use races with actual transactions or conditional writes when concurrent changes affect access.
- [ ] Preserve approved denial/concealment, cache and background credential semantics; role-to-permission refactoring must not broaden grants.
- [ ] When database policies are relied upon, verify runtime privileges and trusted context propagation; do not assume defense in depth replaces application checks.

### 3. Prove access boundaries

- [ ] Exercise actor-operation-resource matrix: allowed, missing permission, foreign tenant/owner, nonexistent ID and revoked access.
- [ ] Attempt identifier substitution through collections, objects, files/exports, bulk and alternate entrypoints; assert no data/effect escapes scope.
- [ ] Compare retained grants and consumer outcomes with approved baseline; report missing policy separately from implementation failure.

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

**Skill-specific evidence:** Approved grants, trusted inputs, operation/resource matrix, owning guards/query predicates, tested bypasses, compatibility and unresolved policy decisions.
