# ScriptManager::update (0x308ef0, 2140 B): nonmatching

`ScriptManagerUpdate.patch` applies to `src/game/scripting/ScriptManager.cpp` as of the commit
that adds it. It adds the body, the declarations it needs, and definitions of the TU's globals.
With `update` in the file, GCC places all of the TU's .bss objects at the retail offsets
(0xaa5a68, 1,112 B, `g_currentAchievement` at +1068).

Five forms were compiled. In the best one the instruction listing ends at +2132 (retail +2136).
Every call, constant and field access agrees with retail, and the code between the moved blocks
differs only in the registers named below.

## What differs

1. Three out-of-line blocks come later than in retail:

   | Block | Retail | Draft |
   |---|---|---|
   | `cinematicBars->Update(elapsed)` | +0x380, first after the first literal pool | +0x512, after the achievement block |
   | car name: `IsAnimOver`, `Update` | +0x64a, before the `getState() == 4` tests | near the end |
   | `lockedVehicleFlag = true`, `returnToVehicle`, `suspendScripts` | +0x6c4, before `getTextId` | after the second literal pool |

2. Registers in the achievement part. Retail keeps the `s_achievementManager` GOT offset in r6,
   the manager in r7 and the widget in r8. The draft has r7, r6 and r6. The tutorial part swaps
   r6 and r7, and the test of `getProperty(107)` swaps r7 and r8. This probably follows from the
   block frequencies in 1.

## What the dumps show (`-fdump-tree-profile`, `-fdump-rtl-bbro-details`)

- The bars block has frequency 900, equal to three other blocks, and is taken last of the four.
  Retail takes it first, so a slightly higher frequency or another tie order is enough.
- The car-name block is reached from the fade test, which is in the middle of a trace
  (`isInCinematic`, fade, `setText`). Retail's order fits a trace that ends at the fade test.
  That needs the edge from `carNameTimer <= 0` to `setText` to be more frequent than the edge to
  `isInCinematic`. They are 47.5% and 52.5% now.

These two points are inferences from the dumps, not verified by a compiled form.

The fifth form tested `hasMovementFlag(0x40000000)` for the locked vehicle and compared the
StoryManager flag bit with 1. It is 2,136 bytes against 2,140, and the three blocks stay in the draft's
places. The patch holds the earlier form. One attempt is left.

## What was settled

- `pushState<GSFailure>` needs `noinline`; otherwise GCC inlines it into its only caller.
- `hasMovementFlag` must compare with the mask, or GCC merges the two flag tests.
- `isAboveWantedLevel(getInstance())` gives the retail load order, and the first test must use it
  too: with a local `WantedLevelManager*` GCC moves the `expired` block into the main path.
- `WantedLevelLock::isRaised()` gives the retail operand order of `level > previousLevel`.
- `isFadeVisible()` and `!(a && b && c)` against `a || b || c` do not change the block order.

## Configuration when it matches

Add the symbol (0x308ef1), extend the `.bss` row of `local_data` to 1,112 B with
`g_currentAchievement` and the globals, and remove the `.bss.wll` row, the external entries of the
globals and `kept_weak`. The string `Achievement` is at 0x5bca28 (12 B).

## Round 29 (2026-12-25): sixth form, 6 of 6 used, parked

`s_hudManager` and `s_achievementManager` declared as constant pointers (proved by other matches) and read directly, without the locals
`hud` and `achievements`: 2136 bytes against 2140, and as many differing lines (242) as the saved form. The three blocks do not move, and
the registers of the achievement part stay as they were. So those registers do not come from the declaration and are left to the block
frequencies. The bars block still has 900, like three others of the same round, and is taken last of them.
