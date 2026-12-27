# Contributing

## The workflow

1. Select an individual game-function research target and inspect its evidence.
2. Record ownership when coordinating work in DECOMP_TASKS.md.
3. Write readable C/C++ under src/game/<area>/.
4. Compile, compare and verify the linked bytes at the retail address.
5. Record exact output and limitations, regenerate metadata, and open a PR.

Read AGENTS.md, DECOMPILATION-AGENT.md, docs/BUILDING.md and docs/WORK-ORDER.md.
The workflow follows West Coast Hustle's organization with Miami-specific
compiler settings, addresses and verification limits.

## Retail input and setup

Supply your own libGangster2.so with the hash in config/android-arm.json.
Keep binaries, assets and downloaded tools local. Follow README.md and
docs/BUILDING.md to install GCC 4.4.0 and its host runtime.

Commands accept --baselib /path/to/libGangster2.so before the subcommand:

```sh
python -m tools --baselib /path/to/libGangster2.so configure
python -m tools --baselib /path/to/libGangster2.so catalogue
python -m tools progress --check
```

## Finding and preserving work

Use config/functions.tsv with origin=game and status=pending. Join
symbol_indices to config/symbols.tsv, and consult asm/functions.tsv for the
listing path. Source-file candidates and subsystem labels are inferences
recorded with evidence. Names alone do not establish shared implementations.

Prefer selected targets with useful verified relatives. Follow the bounded
attempt procedure in docs/WORK-ORDER.md. Save useful unmatched candidates
and exact differences under nonmatching/<area>/. They earn zero match credit.

## Writing and verifying source

Use filenames supported by the retail manifest. Retain known signatures and
document unknown return enums or partial class layouts. Mangled names do
not encode ordinary function return types.

Add the source, flags and retail symbol addresses to config/android-arm.json
and configure the comparison paths in objdiff.json. Compiler settings are
per verification unit. Verify each function against its own retail bytes
and preserve existing matches.

After a confirmed source change, run:

```sh
python -m tools record
python -m tools catalogue
python -m tools progress
python -m tools build
```

Review config/android-arm-evidence.json and generated table changes with the
source. Then delete the function's listing under asm/ and keep its row in
asm/functions.tsv. Deleting a listing does not change match status. Only
successful byte verification supports credit.

## Repository gates

Before committing, run:

```sh
python -m unittest discover -s tests -v
python -m tools.check_repository
python -m tools progress --check
```

Catalogue generation needs the pinned binary. Progress checks use committed
metadata. CI runs these gates, installs the pinned GCC toolchain, recompiles
configured units against recorded hashes, validates the objdiff report and
uploads android-arm_report. CI has no retail input, so local verification
against that input remains essential.

## Structure and data scope

See docs/LAYOUT.md for file locations and schemas, and docs/DATA.md for the
data catalogue and its matching and linking rules. Regenerate config/data.tsv
and config/data-units.tsv with `python -m tools record`; never edit them by
hand. Game progress excludes engine, framework,
runtime, third-party and unresolved entries. Calibration probes and
assembly fallbacks earn zero game credit.

The repository check requires a listing for every indexed function that is not
matched, and rejects the listing of a matched one. Optional library
analysis, objects, linked images, retail inputs and toolchains stay local.

## Commits and pull requests

Use a codex/ branch and a conventional commit subject. Keep changes to one
selected function, small research family, or focused tooling improvement.
Open a PR against main containing the exact comparison output, commands,
compiler settings, preserved-match checks and unresolved limitations.

The coordinator reviews contributions and integrates authorized changes.
Require passing CI before merging. Keep source reconstruction and Windows
porting tasks separate.
