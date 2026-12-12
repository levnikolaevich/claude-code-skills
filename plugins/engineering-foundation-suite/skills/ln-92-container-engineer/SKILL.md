---
name: ln-92-container-engineer
description: "Builds or reviews container images and local runtime packaging for reliable startup and shutdown. Excludes remote deployment."
---

# Container Engineer

**Goal:** Deliver approved container build and local runtime packaging changes with executable evidence. Limit edits to packaging, necessary scoped lifecycle integration and related checks/guidance. Publishing images, deploying and changing shared hosts require separate authority.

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

Packaging owns image contents, process lifecycle and local composition. Deployment owns remote topology, rollout and operational health. Configuration owns value semantics; consume its contract instead of adding alternate environment selectors. Docker-specific practices apply only when Docker is selected. Honor accepted digest, checksum and licensing policy; prove clean-input build and real startup on required targets rather than accepting local cache or host tooling as dependencies.

When the primary outcome is a base-image or runtime version upgrade, dependency upgrading owns compatibility and regression evidence. Packaging work may include a necessary compatible image change within its approved scope; it does not authorize a broader dependency upgrade.

Review and explanation requests are read-only. Preparation does not authorize remote publication, deployment or shared-state mutation.

For a source-only review, assess applicable packaging requirements without building or starting containers. Clear execution-only steps as outside the requested scope, disclose unverified runtime behavior, and never describe inferred build/start/stop outcomes as observed. Findings require a concrete defect or applicable requirement; an untested platform assumption is an evidence gap.

## Checklist

### 1. Inspect packaging

- [ ] Identify application entrypoints, runtimes, lockfiles, native dependencies, target OS/architecture and build versus runtime inputs.
- [ ] Inspect current image/composition manifests, CI consumers, Git state and authorized files; preserve supported launch behavior.
- [ ] Confirm containerization is requested and applicable; do not add an orchestrator, database or sidecar to satisfy a template.

### 2. Build the artifact

- [ ] Select maintained trusted compatible base images; bind reproducibility to pinned inputs and an update path.
- [ ] Separate build tools from runtime where useful; retain required certificates, libraries, assets and diagnostics instead of minimizing bytes blindly.
- [ ] Bound build context and arrange cacheable dependency steps; exclude credentials and irrelevant artifacts.
- [ ] Use native build-secret facilities; prove secrets are absent from build arguments, persisted layers and logs.
- [ ] Choose the least-privileged runtime identity compatible with required paths; verify writable directories, volumes and filesystem assumptions.
- [ ] Define entrypoint, signal forwarding, graceful stop and child reaping from actual needs; durable job recovery is distinct from longer shutdown timeout.
- [ ] Keep persistent data outside disposable layers; isolate local networks, ports, names and volumes; distinguish readiness, liveness and dependency startup.
- [ ] Apply only approved packaging changes; remote resource limits and deployment policy retain their existing owner.

### 3. Prove the artifact

- [ ] Build the actual target image with locked inputs and record identity; lint alone is not build proof.
- [ ] Start that image in isolation and exercise real entrypoint, required assets/dependencies, health and failure diagnostics.
- [ ] Observe stop/restart, process exit and persistence; check permissions and absence of synthetic test secrets in image metadata/layers.
- [ ] Clean only run-owned containers, networks and volumes by verified identity; disclose unavailable runtime/platform evidence.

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

**Skill-specific evidence:** Packaging boundary, platforms and dependency identities, actual build/image identity, startup/health/stop observations, secret/permission checks, cleanup and remaining deployment work.
