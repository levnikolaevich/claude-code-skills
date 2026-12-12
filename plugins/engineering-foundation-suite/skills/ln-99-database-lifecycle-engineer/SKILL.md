---
name: ln-99-database-lifecycle-engineer
description: "Prepares and verifies schema migrations, database roles and isolated recovery or test resources; not query tuning or runtime mutation orchestration."
---

# Database Lifecycle Engineer

**Goal:** Deliver approved database lifecycle artifacts and verified changes on authorized targets. Separate authoring, disposable verification and shared application; code changes or connectivity do not authorize shared data mutation.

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

This workflow owns schema delivery, migration authority and database provisioning/recovery. Runtime replay belongs to the operation owner; query optimization and read-only persistence audit are separate outcomes. Configuration supplies connections, not authority to use them.

A focused review of a migration or recovery procedure stays within this domain and remains read-only. An independent assessment across queries, transactions and persistence lifetimes belongs to persistence auditing; do not duplicate that assessment here.

Review and explanation requests are read-only. Preparation does not authorize remote publication, deployment or shared-state mutation.

## Checklist

### 1. Identify catalog and target

- [ ] Inspect migration framework/version, catalog/checksums, baseline, consumers and source/target states; preserve applied immutable migrations.
- [ ] Identify preservation, lock, rewrite, backfill and mixed-version compatibility risks before selecting steps.
- [ ] Separate application, migration and admin capabilities through native privileges; do not grant runtime DDL for easier startup.
- [ ] Prove target identity and authorized operation independently of labels; stop ambiguous/shared changes before mutation.

### 2. Prepare delivery and recovery

- [ ] Use the existing ordered migration mechanism; avoid parallel bootstrap, ad hoc repair or privileged automatic startup paths.
- [ ] Use compatible transitions where rolling versions require them; do not promise rollback of irreversible data loss.
- [ ] Make backfills/nontransactional steps resumable with observable progress and applicable native lock/time limits.
- [ ] Provision isolated disposable resources with unique run ownership and synthetic/approved sanitized data; never reuse/delete shared databases by guessed names.

### 3. Verify and apply the authorized phase

- [ ] Exercise supported predecessor-to-target migration on isolated data; check schema/grants, preserved rows and application compatibility.
- [ ] Verify rerun, interrupted backfill and applicable concurrent/nontransactional recovery; bind evidence to exact checksums.
- [ ] For backup/restore scope, demonstrate restoration and usable data in isolation; backup command success alone proves no recovery.
- [ ] Before shared apply/restore, verify explicit target authority, actual identity, required backup/recovery evidence, write window and compatibility; require the preceding isolated verification for the exact proposed operation.
- [ ] Execute only the authorized phase; preserve failure state and establish native retry/repair semantics before another attempt.
- [ ] Reconcile actual catalog/target after failure; remove only identified run-owned resources and disclose cleanup/application gaps.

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

**Skill-specific evidence:** Catalog/migration identities, source/target/checksums, roles, data/lock/compatibility impacts, authorized phase, isolated verification, restoration and actual target/cleanup state.
