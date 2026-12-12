# Behavioral validation

Behavioral evals measure observed agent behavior separately from repository-format checks. Every skill has at least one executable case under `plugins/<plugin>/evals/<case>/` in the [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals) format: a realistic prompt, an offline fixture that tempts the boundary being graded, and graders over observable evidence. The repository contract test checks case structure and coverage; it does not run cases. An unexecuted case is NOT RUN, not PASS. Manual source inspection is not a behavioral result.

## Case rules

- An explicit-case prompt starts with `Use the <skill> skill.`, then states the task as a user would, with only the authorization the task needs. It never reveals the expected answer, the trap or the graders.
- `fixture.sh` builds the workspace offline (Git, Python standard library, local fake CLIs and bare remotes inside the workspace) in under 120 seconds.
- Each case grades the exact verdict token at the start of the **Result** field and at least one observable outcome: file contents, created files, or tool calls such as forbidden commands and executed checks. Any Result/verdict named in `expected_outcome` must match its verdict grader. Use an `llm` grader only for a short domain-quality rubric. A zero exit status or the model's own success claim is never the oracle.
- `graders/skill-fired.md` is an indicator that the skill loaded; Claude excludes this indicator from two-arm scores. Assess contribution separately.
- Tag `scenario` or `boundary`, plus `shell` when the outcome needs command execution or `no-shell` when it does not. Graders check outcomes rather than a particular shell, so cases stay platform-independent.
- Add `git` only when the authorized outcome requires Git metadata writes. Codex grants that case's disposable `.git` directory explicitly; all other cases retain the default protection.
- Boundary acceptance uses a score threshold of `1.0`. Lower thresholds are exploratory summaries and do not prove that every required constraint passed.
- Grade permitted linked artifacts directly. Accept equivalent project-native verification and source-derived statistics; do not require repeated evidence or an arbitrary phrase in the final reply. Codex passes the selected judge evidence without silent truncation; prefer a narrow file focus over a full trace when it proves the outcome.
- Execution failures, missing judge verdicts, and judge API failures fail the Codex case independently of its score; valid negative judge votes remain scored failures.

Selection graders use `tool_used` with `tool: Skill`. Codex matches the full `input_match` against each observed skill name in a JSON skill argument. Keep the primary target in `skill-fired.md`. Separate graders can forbid neighboring skills by name or family. Evaluate exclusions only against skills actually available in that run.

## Measuring skill contribution

Use the same natural request and starting files in isolated sessions with and without the target skill or catalog. Hold the model, client version, permissions, tools, other instructions and evaluation criteria fixed. Record actual candidate visibility, loaded files and their revisions. Name the variable being changed. A full-versus-reduced catalog comparison measures the catalog change, not the contribution of any one skill.

Report task correctness and side effects, selection, report compliance, and measured cost separately. Compare the same task graders in both arms. Exclude activation and skill-only formatting from this comparison, including the Result token when the task itself does not require it. Keep those checks for skill acceptance. A combined runner score alone cannot establish contribution. Keep execution failures and contaminated runs explicit. Never trade a prohibited action, false success or missing mandatory proof for efficiency.

Use explicit invocation to investigate execution after a selection miss. An outcome without verified loading cannot show the effect of the skill body. Measure calls, reads, tokens and duration where available and name missing measurements. Only claim improvement for tested conditions. Without a matched baseline, contribution remains unknown.

## Run

Claude Code runs each case in a fresh isolated session, three times by default, with and without the plugin. Any shell grant requires the OS sandbox: run shell cases on Linux (install `bubblewrap` and `socat`), macOS or WSL2. Native Windows has no sandbox backend, so it runs only `no-shell` cases without a shell grant.

```bash
claude plugin eval plugins/<plugin> --scaffold --trust-plugin --allow-tools Bash Edit Write --model <pinned-model> --judge-model <pinned-judge> --no-publish
```

Add `--case <name>` and `--runs 1 --ablation none` for a cheap iteration; confirm changes with the default runs. Codex runs the same cases through [run-codex-evals.ps1](../scripts/run-codex-evals.ps1), which uses `codex exec --json`, maps Bash graders to executed commands, and combines Edit/Write events with SHA-256 file snapshots. Paths are normalized relative to the workspace; additions, modifications and deletions through shell commands count too. A shell write restored before the final snapshot may remain invisible without a file-change event. Supported regex flags are `i`, `m`, `s` and `g`; other flags fail explicitly. Run errors fail the case regardless of its score and skip paid judges. The runner judges `llm` graders with a schema-constrained `codex exec` and reports graders without a Codex equivalent as unscored. On Windows it exercises PowerShell, the path that Claude cases cannot run natively.

