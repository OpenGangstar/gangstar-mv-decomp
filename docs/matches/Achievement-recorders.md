# Achievement stat-event recorders

Four centrally reserved game functions, classified under meta, match their
complete 48 linked code bytes on the first GCC4.4 candidate. Raw object calls
remain unresolved and are not byte-exact. Helper code, data and complete units
remain uncredited; coordinator integration and its full gates are separate.

| Method | Thumb address | Complete bytes | Observed Miami operation |
| --- | --- | ---: | --- |
| recordJump(int) | `0x2cd23d` | 12 | `setMaxStat(16, value)` |
| recordDrift(int) | `0x2cd249` | 12 | `setMaxStat(15, value)` |
| recordVehicleSpeed(int) | `0x2cd28d` | 12 | `setMaxStat(14, value)` |
| recordBadgesEscaped(int) | `0x2cd4d1` | 12 | `incrementStat(21, count)` |

## Verified WCH lead and Miami differences

The clean WCH checkout is pinned at
`69988911f45f44aa0abe5305ed57be7161e1d984`. Its generated
`config/functions.tsv` classifies all four corresponding functions as
game/meta/matched. `config/matches/achievements.json`,
`docs/matches/achievement-stat-core.md` and
`docs/matches/achievement-recorders.md` record their verified source in
`src/game/meta/Achievements.cpp`. The WCH bodies are 16, 24, 16 and 16 bytes.
The source adaptation retains its MIT copyright and complete notice in the
new adjacent `src/game/meta/WCH-LICENSE.txt`.

Miami's actual drift body has one call and no additional counter increment;
WCH also increments stat 43. Miami's escaped-badges counter is 21; WCH uses
22. These changes come from fresh Miami disassembly and call graphs, not
inferred correspondence. Jump's 16, drift's maximum 15 and speed's 14 agree.
The integer IDs remain observed constants; this work does not reconstruct
the original enum declarations or the stats tables.

## Full fresh target and dependency context

`build/achievement-recorders/mcp.json` contains fresh actual Ghidra MCP
identities, full disassembly, decompilations, caller/callee lists, memory
reads and outgoing references for every instruction of all four targets,
both direct helpers and related stat lookup/update functions. All four
12-byte target reads, and the helpers' complete ELF spans, equal independently
loaded bytes from the SHA-pinned Miami library. The raw evidence and hashes
are in `retail-evidence.json`.

Each target consists of push, input-to-third-argument move, constant second
argument, one direct Thumb BL at offset 6 and pop. `this` passes unchanged.
No target reads manager fields or global data. Fresh complete contexts for
all five direct callers are in `mcp-callers.json`: Player::jumpFinished (52),
Player::driftFinished (56), Vehicle::Update (2,072),
WantedLevelManager::update (332), and Item::add (384 bytes), plus the
four-byte Stat getter. Their instruction references and complete raw reads
are retained. The void method ABI view follows the verified WCH declarations
and agrees with Ghidra's target decompilations and observed call sites.

Two direct Thumb dependencies remain retail imports:

| Dependency | Thumb address | Complete ELF bytes | SHA-256 |
| --- | --- | ---: | --- |
| setMaxStat(int,int) | `0x2cd1f9` | 68 | `76be3254bf3d0082f174d9827dcb719e2f31d19fc220e34b10bc0cab3a96fa15` |
| incrementStat(int,int) | `0x2cd419` | 40 | `bc74399d8c5f922b7a922233a8b892b48ccc5403e1ce68fd8830a4382c14ec7c` |

Both spans are free of effective retail relocations. Ghidra's instruction
bodies exclude their trailing literal data (and, for setMaxStat, alignment),
so the independent ELF sizes and full-span hashes are authoritative. The
helpers reference the actual stats storage through GOT context and call
updateStat; none of that implementation, storage or global layout is emitted
or credited by this wrapper unit. No helper stub is supplied.

## Source and verification

`src/game/meta/AchievementRecorders.cpp` uses a method-only manager ABI view
and the four ordinary backend calls. It accesses no class fields, allocates
no manager object and claims no class size or hierarchy. The two backend
methods have declarations only. `build/achievement-recorders/proposed-unit.json`
pins their exact retail identity and uses the established GCC4.4 Thumb/PIC
flags with `-mtune=xscale`. The successful isolated specification is preserved
as `build/achievement-recorders/candidate-1/proposed-unit.json`.

After the explicit coordinator gate, the existing strict Thumb-call verifier
validated every original object relocation and helper import identity.
Each selected function has one canonical REL `R_ARM_THM_CALL` at offset 6.
Ordinary GNU ld resolved all four calls at their original addresses, with
complete selected linked spans equal to retail. The declaration-only binding
object contains no allocated helper bytes. Raw-object objdiff is **99%** for
each method; linked-file objdiff is **100%** for each. All four raw symbol
hashes and the differing retail hashes are explicitly retained in
`candidate-1/comparison.json`; no raw-byte match is claimed.

The isolated command was:

```text
python build/achievement-recorders/verify_candidate.py candidate-1
```

It exited zero and printed:

```text
OK _ZN18AchievementManager10recordJumpEi: 12 bytes at 0x2cd23d (object relocations validated; linked bytes exact)
OK _ZN18AchievementManager11recordDriftEi: 12 bytes at 0x2cd249 (object relocations validated; linked bytes exact)
OK _ZN18AchievementManager18recordVehicleSpeedEi: 12 bytes at 0x2cd28d (object relocations validated; linked bytes exact)
OK _ZN18AchievementManager19recordBadgesEscapedEi: 12 bytes at 0x2cd4d1 (object relocations validated; linked bytes exact)
```

The GCC driver printed one transient child heap failure and retried
internally before returning zero; no wrapper/compiler candidate retry was
needed. The exact source, records, object/linked images, zero-byte dependency
declarations and both real worktree objdiff reports are retained in
`candidate-1/`. The compiler gate was explicitly released after all processes
terminated. No shared header, root configuration, registry, commit or push was
changed by this worker. The source remains a partial method ABI view and does
not establish original class storage, stat enum definitions or full linkage.


## Coordinator integration

Independent source and original-output reviews passed. The complete retail
record preserves 116 previous verified functions and verifies all thirteen
new selected functions (266 bytes): 129/8,045 game functions and
4,842/918,742 code bytes. Data and complete-unit credit remain zero. Previous
unit settings, existing database rows and preserved zero-credit near matches
remain unchanged. Full repository rebuild and integration gates follow.

The coordinator independently retrieved selected bytes, disassembly,
function metadata and calls through live MCP. Confirmed selected facts were
appended to existing Ghidra instruction comments and read back exactly;
local capture is build/accessors-stat-serializers-mcp-annotations.json.
Partial types and other documented uncertainties were not promoted into
unverified signatures or complete layouts.
