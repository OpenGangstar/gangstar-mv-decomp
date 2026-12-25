# WantedLevelManager::update

## Update 2026-12-25: matched (r36-w7, attempts 10 to 13, 13 in total)

`_ZN18WantedLevelManager6updateEd` (0x2ca070, 332 bytes) is exact in `src/game/characters/WantedLevelManager.cpp`, unit `tu-wanted-level-manager`. `update` is the key function of the class,
so the unit now also emits the vtable; it is declared as an extra definition and its bytes and relocations are compared with retail.

| Attempt | Form | Result |
| --- | --- | --- |
| 10 | singletons declared as constant pointers, no local `hud` | 332 bytes, 155 differing; r8 and sl right, block order wrong |
| 11 | empty late calls in the clear request block and in the block behind `level > 0 && !escaping` | 332 bytes, 4 differing; block order right |
| 12 | `decayTimer` is reset before `clearRequested` | `update` exact, but the constructor is not (class with `levelDurations[6]`) |
| 13 | class layout as before (`value32`, `levelDurations[5]`), index `wantedLevel - 1` | `update`, constructor and all other functions exact |

What was missing:

- **Registers.** With `static CHudManager* const s_hudManager` GCC may keep the loaded pointer over the byte store, so no local variable is needed. The pointer then gets a later pseudo register
  than the constant 188, which gives retail's r8 and sl.
- **Block order.** The clear request needs 20.7% and `level > 0 && !escaping` needs 73% and 29%. Both blocks need a call that GCC sees when it estimates the branches and removes later.
  An empty function that is declared `extern template` and called through an inlined function pointer parameter does that. It leaves no code.

**Inferred source.** `WantedLevelTrace` and `trace` are inferred from the block order only; retail holds no trace of them. The original probably had something else there that was empty in the
release build, for example a log or an assertion. The names `clearRequested` and `value32` are descriptive, not the original ones.

Everything below is the research before the match.

## Research before the match

- Symbol: `_ZN18WantedLevelManager6updateEd`, Thumb 0x2ca071. WCH counterpart:
  WantedLevelManager.cpp, though Miami's logic is substantially different.
- Mode: `miami_got_generic_v1`. GOT globals: `g_tweakWantedLevel` (+0x2858),
  `g_tweakedWantedLevel` (+0x1a84), `CHudManager::s_hudManager` (+0x34a4),
  `AchievementManager::s_achievementManager` (+0x950). PLT: `__aeabi_dcmpge`,
  `__aeabi_dadd`.
- Flags: usual Thumb set plus `-fno-rtti`.
- Attempts: 6 (legacy-b, Round 10); budget exhausted.
- Best (this file, attempt 4): 332/332 bytes, non_reloc_diff 158.

## Decoded logic

Fields:

| Offset | Field |
|---|---|
| +4 | level |
| +0xc | cleared together with level |
| +0x1c | start gate |
| +0x20 | double escapeTimes[] (indexed by level) |
| +0x50 | double cooldownTimer |
| +0x58 | double escapeTimer |
| +0x61 | escaping |
| +0x63 | clearRequested |

Wanted meter: `hud +0xbc`, with a byte flag at +0x70.

The control flow in this source is believed exact; only layout and
allocation differ.

## Remaining difference

- **Register swap:** retail keeps 188 in r8, 112 in r9 and hud in sl; ours
  swaps r8 and sl.
- **Block placement:** retail places the cooldown-reset block before the
  escape-reset block, and puts the escape path straight after the
  `level>0 && escaping` test.

Tried without success:
- flat `&&` form
- `__builtin_expect` on `!escaping` or on `escaping`
- an inverted outer condition

The `hud` local (no reload of s_hudManager after the byte store) is
required.


## Diagnosis, worker r21-d24 (no attempt used)

This directory was copied from the uncommitted work of worker legacy-b so that it is not lost. The saved form was rebuilt unchanged
(332 bytes).

The remaining difference is block order: retail has 2 3 4 6 7 11 13 17 10 14 16 5 8 9 15 12. A search with the block reordering
simulator finds no solution while the `level > 0` test keeps its 73% opcode prediction. It finds solutions when that
edge has 50% to 63%, together with 39% for the clear request and the cooldown reset and 29% or 21% for the escape test. The
original source must therefore hide or counter that prediction, for example with a call in the block that follows
(73% and 29% combine to 52.5%). No source form with all these numbers was found, so there is no proposal.

Free recheck 2026-12-25 (not counted): `nonmatching/missions/WantedLevelManager-update-002ca070/WantedLevelManagerUpdate.cpp` in today's `tu-wanted-level-manager`: 332/332, 158 differing bytes.

## Round 29 (r29-w7, no new attempt, still 6)

The saved form was put into the real source file with the unit's flags (332 bytes, same differences) and the block order was searched
again with the frequencies recomputed for each set of probabilities. No single changed probability gives retail's order.
The smallest solutions change two:

| condition layout | changed probabilities |
|---|---|
| saved form (`minimumLevel` test nested) | clear request 21%, `!escaping` 29% |
| saved form | `level > 0` 52% to 63%, `escaping` of the second test 71% |
| `minimumLevel == 0` in the same `&&` | clear request 29%, `level > 0` 52% |
| same | `level > 0` 50% to 63% with one of: start block 21%, end of the escape 21%, `escaping` 61% |
| same | clear request 21%, `!escaping` 29% |

A clear request of 21% means a call in that arm when branches are predicted (39% and 29% combined), for example a helper with several
callers that ends the escape. No evidence for such a helper was found. A named bool for `level > 0 && !escaping` was simulated as well and
does not reach the order with plausible numbers.

## Round 30 (r30-w5): attempt 7

