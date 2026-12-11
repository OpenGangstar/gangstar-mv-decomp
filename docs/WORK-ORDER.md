# Reuse-first research workflow

Use West Coast Hustle's related-function selection and bounded attempts
within the current research task. No gameplay area has a completion gate.

1. Review existing exact comparisons and unintegrated evidence.
2. Prefer a selected function with a verified relative and a clear question.
3. Establish compiler settings and types for a small representative.
4. Preserve useful near matches with exact differences.
5. Revisit stalled work when new evidence changes the next experiment.

Select by origin=game in config/functions.tsv. Engine and third-party
entries remain in the full catalogue for context and carry excluded status.
Check both the original symbol indices and the committed assembly index.

Use a first-pass budget of six candidate compile/compare iterations.
Three materially different forms yielding identical unmatched output are
a reason to stop and diagnose. Save the candidate under nonmatching/<area>/
with its reproduction command and next hypothesis. File deletion and
approximate similarity earn zero progress.

Keep compiler/environment failures separate from source hypotheses.
Respect the task's selected-function boundary and stopping condition.

## Publish independent research checkpoints

A useful research result does not need to become a complete byte match before
it can be committed. West Coast Hustle follows this in both its work order and
its history: commit `e79ce4767a90bd42bac91775f5487df1110b0be4` preserved the
unmatched ComputeShortestPath and executeCommand candidates, and
`8c580b12059137c1675a792139a152aa20efe683` updated a parked candidate before
its later match. Use that checkpoint workflow here.

- Use at most six evidence-driven source compile/compare iterations in a normal
  first pass per function. Stop earlier after three materially different forms
  produce identical unmatched bytes, or when there is no supported next
  experiment. A related family's progress must not hold the parked function.
- Preserve the best source or header projection under `nonmatching/<area>/`,
  its exact input basename where the compiler needs it, reproducible flags and
  command, measured differences, attempt history, uncertainty and next concrete
  hypothesis. Retain the original assembly and leave the function unmatched.
- Review and publish that checkpoint as a small commit/PR after its applicable
  checks pass. Do not wait for unrelated functions to match or combine every
  worker's result into a single promotion batch. A measured improvement may be
  published as another explicitly uncredited checkpoint.
- Keep nonmatching attempts outside the normal verification registry, recorded
  matching evidence and progress credit. Never promote a similarity score or
  a private provisional result into a published match.
- Separate compiler/environment failures from source hypotheses. Preserve the
  actual diagnostics, park the affected build if needed, and continue eligible
  research. An environment failure does not block an otherwise independent
  source-and-notes checkpoint with unchanged normal build inputs.

Research checkpoints run the standard test, repository and progress checks,
plus checks relevant to their changed paths. CI must pass before merging.
When registered source, compiler settings, verification tools or recorded
matching evidence change, the full retail record/build and regression gates
still apply before match promotion. Do not weaken those gates to publish a
research checkpoint; keep its scope independently verifiable instead.

## Review every completed worker handoff

A finished worker run is a handoff, not proof that its work is integrated.
The coordinator reviews the actual files or branch diff and records an outcome
in `DECOMP_TASKS.md`: integrated locally, published with commit/PR, parked as
nonmatching, returned for correction, superseded, or evidence/review only.
Record the target, source paths, verification limits and next action. Link the
publication when it exists. Repeated runs by one worker are not separate Git
branches. Shared-worktree edits need review and acceptance even when no
checkout or cherry-pick is required; separate worktree changes must be applied
explicitly. Do not silently discard completed source while assigning new work.
