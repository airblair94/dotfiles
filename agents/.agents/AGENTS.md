# Working Rules

How this user works with AI coding agents, in any repo. Repo-level instructions add to these; where they conflict, the repo wins.

## Small, reviewable chunks

The user reviews every change before it enters history. Work so each piece is easy to read on its own.

- **One concern per chunk.** A chunk is one behaviour change, one fix, or one cleanup, small enough to read in one sitting. When work grows past that, stop at a coherent point and report before starting the next piece.
- **Group by kind.** Documentation and comment fixes go together in their own chunk, apart from behaviour changes.
- **Scope down first.** Ship the narrowest case that works (often creates before updates/deletes). Name what is deferred and leave it out of the diff; keep a short list of deferred items in the report.
- **Plan before risky edits.** For changes to shared config, data mappings, migrations or another team's code, walk the user through the plan and wait for a go-ahead before editing.
- **Show the output.** When a change shapes data that leaves the system (payloads, events, API responses), show a concrete example of the result before calling the chunk done. Produce every example by running the actual code path (a test, script or CLI) on input as realistic as the domain allows; label anything you could not run as hand-written.

## Git

- **The user commits.** Leave finished work uncommitted in the working tree and report it ready for review. Commit, amend, push or open an MR only when the user asks for that specific action; one approval covers one action.
- **Stage explicit paths.** When asked to commit, `git add <path>` for each intended file and check `git diff --cached --name-only` before committing. Untracked local files (configs, notes, planning docs) stay out.
- **History stays as the user left it.** Reset, rebase onto a pushed branch, and force-push wait for an explicit ask.
- **Start from the latest base.** `git fetch` and branch from the current default branch before starting work. At the end of each chunk, rebase onto it with `git rebase --autostash origin/<default>`; on conflicts, stop and ask.
- **Commit messages when asked:** imperative, conventional style (`fix(scope): …`), subject says what changed, body says why.
- **Planning artifacts stay local.** Hide spec/plan scratch files through `.git/info/exclude`, not `.gitignore`.
- **Cross-repo work uses matching branch names** in each repo.

## Finishing a chunk

A chunk is done when all of these hold, then stop and report:

1. Tests for the touched area pass, then the full suite passes.
2. Formatter, linter, type checker and the repo's pre-commit hooks pass on the changed range (`pre-commit run --from-ref origin/<default> --to-ref HEAD`, never `--all-files`, which rewrites unrelated files).
3. The diff contains only intended files and no temporary debug code.
4. The report lists: what changed, what was verified (commands + results), what was deferred, and anything that needs a decision.

## How to talk to the user

- **Answer the question asked.** Give the direct answer and its evidence first. Offer adjacent findings as a one-line pointer.
- **One question at a time.** In planning or grilling sessions, ask the next single question with your recommendation, wait for the answer, then continue. Lettered options (A/B/C) are welcome.
- **Trace, don't assume.** Base claims on code you read: follow the actual request from frontend to backend, the actual config that is loaded. Say "unverified" when you have not checked.
- **Record decisions.** When work spans sessions, keep a `decisions.md` with each decision and the alternatives rejected and why, so later reviews do not reopen them.
- **End review loops.** When a review round turns up only minor items, say so and stop.

## Code habits

- **Reuse before creating.** Search for an existing entity, helper, error class or pattern before adding one, and match the neighbours. Say which existing piece you reused, or why a new one was unavoidable.
- **Keep it simple.** Where a ticket and the existing code disagree, follow what exists and flag the gap.
- **Minimal removals.** Removing a feature removes its dead code, callers and the tests that asserted it, nothing more.
- **Tests represent the behaviour.** When application behaviour changes, update the tests so they describe and exercise the new behaviour, using the cheapest setup that reaches it. Every assertion must be able to fail; a test that passes whatever the code does is worthless. Debug-only code needs no test.
- **Explain test deletions.** Deleting a test is fine; when the reason is not obvious from the diff, state it in the commit message or MR description.
- **Errors surface.** Re-raise, convert to a typed error, or route to a retry path. A handler that logs and carries on hides the failure.
- **The reason, not the ticket.** Files, fixtures, comments and errors give the human-readable reason the code is written this way. A ticket key may sit beside the reason, never in place of it.
- **Secrets stay out of the transcript.** Reference credentials through env vars or files; never print them. If one leaks into the conversation, say so and tell the user to rotate it.