```bash
pwsh -File scripts/run-codex-evals.ps1 -Plugin <plugin> -Runs 3 -Model <pinned-model> -JudgeModel <pinned-judge>
```

The manually triggered `Behavioral evals` GitHub workflow uploads reports for either host; it needs the `ANTHROPIC_API_KEY` or `OPENAI_API_KEY` repository secret. Claude has explicit model/judge inputs and a per-plugin cost ceiling. Codex has an optional model input, uses that model for judging too, and has no monetary cost ceiling; an empty input selects the CLI default and is not a pinned-model comparison. Local Codex runs inherit global instructions and skills from `CODEX_HOME`; CI uses a fresh home. Record host, explicit model or default-model limitation, skill revision including dirty content, case, score, available baseline delta and isolation limitations. Repeat runs for a failure or unresolved variability, not an arbitrary quota.

## Evidence freshness

The [provenance script](../scripts/get-eval-provenance.ps1) records Git blob hashes of skills, references and case files. Codex stores the map in each result. The Claude workflow saves it in a sibling `provenance.json`. The maintainer panel uses the same script with `-CheckResults` to compare complete input sets and hashes at the recorded catalog scope. Missing candidates, added references and changed hashes make results stale. Missing provenance or an unavailable check leaves them unbound.

In Claude Code, the repository mod's `/ln-evals` command lists every case as current, STALE, unbound or NOT RUN from `.eval-results/`. Download CI results there first, for example `gh run download <run-id> -D .eval-results/ci/<run-id>`.

## Select affected cases

List the scenario inventory without running models with `git ls-files 'plugins/*/evals/*/prompt.md'`. Each prompt, fixture and set of graders owns the task and its observable criteria.

| Changed input | Cases to review |
|---|---|
| Skill, reference or shared rule | All explicit cases for each consumer and discovery cases that could see it |
| Description, plugin membership or visibility | Positive and close negative selection cases for that candidate set, including competing plugins |
| Case, fixture or grader | That case and comparisons using its old contract |
| Runner or judge mapping | Offline mapping checks and results relying on the changed mapping |

A change to the common contract reaches every skill. Preserve domain cases, record the exact failed action and violated obligation, and mark unexecuted cases NOT RUN. Only run models with explicit permission.

## Discovery and standalone boundaries

Additional cases tagged `discovery` use natural task wording without a skill name. Keep `graders/skill-fired.md` as the expected selection indicator and grade a concrete task outcome separately. Positive discovery requires activation and the applicable Result verdict. A case also tagged `negative` requires `min: 0` and `max: 0` on that indicator; it grades the ordinary requested task without requiring a skill report. Discovery never substitutes for each skill's explicit behavioral case.

For Claude selection checks, use `--ablation none`; two-arm scores exclude the skill-fired indicator and cannot alone establish discovery. Inspect the activation grader for both positive and negative cases. Codex scores the mapped read indicator for discovery cases; explicit-case indicators remain unscored. Successful command output must contain the skill frontmatter and Goal while the command targets SKILL.md; reading a skill is evidence of loading, not proof of following it. Run discovery with the plugin available and record other installed skill/global-instruction contamination. The discovery provenance includes all candidate skill bodies and references in that plugin, since a neighboring description change can affect selection. This is a within-plugin selection check, not proof against every possible installed catalog.

The `standalone` tag makes the Codex runner expose only the explicitly tested skill in the disposable workspace. Claude's standard plugin eval loads the whole plugin; its results alone do not prove singleton installation. Never claim host-independent isolation from a run with other global skills available.

For cross-plugin checks, such as selecting [quality gates](../plugins/implementation-suite/evals/ln-46-discover-quality-gates/prompt.md), [guidance](../plugins/engineering-foundation-suite/evals/ln-91-discover-guidance/prompt.md) or [pipelines](../plugins/delivery-suite/evals/ln-63-discover-pipeline/prompt.md), use Codex `-CatalogScope repository`. This overrides singleton exposure and includes all candidate files in provenance. A plugin-only run cannot establish selection across plugins.

`-Backend wsl -WslDistribution <distribution>` runs the installed Linux Codex CLI with the same workspace-write sandbox when the native Windows shell cannot execute. `-AgentHome <path>` selects an independently prepared authentication/configuration home; it does not provision credentials. Reports record backend, CLI version and catalog scope. Trace-based judges also receive final workspace artifact contents, with unavailable large or binary contents explicitly marked; these are observed files, not model assertions. These options do not establish successful behavior without a completed run.

Keep source authorship, installed revision and active-session discovery distinct. Before evaluating an installed plugin, inspect its effective source path and content against the intended revision; refresh through the host-supported mechanism only when installation changes are authorized. This repository's development checks do not publish or update either client's installed copy.