The saved form with an object of the whole function that has an empty destructor (this matched `SpawnZone::HasFreeSlot` and
`NPC::debug`) gives identical bytes: with explicit returns the branch probabilities do not change.

All 512 combinations of "this block starts with a call when branches are predicted" were run through the block order simulator, for both
layouts of the conditions. Only these small sets give retail's order:

- the clear request block and the `minimumLevel` test (both layouts);
- `minimumLevel == 0` in the same `&&`, with a call in the `!escaping` test and one in the block that starts the escape.

So retail most likely has small inline functions in these places that GCC inlines only after the profile, which needs a body larger than the
call and more than one caller. The WCH version has no such helper, and the Miami binary has no symbol for one. No form was justified by that
alone. Attempts: 7 in total.

## Round 31 (r31-w5): read again, no form compiled, 7 in total

The sets of calls found in round 30 need small functions that are inlined after the profile pass. No evidence for them was found.

## Round 32 (r32-w8, 2026-12-25): no form compiled, 7 in total

The other members of the class were read in retail for code that `update` could share. `resetWantedLevel` clears the level, `+0xc` and the
flag of the wanted meter, but it also sets the meter's level, `+8` and `+0x1c`, which `update` does not do. `setWantedLevel`,
`forceWantedLevel`, `storeWantedLevel`, `restoreWantedLevel`, `lock` and `unlock` share nothing with the open blocks. There is still no
evidence for the late inlined helpers that the simulator asks for.

## Round 33 (2026-12-25, r33-w5): attempts 8 and 9, 9 in total

The saved form was placed in today's `WantedLevelManager.cpp` and rebuilt with dumps. The block order simulator, with the corrected block
numbers, gives the real order of all three forms below, so its earlier results for this function stand.

| Attempt | Form | Size | Differing lines |
|---|---|---|---|
| saved | unchanged | 332 | 62 |
| 8 | `forceWantedLevel(0)` for the two places that clear the points and the level (its body stores the two fields in the order of retail) | 340 | 80 |
| 9 | `if (level > 0 && !escaping && minimumLevel == 0) { start; return; } if (escaping) { ... }`, with an explicit `return` at the end of the escape | 332 | 114 |

- Attempt 8: GCC does not inline `forceWantedLevel`, so retail has the two stores in the source.
- Attempt 9: the explicit `return` does not add the early return prediction to the end of the escape (29%, the call alone). The simulated
  solution with 21% there cannot be reached that way. The `level > 0` test keeps its 73%.
- The exchange of r8 and sl is not a result of the block order: it is the same in attempt 9, whose order is quite different. The constant 188 and `hud`
  have the same references. Ours gives `hud` the first register because its pseudo register has the lower number. In retail the constant
  comes first, so there the value of `hud` probably has a later pseudo register than the constant. No source form for that was found.
- Tools checked: early returns (no effect), a shared member function (not inlined), a joined condition (attempt 9).
  Late inlined helpers would fit the simulator, but nothing in the binary shows one.

## Round 34 (r34-w1, 2026-12-25): no new attempt, 9 in total

The saved form was rebuilt unchanged with dumps and aligned with retail. The five call targets agree. There are two separate causes:

- Block order. Ours has the clear request at 39% (early return), `level > 0` at 73%, `!escaping` at 50%. After the escape blocks, ours places the clear request block (3900 of 10000) before the
  common exit; retail places the exit first and the clear request block behind the cooldown code.
- Exchange of r8 and sl (the constant 188 and `hud`), which does not depend on the order.

Tools checked for the block order. The estimates needed are those of rounds 29 and 30 (at least two of them have to change):

- A test that is removed after the profile, two statements for `else if`, a joined `int`, nested against joined tests: these change the 73% of `level > 0` or join it, but leave the clear request
  at 39%. The simulated solutions with only `level > 0` changed also need a call in another block. Attempt 9 is one of these forms.
- Early returns: no effect (attempts 7 and 9). Case labels, search loops, constructors and class arguments: the listing has no such code here.
- Helpers that are inlined late: they fit (a clear request of 21% and `!escaping` of 29% both need a call), but retail shows no second copy of either block. `forceWantedLevel` is not inlined (attempt 8).
- Accessors compared with `> 0`: they give the 73% that is already there.

For the registers: GCC numbers all variables of the source before the constants that appear at the expansion, so any local `hud` comes before 188. Reading `s_hudManager` again does not help,
because the byte store in between forces a reload. This last point is reasoning from the pass order; it was not tested.

## Round 35 (r35-w3, 2026-12-25): no new attempt, 9 in total

The saved form was placed in today's `WantedLevelManager.cpp` (with `levelDurations[6]` from +32 and the flag at +99) and rebuilt with dumps: 332 of 332 bytes, 158 differing, and all five
calls go to the right functions. The two causes of round 34 stand. New is how the exchange of r8 and sl comes about:

- The constant 188 and `hud` have the same cost (5080) and the same 13 conflicts. The register allocator then puts the one with the lower allocno number on its stack first and colours it later. Allocno
  numbers follow the last instruction that uses the value; in `mem[hud + 188]` the second operand (188) is numbered first. So ours gives `hud` r8 and 188 sl.
- Retail needs the reverse. For that `hud` must have at least one conflict more than 188, a lower cost, or a use behind the last use of 188. A temporary that lives only between the load of `hud` and the
  use of 188 would do it, but the listing shows no such instruction. A constant that is made before `hud` works in the wrong direction.

Tools checked for the block order: the rules found for `ScriptCommands::UpdateCheckpoint` in this round (an inlined constructor in front of a call hides the call from the estimates) can only
remove a call from an estimate. This function needs additional ones (21% for the clear request, 29% for `!escaping`), and retail shows no call there. No form was justified.
