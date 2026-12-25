# ScriptManager::update (0x308ef0, 2140 B): matched

## Update 2026-12-25: matched (r31-w6, attempt 12)

The function is now in `src/game/scripting/ScriptManager.cpp` and selected in `tu-script-manager`. All 2140 bytes and the relocations agree, and the unit now defines its
globals itself, at retail's .bss offsets (1,112 bytes at 0xaa5a68).

Attempts of this visit, each compiled inside `ScriptManager.cpp`. The saved form gave 2136 bytes and 1093 differing bytes.

| Attempt | Change against the previous form | Size | Differing bytes |
| --- | --- | --- | --- |
| 7 | locked-vehicle and car-name conditions as separate tests with `goto` | 2144 | 1377 |
| 8 | saved form, locked-vehicle condition written with `\|\|` and the outside case first, car-name condition written with `&&` and the animation case first | 2140 | 381 |
| 9 | `s_achievementManager` and `s_weaponManager` as constant pointers, read directly | 2140 | 381 |
| 10 | achievement test and tutorial test as nested single tests | 2140 | 33 |
| 11 | tutorial test as one condition, only `showWeaponSelector` nested, HUD manager read directly | 2140 | 33 |
| 12 | the message test ends the outer condition, tutorial flag and `showWeaponSelector` share the inner one | 2140 | 0 |

One further run in between stopped with a syntax error (an edit at the wrong place) and produced no code.

### Why the form of a condition moves blocks

A condition with a call in it is evaluated into a temporary (0 or 1) that is then tested. Block weights are computed in this state. Jump threading later removes the temporary,
but it corrects only the block directly behind the test. The blocks after that one keep the weight computed for the temporary (a test at 29 or 50 percent),
even when the real path is much rarer. This has three effects used here:

- The value that several tests assign has one edge per test, the other value has one shared edge. After threading, a block reached by several edges gets the weight of one
  edge, a block reached by the shared edge gets the sum. With `||` the outside case of the locked vehicle gets the small weight, and its block moves to +0x6c4. With `&&` the hide
  block of the car name gets the large weight, is laid out before `isInCinematic`, and the trace ends at the fade test, so `IsAnimOver` follows at +0x64a. The block of the
  cinematic bars, equal in weight to three others, then falls into place without a change of its own.
- A block that is only behind nested single tests has its real, small weight. This is what the achievement block needs: the widget pointer is then the cheapest value and
  gets r8, the GOT offset of `s_achievementManager` gets r6 and the manager r7.
- In the tutorial part the weapon manager must weigh more than the address of the tutorial flag, and that more than the HUD manager. This holds when the flag test is the first
  block of the inner condition (small weight) and the selector call the second (kept weight).

A constant pointer lowers the memory cost of the value that holds it. By the allocator's numbers the achievement manager needs this (priority 505 without it, 193 with it, against 485 for its GOT offset),
although attempt 9 alone has the same bytes as 8. That `s_weaponManager`
must be constant was not tested alone; `GSFailure.cpp` has it as constant too.

Inferred source: the grouping and order of the conditions described above. `pushState<GSFailure>` still needs `noinline`, as in the earlier forms.


## Earlier research: ScriptManager::update (0x308ef0, 2140 B): nonmatching

`ScriptManagerUpdate.patch` (removed after the match) applied to `src/game/scripting/ScriptManager.cpp` as of the commit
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
