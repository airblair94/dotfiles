---
name: mr-review
description: Review a merge request, pull request, branch or working-tree diff against the checks this user always makes. Use when asked to review an MR/PR, look over a diff or branch before pushing, or go through reviewer comments left on an MR.
---

# MR Review

Read-only review. Findings go back to the user; nothing gets edited, committed or posted to the MR unless the user asks for that specific action.

## Steps

1. **Get the diff.** Resolve the target to a base and head:
   - MR/PR number or URL: `glab mr diff <n>` / `glab mr view <n> --comments` on GitLab, `gh pr diff <n>` / `gh pr view <n> --comments` on GitHub.
   - Branch or nothing given: `git fetch origin` then diff against `git merge-base origin/<default> HEAD`, plus uncommitted changes.
   Done when you hold the full file list and every hunk.

2. **Get the intent.** Read what the change is supposed to do: the MR description, the linked ticket, and any `decisions.md`, `plan.md` or spec under `.claude/history/`, `docs/` or `specs/` that covers this work. A recorded decision is settled: raise it again only by citing it and naming the new information that changes it. Done when you can state in one sentence what the MR should do and what is out of scope.

3. **Read around the diff.** For every changed function, open its callers and its siblings in the same module, and search the codebase for an existing thing of the same shape before judging anything new. Judge against what the code actually does, traced through, never against what the names suggest.

4. **Apply every check below** to every changed file. Done when each check is either answered for this diff or clearly not relevant to it.

5. **Verify each finding.** Re-open the code and confirm the failure scenario is real. Drop what does not survive. Run the repo's tests and linters on the changed paths if they are quick; report what you ran and the result.

6. **Report** using the format at the end.

## Checks

### Scope
- **Diff matches intent.** Every hunk serves the stated goal. Flag drive-by renames, reformatting of untouched code, and refactors nobody asked for.
- **Simplest thing that works.** Where the ticket and the existing code disagree, existing code wins. Flag new layers, new files or new abstractions that existing ones could have carried.
- **Removals stay minimal.** Deleting a feature deletes the dead code, its callers, and the tests that asserted it. Tests asserting the feature is now absent are churn. So are renames of test stand-ins that merely mention the removed thing.
- **Deferred work stays deferred.** Cases the user scoped out (often updates/deletes while creates ship first) should not be half-built in this MR.

### Consistency and reuse
This user's biggest concern. Inconsistency and needless new entities are major findings, not nits.
- **Reuse before create.** For each new entity, model, DAO/repository method, provider, helper, error class, transformation or mapping file: search for an existing one. Name the existing one in the finding. A second `NotFoundError` for the same thing is a finding.
- **Layers hold.** ORM/database models stay in the data layer; logic receives entities. Queries live in the data layer, not inline in logic. Objects are built through the same provider/factory pattern as their neighbours.
- **Code lives with its feature.** A function about properties belongs in the properties module, even when the deals module calls it.
- **One pattern per job.** If similar classes use Pydantic, a new plain class or dataclass is a finding (and vice versa). Same for error handling, event emission and config shape: match the neighbours.
- **One source per concept.** One inbound mapping per entity; one place that decides each rule. Flag a value now maintained in two files.

### Naming and comments
- **Names say what is true.** A flag named `created_in_x` that really means "create was attempted" is a bug waiting to happen. Suggest the accurate name.
- **The reason, not the ticket.** File names, fixtures, comments, config `_comment` fields and error messages give the human-readable reason the code is written this way. A ticket key (`ABC-1234`) beside that reason is fine. Flag every place where a ticket key, spec number or task ID stands in for the reason, so a reader would need to look up the ticket to understand the code. Grep the diff for them.
- **Domain vocabulary.** Internal names use this codebase's terms, even when the data is headed to an external system with different terms.

### Tests
- **Tests represent the behaviour.** When application behaviour changes, the tests must change to describe the new behaviour and exercise the new path. Flag a behaviour change whose tests are missing, still describe the old behaviour, or pass without touching the changed code.
- **Deleted tests have a reason.** Deletion is fine when the reason is obvious from the diff (the test covered code that was removed). Otherwise the reason must be stated in the MR description or commit message; flag each deletion with neither.
- **Tautologies, every time.** Flag every test that would pass whatever the code does: asserting a value equals itself, asserting a mock returns what it was told to, asserting a constant or fixture against a copy of itself. These are always at least Major.
- **Each test earns its place.** Flag tests that only exist because a field became required, parity tests that force two paths to match when they are allowed to differ, and tests for debug-only code.
- **Cheapest setup that reaches the unit.** Seed through data-layer helpers rather than full API round-trips, unless the write path itself is what regressed.
- **Regression tests go red without the fix.** A bug-fix test should fail against the pre-fix code.

### Data contracts, events and integrations
- **Real output, produced by running the code.** For changes to payloads, mappings or events, check the message that would leave the system field by field for each affected case. Any example you show is produced by running the actual code path (a test, script or CLI) on input as realistic as the domain allows: plausible names, ids, picklist values and relationships. Label anything you could not run as hand-written.
- **Null and default semantics.** For every new or changed field: is a missing value omitted, sent as null, or defaulted? A default for a value the upstream already sends is dead and can hide bugs. Clearing a value should clear it downstream.
- **Exclusions apply on every path.** A filter (retired roles, ignored types) applied when creating must also apply when updating and removing.
- **Errors surface.** Every caught exception is re-raised, turned into a typed error, or routed to a retry/dead-letter path. Flag every handler that logs and carries on, returns an empty or default value, or passes silently.
- **Unreachable branches.** Gates and validations that now make old code unreachable: say so, and say whether to delete it.

### Hygiene
- **Branch is current.** Based on the latest default branch. Merge-conflict resolutions keep both sides' intent.
- **Only intended files.** No secrets, `.env` files, local config, planning artifacts (`specs/`, `.specify/`, scratch notes) or unrelated untracked files.
- **Checks pass.** Formatter, linter, type checker and pre-commit hooks pass on the changed range. Hooks that only run at commit time count.
- **Temporary code is gone.** Debug prints and local-only switches are removed or gated to local.

## Reviewer comments from others

When asked to go through comments already on the MR: for each thread, say whether it is valid, what the fix is, and the smallest change that addresses it. Check each against recorded decisions first. Draft replies; post them only when the user asks.

## Report format

Rank findings most severe first. One block per finding:

```
[Critical|Major|Minor] path/to/file.py:123 — what is wrong
  Scenario: the concrete input or state that breaks, and what happens
  Fix: the smallest change that resolves it
```

- **Critical**: wrong data, data loss, a broken contract, a secret.
- **Major**: a real bug, a consistency/reuse violation, a missing test for changed behaviour.
- **Minor**: naming, comments, small cleanups.

Close with: checks you ran (commands + results), and a one-line verdict. When only Minor findings remain, say the review loop can stop.
