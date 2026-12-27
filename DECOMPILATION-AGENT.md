# Selected-function research procedure

Follow AGENTS.md, CONTRIBUTING.md and the user's research scope.

## Select and claim

Use config/functions.tsv with origin=game and status=pending as the
research queue. Consult docs/WORK-ORDER.md. Confirm the target's symbol,
address, size, instruction mode and attribution evidence before changing
source. Record ownership in DECOMP_TASKS.md when coordinating work.

## Analyze

Read the annotated assembly and related verified source. Consult the full
symbol map and source markers. Separate observed field accesses from
inferred types or layouts. Ghidra can supply cross-references when available.
Names and reference-project similarities are evidence to investigate.

## Compile, compare and verify

Write readable C/C++ under src/game/<area>/ and configure the isolated
unit in config/android-arm.json and objdiff.json. Compile candidates with
the established compiler. Change source or flags only with a testable
hypothesis. Never patch compiler output or substitute inline instruction
sequences for the reconstruction.

Use python -m tools record only after reviewing the target and settings.
It compiles, verifies object bytes and linked placement, and records retail
hashes. Review the changed evidence. Then regenerate catalogues and progress
and run python -m tools build. Compare configured objects in objdiff.

Record exact output and limitations in docs/matches/ for new experiments.
Preserve earlier evidence in docs/MATCHES.md. A function-body comparison
does not establish complete class layout, original return enums, exception
settings or unwind metadata.

## Bound investigations

Use a default first pass of six candidate iterations. Stop earlier if three
materially different candidates produce identical unmatched bytes. Preserve
the best source, flags, exact differences and next hypothesis under
nonmatching/<area>/. Grant zero match credit. Revisit with new evidence or
an explicitly bounded experiment.

Review and publish useful nonmatching source and findings as independent
checkpoints under docs/WORK-ORDER.md. Do not make a stalled function or a
separate environment repair hold up every reviewed worker handoff. A checkpoint
earns no match credit; later promotion still requires all exact-byte gates.

## Integrate

Review affected existing matches and run all repository gates. Delete the
assembly listing of each matched function and keep its index row. Update the function registry and include exact
verification output in the pull request. Report failures and unverified
metadata plainly. Stop at the selected research task's completion condition.
