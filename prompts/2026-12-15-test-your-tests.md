# Prompt a Day · 2026-12-15 · Test your tests

Free shipping starts at $50. Your tests check $49 and $51. Both pass, even after someone changes `>=` to `>`. What’s your version of the missing $50 test?

## Prompt

```text
Evaluate this repository’s unit tests using first-order mutation testing. Inventory the full unit suite, measure its baseline wall-clock runtime, and quantify fault detection for a bounded sample of production code. Return a one-page scorecard and a minimal regression test for the highest-impact confirmed miss.

### 1. Inspect the project and recommend a setup

Start with read-only discovery. Identify the language, runtime version, package manager, lockfile, unit-test framework, existing mutation configuration and repository execution rules. Inspect the project’s scripts and CI configuration. Distinguish missing unit-test dependencies from a missing mutation runner. Assume an ordinary developer checkout. No preconfigured sandbox or mutation tool is required.

Use a supplied module, test command, report or time budget when available. Otherwise select one module with a documented contract and a fast, focused test command. Estimate the number of test runs. State when elapsed time is unknown.

Recommend one setup for this project. Prefer a compatible runner already configured. Otherwise evaluate StrykerJS for JavaScript or TypeScript, mutmut for Python, PIT for Java or cargo-mutants for Rust where applicable. Verify compatibility with the actual framework, runtime and package manager using project metadata and current official documentation when accessible. A language match alone is insufficient. If compatibility is uncertain or setup costs exceed the value of a small sample, recommend manual mutation using the native test runner.

### 2. Ask for approval and handle setup

Before installing anything, running tests or modifying files, use the agent’s native user-question tool (such as AskUserQuestion or request_user_input) to present a concrete plan. If the tool is unavailable, ask in chat. In unattended sessions use review-only mode.

State the selected module, recommended tool, reason for the choice, exact commands and working directory. Identify downloads, dependency or lockfile changes, temporary source edits and any persistent changes. Prefer project-local or temporary installs. Explain how to remove any added tooling. Use the repository’s package manager and verified package names. Never invent flags or assume a package runner will use a local copy.

Ask “Which mutation-testing setup should I use?” Put the recommended option first and include only applicable choices. Substitute actual tool and package names.

- Use the existing runner and execute the focused experiment.
- Install and configure the recommended runner, verify it and execute the experiment.
- Use the existing unit-test runner with temporary manual mutations and no new packages.
- Review only. Inspect existing tests and reports and propose mutations without executing them.

If the unit tests themselves need dependencies, include those prerequisites in the relevant choice. Wait for the selection. Use prior explicit approval when it already covers the same plan. If local execution is prohibited, offer a supported remote environment where available. A review-only run must skip installation, test discovery commands, execution and edits. Provide exact proposed diffs and commands where verifiable. Leave unmeasured results unknown.

For an approved install, perform the setup, verify the resolved version and confirm the runner can discover the intended tests. If setup fails, explain the specific error and recommend the smallest remedy. Ask again only if the alternative requires additional permission. Never silently install globally, change CI, use production credentials or publish results.

### Mutation model

A first-order mutant is a variant of the implementation containing one deliberate change at one source location. Execute the same tests against the original implementation and each variant. A mutant is killed when a previously passing test reproducibly fails because of the change. A mutant survives when the selected tests still pass. Execution coverage alone cannot establish whether assertions detect a behavioral change.

Example contract — shipping is free when total >= 50. Replacing >= with > preserves the results at 49 and 51 but changes the result at 50. A test asserting zero shipping cost at 50 distinguishes the implementations. Verify the expected result against the documented contract before treating a difference as a defect.

### 3. Identify the suite and sampling frame

Inspect contributor instructions, CI workflows, package manifests, runner configuration, test directories and fixture setup. Resolve wrappers to the actual runner. Record the revision, working directory, full unit-suite command and focused test command. Separate unit tests from integration and browser tests.

Use runner discovery or a structured report to count test files and individual cases. Count parameterized cases as the runner collects them. Separate executed, skipped and disabled cases. If only file counts are available, report the case count as unknown.

Select one module with consequential, externally observable behavior and a verifiable contract. Review callers, tests, fixtures and mocks. Before sampling mutations, enumerate the distinct required behaviors, including boundary conditions, with file and line references. Derive requirements from specifications, contracts and callers independently of existing assertions.

### 4. Establish the baseline

Run the approved baseline against unmodified code. Use the full unit suite only when included in the approved plan. Verify that the selected tests execute the intended implementation and that the runner collects the expected cases. Record the environment, worker count, cache state, exit status and elapsed time from process launch to exit.

For short runs, warm up once and report the median and range of three comparable runs. For expensive suites, use an identified comparable CI result if available. Report focused-suite time, full-suite time and mutation campaign duration separately. If the baseline is unstable, isolate a repeatably passing subset and restrict subsequent claims to that subset.

### 5. Generate and execute mutants

Use the approved runner or generate mutations manually. Restrict mutations to production code in the selected module. Record the invocation, operators, selection strategy and exclusions. Default to one worker.

For manual mutations, use the existing test runner. Preselect 5–12 distinct, applicable mutations, or fewer if the module has fewer meaningful sites. Include multiple operator classes where applicable.

- Replace an inclusive comparison with an exclusive comparison.
- Replace a predicate with a constant true or false result in separate trials.
- Remove one operand from a compound condition.
- Substitute an incorrect default for an empty input.
- Remove a required state transition or reorder dependent operations.

Prefer the mutation runner’s temporary workspace or a temporary copy of the module. If the approved plan uses in-place edits, record the initial working-tree state and preserve the exact original contents of each target file, including uncommitted changes. Skip files under concurrent modification.

For each trial, start from the same recorded baseline. Use a syntax-aware transformation or an exact source replacement that matches once. Verify the diff contains only the intended mutation. Keep tests and configuration fixed. Rebuild affected artifacts or restart the runner to avoid stale code. Record the mutant ID, source location, original and replacement expressions, executed cases, failing assertions, exit status and elapsed time. After each trial, including failures or interruptions, discard the temporary variant or reverse only the edits you made. Before restoring a file, verify it still matches your variant. If another edit appeared, stop and preserve both versions for reconciliation. Never reset or stash the user’s work. Verify restoration before the next trial.

### 6. Classify outcomes and validate gaps

Assign each mutant exactly one outcome. Separate reliable kills, confirmed misses on executed code, confirmed misses on uncovered code, equivalent variants, invalid builds, timeouts, flaky outcomes, infrastructure errors and unresolved cases. Preserve the runner’s original classification alongside the reviewed outcome.

For each survivor, construct a valid input that produces a contract-relevant difference between the original and mutated implementations. Check reachability, input normalization, mocks and downstream transformations. Distinguish missing execution from insufficient assertions. For uncovered code, verify the behavioral difference independently. Classify a mutant as equivalent only with evidence that no valid input can distinguish it. Otherwise mark uncertain cases unresolved.

Rerun confirmed survivors against the full unit suite when approved and feasible. A focused-suite survivor killed by another unit test is a full-suite kill. Keep denominators scoped to the tests actually executed.

For the highest-impact confirmed miss, provide a minimal test in the project’s existing style. When authorized, verify it temporarily against both versions. It must pass on the original and fail on the mutant for the expected reason. Remove the temporary test afterward unless the user requested keeping it. Preserve the initial scores. Report any measured post-fix results separately. If no miss is confirmed, state the evidence limits.

### 7. Produce the scorecard

Display three measures with their scope, raw counts, denominators and data source. Round percentages to one decimal place. Mark unavailable scores and zero denominators as unknown.

1. Size and breadth. Report full-suite case count, file count and skipped cases. For the sampled module, calculate breadth = 100 × required behaviors explicitly asserted / identified required behaviors. Include the behavior checklist and count each behavior once. Leave breadth unscored if the contract is ambiguous.

2. Runtime. Report baseline wall time, sample count and range. If a documented or supplied budget applies to the same workload and environment, calculate runtime score = 100 × min(1, budget / median elapsed time). Cite the budget. Otherwise report raw timing only.

3. Fault detection. Let K be reliable kills and M be confirmed behavior-changing misses, including uncovered mutants. Calculate miss rate = 100 × M / (K + M) and detection score = 100 × K / (K + M). Show a labeled outcome strip, counts for all excluded categories and the total number attempted. Report tool-native scores separately when definitions differ.

Keep the three dimensions separate. State the sampling limitations. The sampled miss rate does not estimate the proportion of production defects that escape detection.

Below the scorecard, include the most consequential mutation diff, distinguishing input, expected and observed outputs, proposed assertion and reproduction commands. Use a standalone printable HTML report when permitted, otherwise a compact Markdown report. Label every visual encoding in text.

Close with a tooling recommendation based on setup effort, runtime and useful findings. State what was installed, what remains on disk and whether the initial source state was restored. Include the exact command to repeat the focused run. If setup was temporary, include the setup command as well.
```

## Reply

What was the smallest change your tests missed?
