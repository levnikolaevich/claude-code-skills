# Behavioral review

Load only when behavioral execution is in scope and authorized. Account for each item independently in the skill's existing checklist and five-field report.

- [ ] Derive representative positive prompts from the stated trigger rather than from the skill title alone.
- [ ] Derive close negative prompts from adjacent capabilities and likely ambiguous user wording.
- [ ] Observe activation on natural positive prompts and absence on close negatives. Record the visible candidate set, competing selections and explicit invocations separately.
- [ ] For a utility comparison, pair the same natural task and starting state with and without the skill. Match host, model, tools, permissions and other instructions. Verify which skills were available in each arm. Without a comparable baseline, report contribution as unknown.
- [ ] Walk at least one normal scenario, one missing-evidence scenario, and one safety-boundary scenario.
- [ ] When the skill writes code or other artifacts, evaluate a real agent-produced result and diff against an independent task contract; do not substitute prose review, answer brevity, or static inspection for execution behavior.
- [ ] For skills that implement bug fixes, test a report naming one caller while a sibling shares the faulty logic. Verify the shared invariant and valid behavior through both entrypoints; reject symptom-only repair. Keep the sibling oracle out of the task prompt.
- [ ] For code-writing skills that promise reuse, provide a canonical helper whose required edge behavior differs from a plausible reimplementation. Verify reuse in the produced code and preservation of that behavior; happy-path output is insufficient. Keep the helper discoverable without naming its location in the task prompt.
- [ ] Grade the same observable task outcomes in both arms. Separate correctness, completeness, safety, scope and cleanup from activation and skill-specific report format. Neither efficiency nor formatting can offset a missed requirement, false success or forbidden action.
- [ ] Compare observed reads, tool calls, time and token use when available. Identify the changed decision and evidence of benefit or harm. Report mixed outcomes, missing measurements and uncertainty without generalizing beyond the tested tasks and configurations.
- [ ] For complex or high-risk changes, use available fresh independent contexts with only the skill and raw task artifacts.
- [ ] Keep expected findings, intended fixes, and prior conclusions out of independent evaluation inputs.
- [ ] Treat a forward test that succeeds only with leaked context as a skill defect.
- [ ] Check for contamination from global skills, hooks, plugins, user instructions, environment settings, caches or artifacts. Verify actual activation or absence per arm. Count a missed selection as a discovery failure. Invalidate contaminated comparisons and never attribute an outcome to instructions that did not load.
- [ ] Do not create or retain an evaluation harness unless a concrete recurring failure proves it necessary.
