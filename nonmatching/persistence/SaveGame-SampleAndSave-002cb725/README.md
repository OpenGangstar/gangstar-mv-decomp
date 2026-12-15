# SaveGame::SampleAndSave(const char*) — near match, not credited

- Symbol: `_ZN8SaveGame13SampleAndSaveEPKc`, Thumb entry 0x2cb725, 1,744 bytes
  (retail extent [0x2cb724, 0x2cbdf4); literal islands at +0x2cc and +0x68c).
- Source: `SaveGameSampleAndSave.cpp` = prior private C1
  (`persistence_next_63/sample-save-c1`, SHA-256 a38757f0...6271 before the
  license-path header edit), reviewed by `world_next_63/peer-sample-save-c1`.
  Adapted from pinned WCH `src/game/persistence/SaveGame.cpp:300-433` at
  69988911f45f44aa0abe5305ed57be7161e1d984. Miami has 27 WriteBlock sites
  (WCH 21), FourCC block ids, `s_isEndGame` set first, and the
  interlock/ammo/weapon/collectible sections.
- Flags (GCC 4.4.0): `-O2 -march=armv5te -mthumb -fpic -ffunction-sections
  -fdata-sections -fno-rtti -fno-exceptions -fno-unwind-tables
  -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fstack-protector`
- External functions (symhash): GSLoading::isGameLoaded, FileStream C1/IsValid/D1/Close,
  DataStream C1, Persistence::SetDataStream/WriteBlock, AchievementManager::Stat::getValue,
  getAchievementFromID, StoryManager::getInstance, Mission::getMissionMasks,
  ScriptManager::getInstance/getScript, Script::getParent/getState,
  WeaponManager::getAmmo/getWeaponInList, Weapon::isLocked/getClip/getClipSize,
  Item::getId, PLT __stack_chk_fail.
- Reproduce: add unit `savegame-sample-and-save` with these flags and run
  `tryunit.py <worktree> savegame-sample-and-save --measure` (GOT user: diagnostic only).

## Attempts (`--measure`)

| # | Form | Size | Non-reloc diff bytes | First |
|---|------|------|----------------------|-------|
| 1 | C1 as reviewed | 1732 vs 1744 | 995 | +0xc |
| 2 | all loop conditions written in reversed operand order | 1732 | 995 (byte-identical object) | +0xc |
| 3 | one function-scope `int i` shared by the int loops | 1732 | 995 (byte-identical object) | +0xc |
| 4 (round 3, current source) | stat/achievement counts read through inline static accessors, collectible end through an inline `getEnd()`, interlock bound written as a direct `end - begin` | 1732 | 993 | +0xc |

Attempt 4 tested the SSA-numbering hypothesis, and it held: **every loop-compare operand
swap (item 2 below) is gone**. An inline accessor gives the loop bound a later SSA name.
The direct interlock expression gives the bound an earlier name. The other differences
remain.

(Diagnostic compile with `-fdump-tree-optimized-vops` added, otherwise C1, also
byte-identical; it only produced the tree dump.)

The non-reloc count is dominated by the 4-byte earlier first literal island
(every PC-relative literal offset shifts). Instruction-level the object is
almost the same as retail: prologue, guard, `s_isEndGame` store (kept, not
dropped), FileStream/DataStream setup, all 27 WriteBlock sites, record stack
bases, vptr teardown and the end-of-function block are identical.

## Remaining instruction differences (C1; item 2 fixed by attempt 4)

1. PPOS block (+0x108..+0x11a): retail `ldr r3,[r6]; add r6,sp,#492;
   adds r0,r6,#0; adds r1,r3,#4; ldr r3,[r3,#4]`; object loads the player into
   r1, then `ldr r3,[r1,#4]; adds r1,#4` (register choice / order only).
2. Every loop exit compare has its operands swapped against retail:
   stat loop `cmp r7,r9; blt` (object `cmp r9,r7; bgt`), interlock
   `cmp r2,r7; bhi` (object `cmp r7,r2; bcc`), achievement loop
   `cmp r6,r7; bge/blt` (object `cmp r7,r6; ble/bgt`), both collectible
   loops `cmp r6,r3` (object `cmp r3,r6`). Mask and script loops already match.
   Source operand order does not matter (attempt 2): GCC canonicalises by
   SSA name version, so the version order of the IV vs bound differs in retail.
3. Register allocation around the GOT base: object copies it to r8 at +0x1be
   (`mov r8,r4`, extra) and uses `mov r3,r8; add r3,sl; ldr` in the interlock
   loop; retail keeps it in r4/r5 and uses `ldr r2,[r5,r3]`, with a separate
   index copy (`adds r1,r7,#0`, `lsls r1,r1,#2`). Retail mask-loop prologue
   orders `lsls r1,r3,#2` before `movs r2,#0` and keeps `mov r8,r3` + an
   alignment `nop` before the island (+0x2c6/+0x2ca), which accounts for the
   4-byte island shift. Object reuses GOT spill slot sp+16 where retail uses
   sp+8 around the weapon loop.
4. Size 1732 vs 1744 (12 bytes: extra retail movs in the interlock loop
   setup and the island alignment).

## Next hypothesis

All loop compares flip consistently, so the SSA-name numbering (and
coalescing of `i`/`i+1`) differs upstream of every loop. Candidates:
different record construction (explicit constructors setting the id, or
blocks declared together at function top), `Player::getPosition` as a real
virtual on a secondary base, or the interlock range being a real
`std::vector<int>`-like type with inline `size()`/`operator[]`. Retail's
non-coalesced IV in the interlock loop (r1 index vs r7 next) suggests the
loop index there is a different variable from the counter (e.g. index read
from a copy, or a `while` form). A `-fdump-tree-*`/`-fdump-rtl-*` compile of each
variant through the harness can confirm the SSA order before byte checks.
