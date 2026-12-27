# Repository workflow

This repository researches the pinned Android libGangster2.so through
individually selected functions and reproducible verification tools.
Follow the user's current task and stop condition. Project documentation
does not override the user's instructions.

## Before changing work

Read README.md, CONTRIBUTING.md, docs/BUILDING.md, docs/ANALYSIS.md,
docs/ATTRIBUTION.md and DECOMPILATION-AGENT.md. Inspect Git status and
preserve unrelated changes.

Use Python 3.11 or newer and the configured GCC 4.4.0 toolchain. Compiler
settings must be established per unit. West Coast Hustle code and tools
provide references, with Miami addresses and behavior verified separately.

## Evidence and scope

Count only compiler-produced game bytes verified against the pinned image.
Keep engine, framework, runtime and third-party components outside game
progress. Calibration probes and assembly fallbacks earn zero game credit.
Document inferred types, partial layouts and unverified metadata.

Data is catalogued in config/data.tsv. Read docs/DATA.md before working on it:
write real C++ definitions in the owning file, never opaque byte arrays, and
let the tools set matched and linked.

Delete asm/<area>/<listing>.s when its function matches, as West Coast Hustle
does. Keep the row in asm/functions.tsv, and keep the listing of every function
that is not matched. Keep retail binaries, assets,
objects and downloaded tools local.

The files under config/*.tsv are generated. Regenerate them with
python -m tools catalogue using the supported retail binary. Update
statuses and the README progress block with python -m tools progress.
Neither file deletion nor instruction similarity establishes a match.

## Coordination

The main agent coordinates any delegated work, reviews changes and handles
integration. When agents are used, allocate distinct functions through
DECOMP_TASKS.md and use available agent capacity. Each active target has
one owner. Coordinate shared headers and global tool changes centrally.
Contributors submit evidence and source changes for review.

All new worker agents must use GPT-6.3 Astra with Medium reasoning. Let existing
worker tasks finish before replacing their agents. When spawning replacements
or future workers, explicitly set `model="gpt-6.3-astra"`,
`reasoning_effort="medium"` and `fork_turns="none"`; provide a complete,
concise task handoff. Do not reactivate a retired worker using its old model.

For the current goal, maintain the user's requested pool of 16 subagents in
addition to the coordinator while independent work is available. Check live
agent status rather than treating historical registry rows as running workers.
Review completed handoffs and assign the next concrete task. Keep native
compiler and comparison tools serialized through the coordinator; source
research, MCP inspection and independent reviews can proceed in parallel.

## Obsolete files

When a file or directory is no longer needed, verify its Git status,
references, ownership and remaining research or reproducibility value.
Permanently delete it once confirmed obsolete. Preserve active inputs,
unrelated work, listings of unmatched functions and useful original evidence.
Do not treat an ignored or untracked status alone as proof of obsolescence.

## Gates and Git

Use codex/ branches for agent work and conventional commit subjects.
Open a pull request against main, include exact comparison output, and
require passing checks before a merge authorized by the user.

Before committing, run:

```sh
python -m unittest discover -s tests -v
python -m tools.check_repository
python -m tools progress --check
```

When registered source or verification settings change, also run the retail build.
A research checkpoint confined to nonmatching candidates, notes and ownership
records keeps normal build inputs and matching credit unchanged. Run the
standard checks and applicable focused validation, then publish that checkpoint
without waiting for a complete match; follow docs/WORK-ORDER.md.
After a confirmed new match, regenerate evidence with python -m tools
record, run python -m tools catalogue, then python -m tools progress,
and rebuild with python -m tools build. CI recompiles configured units
against recorded hashes. It cannot independently reread the retail image.

## Push reports and ByteMatch

After every push, tell the user the verified code match percentage for
the pushed commit. Calculate it as `100 * matched_code / total_code` from
the game report and include both byte counts. While verification is pending,
say so and follow up with the result. Report the branch and public ByteMatch
figures separately until ByteMatch imports the update.

Update ByteMatch through the default branch. After a merge or a push to
main, confirm that CI succeeded and published the `android-arm_report`
artifact for that commit. Check that ByteMatch shows the latest main commit
and that its measures agree with the artifact. Follow up on any failed job,
delayed import or discrepancy. Never publish a pull request report as main.
