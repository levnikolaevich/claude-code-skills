# Repository Skill Template

This is the canonical authoring template, not an installed skill or runtime dependency. Repository instructions own distribution, mutation scope, and release policy; this template owns skill format, shared execution rules, and report conventions.

## Preservation contract

- Keep every independently verifiable domain check as a separate checkbox. Do not replace detailed checks with one checkbox for an entire phase.
- Preserve domain algorithms, evidence requirements, failure handling, authorization boundaries, verdict semantics, and required output data.
- Shorten repetition and generic prose. A shorter file or fewer checks is not evidence of equivalent quality.
- Review content against the Goal in three directions: remove instructions with no outcome, evidence, or safety value; add missing obligations needed to establish the outcome; clarify ambiguous conditions, ordering, and failure paths. Do not preserve an irrelevant check merely to preserve its count.
- Before removing or merging a check, identify its original obligation and the exact retained location that covers it. If independent accountability or behavior changes, present that change for approval rather than treating it as editorial cleanup.
- Keep each operational rule in one canonical location within the skill. The workflow invokes it; the report references its evidence rather than restating the rule.
- Keep each skill standalone. Common contract wording is intentionally present in every skill so installation never depends on this template or another skill. Repository validation detects drift between copies.
- Put substantial conditional procedures in skill-local references only when their loading condition is explicit. Keep all criteria needed for ordinary execution in the entrypoint; never hide mandatory checks behind an optional reference.
- Count the entrypoint's applicability check. When its condition holds, load the procedure and count every independent check there. Otherwise clear only the applicability check with evidence and leave the procedure unread. Never copy a reference's item count into the entrypoint.
- Preserve task-specific differences. A shared report structure does not require identical verdicts, algorithms, tools, or numbers of workflow sections.
- Checkboxes define independently verifiable obligations. Prescribe execution order where dependencies, correctness, or safety require it; otherwise allow an appropriate method without weakening the evidence requirement.
- Self-check means reconciling existing evidence and coverage, not automatically rereading the repository or rerunning successful commands. New changes, failures, or unresolved evidence justify additional checks.
- Retain all five report fields, but scale their length to the result. A small task may use one line per field; avoid empty tables, repeated context, and copied artifacts.

- Lifecycle compatibility is an evidence contract, not a dependency on a coordinator, a model, or another installed skill.

## File and format rules

- Canonical location: `plugins/<plugin>/skills/<skill>/SKILL.md`.
- English instructions; YAML frontmatter contains only `name` and `description`.
- `name` matches the indexed skill directory; `description` is at most 200 characters and starts with the discriminating task boundary.
- `SKILL.md` has at most 200 lines, with no minimum. Do not compress unrelated requirements onto one line merely to pass this ceiling.
- Replace all example placeholders below. Section names and the number of sections follow the actual algorithm, not the example's shape.
- `Goal`, `Execution contract`, `Tool Routing`, detailed `Checklist`, `Self-Check`, and `Output Contract` are the common structure. Include domain rules and a separate verdict mapping when needed; define each rule and mapping only once.

## SKILL.md template

```markdown
---
name: ln-NN-skill-name
description: "State the specific capability and trigger; add exclusions only for likely neighboring tasks."
---

# Skill Title

**Goal:** Define the intended outcome, protected behavior, and mutation boundary. State what this skill does not authorize when that boundary matters.

**Execution contract:** Track each check from `PENDING` to `PROVEN` (observed outcome), `CLEARED` (evidence the condition is absent) or `UNPROVEN` (gap). Reconcile per section. Reading, delegation, self-report, exit status or tool failure alone proves no outcome.
Honor explicit selection, intent, scope, mode, constraints and existing authority. Complete authorized work up to any required approval. Never invent or repeat an approval gate. Ask only consequential unresolved questions. If unanswered, state the exact question, blocking rule and boundary, then apply the gap verdict.
Route by outcome. Separate deliverables by scope. Keep focused reviews read-only and distinct from broad audits. Reuse neighboring contracts and equivalent evidence without requiring other skills, artifacts or lifecycle stages. Trace requirements and decisions by original ID to owner, change, acceptance evidence and status in the response or existing artifact.
Follow causes beyond named files. Within implementation scope, include necessary structural repairs, minimize total complexity and risk, and exclude unrelated cleanup. Scale depth by risk while preserving mandatory checks, dependencies and safety order.
Read all applicable instructions. Retrieve selectively by evidence question. Use tools for bulk work, returning sources, coverage, exceptions and errors instead of raw logs.
Establish applicability and actual versions. Verify version-sensitive decisions against official sources. Read primary pages for current guidance. Reuse valid matched evidence. Record decision, version, source and limits. Mark missing support `UNVERIFIED`, blocking only essential dependencies. Prefer native mechanisms and existing owners. Justify additions.
On resumption reconcile task, authority, state and gaps. For long work give a brief handoff in the response or an authorized artifact (read-only: response only). Separate artifact readiness, verified behavior and external authority.

## Tool Routing

| Evidence or operation needed | Preferred capability | Fallback or blocking condition |
|---|---|---|
| Task-specific need | Available capability and when it applies | Credible alternative; identify when missing evidence prevents the outcome |

## Domain Rules

- Define non-obvious invariants, evidence authority, and safety or approval gates that affect this workflow.
- Preserve independently meaningful domain rules; do not replace them with generic advice to use judgment.
- If conditional detail is substantial, link its skill-local reference here with the exact condition requiring it.

## Checklist

### 1. Establish Scope and Evidence

- [ ] Establish the requested outcome and authorized scope from the request and applicable repository instructions; separate discoverable facts from consequential unresolved choices.
- [ ] Record the relevant baseline, protected user work, and available evidence before interpreting results or making permitted changes.
- [ ] Identify the evidence required to establish this skill's outcome and which missing prerequisites would prevent it.

### 2. Perform the Domain Workflow

- [ ] Replace this example with one concrete, independently verifiable domain check and its required evidence.
- [ ] Retain each additional domain check separately, in dependency order, including conditional checks and failure paths from the existing skill.
- [ ] For a conditional check, identify its trigger; absence of the trigger needs evidence for `CLEARED`, not silent omission.

### 3. Verify the Outcome

- [ ] Trace every required outcome to observed evidence; distinguish a verified result from a proposed action, static inference, unavailable environment, or failed check.
- [ ] Resolve issues within the authorized mutation boundary and repeat affected verification when needed; read-only skills correct their analysis or report, not the reviewed implementation.
- [ ] Record remaining domain-specific risks and apply the verdict mapping without treating missing evidence as success.

## Verdict

- Define each skill-specific verdict once, with its evidence threshold and treatment of incomplete checks.
- Choose tokens from the shared verdict vocabulary; add a domain token only for a meaning no shared token covers, and never give one token two meanings.
- Distinguish preparation, implementation, verification, and external publication when the workflow supports those states.
- State the stopping or approval conditions at the operation they govern; do not introduce additional approvals here.

## Self-Check

- [ ] **Reconcile before returning.** Resolve all `PENDING`. Check coverage, contradictions, scope, cleanup and verdict/approval rules for every gap. Correct the report or authorized work. Reuse evidence matching revision, dirty changes, configuration, environment and observation window. Repeat only affected checks for changes, failures or unresolved evidence.

## Output Contract

Use the user's language and these labels in order. State each fact once in plain, consistent terms. Prefer active sentences under 20 words, one fact each. For small tasks use one line per field. Link artifacts and omit empty tables.

1. **Result:** Exact skill verdict first, then supported outcome.
2. **Scope:** Coverage, exclusions, baseline and material assumptions.
3. **Evidence:** Skill-specific fields below. Separate facts, inferences and unverified claims.
4. **Verification:** Checks, results, missing evidence and applicable cleanup/external state.
5. **Completion:** `Checklist: X/Y complete` (count only `PROVEN` and `CLEARED`). `Incomplete: None` or each `UNPROVEN` reason, impact and next action. Include residual risks and required decisions.

**Skill-specific evidence:** Define the domain-specific report fields here. Preserve existing required data, such as finding severity and causal evidence, acceptance traceability, measured baselines, portfolio decisions, artifact paths, or remote publication identity. Reference canonical artifacts instead of copying their contents, except when the user must approve exact content.
```

## Product-test policy

This is the canonical test-value and boundary rule for skills that plan, implement, or assess product tests. Copy the checkbox into the owning test-decision phase of each applicable standalone skill; repository validation checks copied wording. Keep task-specific oracles and portfolio actions local. Compiler, packaging, installation, and other required delivery checks remain separate from product-test design.

```markdown
- [ ] **Test value and boundary:** For product tests, require every test to detect a concrete defect in this product's business logic and name the protected business outcome. Prefer E2E through user or external-system boundaries; use integration or unit tests only for business scenarios difficult to exercise reliably through E2E. Reject platform, trivial-wiring, implementation-detail, and duplicate proof with no distinct business failure signal. Engineering checks separately prove declared type, architecture, tooling or delivery constraints; validate their rejection and acceptance behavior without inventing a business-test rationale.
```

## Reusable domain checks

Copy these checks only into workflows that need the obligation. Their marked wording is canonical here and validated in standalone copies; task-specific additions retain their own local owner.

```markdown
- [ ] **Engineering enforcement:** Map applicable technical rules to executable checks, covered technologies/files, strictness and documented exceptions. Identify missing or ineffective checks and their implementation owner; preserve mandated presets and warning policy. Bind evidence to the actual command and supported environment, not configuration presence. Read-only workflows report gaps without repairing them; guidance-only workflows describe controls without executing or implementing them.
- [ ] **External correction evidence:** Ground external corrections in version-matched official contracts, using primary engineering sources for unresolved tradeoffs. Cite the supported mechanism; local evidence suffices for local defects.
- [ ] **UI test locators:** Use stable project-native semantic locators (roles, accessible names, labels) or explicit IDs/test hooks according to the observable contract and locale strategy. Avoid styling, position, timing, and incidental structure. Treat exact-copy assertions separately when copy is a requirement; do not require product edits solely to add hooks when a robust semantic locator exists.
- [ ] **Run-owned cleanup:** Remove only run-owned ledger entries: verify absolute paths remain inside approved temporary roots, stop exact recorded process IDs, preserve dirty or pre-existing worktrees, and retain evidence artifacts intentionally reported.
- [ ] **Run-owned resources:** Start a run-owned resource ledger with every created absolute path, worktree, process ID, cache, report, and temporary artifact; never register pre-existing resources as cleanup targets.
```

## Verdict vocabulary

This is the canonical verdict dictionary: one token, one meaning, as in a controlled language. Each skill copies only the tokens it uses into its own verdict definition, with its domain threshold. Eval verdict graders may use only tokens listed here, and the repository validator checks that each grader token appears in its skill.

| Token | Meaning | Skill family |
|---|---|---|
| `READY` | The produced artifact is usable for its next decision; no consequential gap remains. | Artifact builders |
| `INCOMPLETE` | A useful artifact exists, but named gaps prevent `READY`. | Artifact builders |
| `PASS` | The assessed subject meets every required check. | Reviews and audits |
| `CONCERNS` | The assessed subject is acceptable, with bounded non-blocking issues stated. | Reviews and audits |
| `FAIL` | Evidence shows the assessed subject must change before use. | Reviews and audits |
| `DELIVERED` | The requested change is kept and verified. | Changes |
| `PARTIAL` | A safe part of the requested outcome is kept or published; the rest is stated as unresolved. | Changes and external actions |
| `NO_CHANGE` | The outcome already holds, or every attempt was discarded and the baseline restored. | Changes |
| `PREPARED` | The external action is validated and ready, but not executed. | External actions |
| `PUBLISHED` | The repository change or announcement is observed at its remote destination. | External actions |
| `RELEASED` | The tag and release point to the verified commit. | External actions |
| `DEPLOYED` | The authorized artifact is observed healthy in the target environment. | External actions |
| `FAILED` | An attempted external action did not reach its target; the actual state is reported. | External actions |
| `INCONCLUSIVE` | Collected evidence cannot select an answer. | Investigation and analysis |
| `BLOCKED` | Required intent, authority, evidence, or safe capability is unavailable. | All |
| `DIAGNOSED` | Evidence supports a causal explanation and bounded action options. | Operations investigation |
| `SUPPORTED` / `NOT_SUPPORTED` | Valid evidence supports or contradicts the declared product outcome. | Product outcome evaluation |
| `WIN` / `TIE` | A candidate wins, or the difference is within the predeclared margin. | Benchmark comparison |
| `RECOMMEND <candidate>` / `DO_NOT_PURSUE` | Evidence selects one opportunity, or eliminates every candidate. | Opportunity evaluation |

## Change control and validation

Template adoption does not itself authorize removal of independently meaningful checks, weaker evidence thresholds, changed domain algorithms, or expanded mutation authority. Account for each removed or changed obligation against its previous location and the retained requirement. Apply explicit user authorization to substantive changes; do not ask again for the same approved scope.

Validate skill structure and common contract blocks against this template using the repository validator. Also run the repository-required skill, plugin, and marketplace validators. Static validation proves format and consistency, not behavioral equivalence. Run behavioral validation only when it is requested or warranted and permitted by the task; honor an explicit exclusion.

## Basis and local conventions

This template adapts [OpenAI skill-creator](https://github.com/openai/skills/blob/main/skills/.system/skill-creator/SKILL.md), [skill documentation](https://learn.chatgpt.com/docs/build-skills), and [GPT-6 Astra guidance](https://developers.openai.com/api/docs/guides/latest-model?model=gpt-6-astra): concise discovery, useful domain knowledge, risk-appropriate specificity, progressive disclosure, and proportionate verification.

The exact section names, checklist states, five-field report, two-field frontmatter restriction, and 200-character/200-line ceilings are repository conventions, not universal OpenAI requirements. Revisit compatibility when host contracts change; preserve useful domain checks when simplifying instructions.

Checked 2026-12-12. The [Agent Skills specification](https://agentskills.io/specification) defines portable skill metadata. [OpenAI's skill guidance](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra) and [Agent Skills authoring guidance](https://agentskills.io/skill-creation/best-practices) support narrow task descriptions, conditional reading and discretion over methods. [Anthropic's evaluation guidance](https://claude.com/blog/improving-skill-creator-test-measure-and-refine-agent-skills) separates skill selection from output quality. Recheck when host loading or authoring contracts change.
