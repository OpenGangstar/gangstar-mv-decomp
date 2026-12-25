# SoundManager::isSoundPlaying(int, int) (0x36ee80, 88 B)

## Update 2026-12-26: matched (r37-w7, attempt 17, the first form of round 37)

The source is in `src/game/audio/SoundManager.cpp`, unit `tu-sound-manager`: 88 of 88 bytes, and all 80 functions of the unit are EXACT.

The difference from all earlier forms: for sounds without a known length the function calls `nativeIsMediaPlaying(sound);` as a statement and then ends without a
`return`. The result of the native call is still in r0, so retail's instructions look like `return nativeIsMediaPlaying(sound);`. `SoundManager::playEx` in the same
file also returns a value on some of its paths only. No statement that only steers the compiler is needed.

The explanation is derived from the known rules of the compiler and was not checked in the dumps. A path without a `return` gets a second, empty return statement. The paths that
return a constant then join in a block of their own, which copies the value, and the native path does not go through it. That join no longer lies on every path to the exit, and the
zero block stands directly in front of it as a branch target. `ce2` moves such a block in front of the branch only if its successor lies on every path or if the branch is taken
at least half of the time. After register allocation the copy is a move of r0 to r0, and the join disappears. This is the second join that the round 33 section looked for.

Try this on other functions whose constant block is moved in front of its branch: look for a path that ends in a call whose result may simply be left in r0.

The earlier research follows.

Source: `SoundManagerIsSoundPlaying.cpp` (unit `sound-manager-is-sound-playing`,
GOT generic, removed from config).

obj_size 88 = retail, non_reloc_diff 56, first diff +0x5. Logic and
block contents are the same. GCC moves `this` to r2 and preloads
`r0 = 0` for the `!gUseSounds` return before the branch. Retail keeps
`this` in r0 (it loads `time` with `ldr r0,[r0,#20]`) and emits a separate
`movs r0,#0; b` block after the native call. Tried: an early return, a
nested `if (gUseSounds)`, a `result` variable, a bool return type, separate
`!= -1` / `<` tests, and `return gUseSounds && helper(...)` with an inline
helper taking `time` by value or by reference. None removes the hoist.

2026-12-23 retry in the `tu-sound-manager` flags (`-fstack-protector`), five
more forms: a nested if with a shared result, a single result variable, native
branch first, an if/else ladder with separate returns (all int) and a bool
return. The four int forms give the same 56 differing bytes as before; the bool
form is 92 bytes.

## Diagnosis, round 20 (2026-12-24, r20-regs2): mechanism found, source form open, nothing compiled

The attempt count is unchanged (over the limit). The hoist of `r0 = 0` is done by if-conversion before
register allocation. The `ce2` dump of the saved form says `IF-CASE-1 found, start 2, then 3`: block 3 only
sets the result to 0, has one predecessor and joins the return, so the assignment moves in front of the
branch. That makes the result live beside `this`, and `this` moves to r2. All 56 differing bytes follow
from it. In retail the zero block stays, so it was not a separate one-instruction block with a single
predecessor and a pseudo that is dead on the other side when `ce2` ran. No source form for that is known;
none is proposed.

## Round 21 (r21-d21)

- The saved form was compiled again unchanged: 88 of 88 bytes, 56 differ, same `ce2` message.
- Of all functions in the retail library only 32 have a `movs r0, #0; b` block with one predecessor that was not moved in
  front of its branch, and most of those return a float. The block here must have had two predecessors, or a cost above the
  limit, when `ce2` ran.
- The exact unit declares `bool nativeIsMediaPlaying(int)` and `bool isSoundPlaying(int, int)`. All earlier forms, also the
  bool one, declared an `int` native function. The four extra bytes of the bool form come from the conversion of that int. A
  form with bool for both is therefore untested, but nothing shows that it removes the hoist. No proposal.

No new form was compiled in this round; the attempt count is unchanged.

Free recheck 2026-12-25 (not counted), `SoundManager::isSoundPlaying` (0x36ee80): `SoundManagerIsSoundPlaying.cpp` in today's `tu-sound-manager`: 88/88, 56 differing bytes.

## Round 29 (r29-w8): one attempt, parked

- `bool` for the function and for the native function, as the exact unit declares them, with the saved structure: the instruction
  sequence is the same as in the saved form, still with the hoist. The bool types are not the
  cause.
- Why the zero block should have two predecessors: when leaving SSA, GCC merges the constant results of several *conditional*
  edges into one block, but gives a fall-through edge its own copy. Retail has exactly that pair: `movs r0, #0` at +0x34 after the
  store (fall-through) and the separate zero block at +0x3c. So +0x3c needs a second conditional edge that returns 0 and is
  still there at `ce2`, and that disappears afterwards.
- A block that sets the hard register r0 directly would also stop `ce2` (Thumb-1 has small register classes), but all
  returns of a function go through one temporary, so no C++ form was found for it.
- The other retail functions with such a block and matched source are `EventManager::_attach` (a return from inside a loop) and three functions that return a
  float. Neither applies here.

Attempts: 1 in this visit, 11 in total.

## Round 30 (r30-w8): two attempts, 13 in total, parked

- `if (length <= 0) return gUseSounds && nativeIsMediaPlaying(sound);`, that is the one-argument overload written in place: 88 of 88 bytes, 56 differ. The tree
  passes prove that the second test of `gUseSounds` is always true and remove it, so the zero block still has one predecessor at `ce2`.
- `if (nativeIsMediaPlaying(sound)) return true; return false;`: same bytes. The tree passes turn it into the returned value itself.

A second edge into the zero block that exists only until `ce2` therefore cannot come from a repeated condition or from a normalised call result.

## Round 32 (r32-w4): no form compiled, 13 in total

The findings of this round (frequencies kept from removed tests, `> 0` on a call result) change block frequencies only. The hoist depends on the number of
edges into the zero block at `ce2`, so they do not apply. The second edge is still unexplained.

## Round 33 (r33-w3): one attempt, 14 in total, parked

- New reading of `ce2`: a zero block that is the branch target (not the fall-through) is only hoisted when the block behind it lies on every path to the
  exit, or when the edge is taken at least half of the time. A second join between the zero block and the return would therefore stop the hoist.
- Form 14 tried that: `bool playing` for all paths behind `gUseSounds`, an `int` function, and a direct `return nativeIsMediaPlaying(sound);`, so that the
  conversion of `playing` keeps a join of its own. 88 of 88 bytes, 56 differ, the same code as the saved form. The dump shows why: partial redundancy elimination
  converts the constants on the incoming edges, the join is empty after that and disappears before RTL.
- Tools of ROUND33.md: redundant tests, joined ints, separate `if` statements and helpers are all resolved on trees, before the constant blocks exist. Frequencies
  have no influence, because `ce2` does not look at them for a fall-through zero block. Constructor labels need a class object, and the function has none.

What is still needed: an inner join that holds a real statement until `ce2` and that costs no instruction afterwards, or a second conditional edge that returns 0.

Call targets of the saved form checked against retail on 2026-12-25: 1 of 1 agree.

## Round 34 (r34-w3): saved form rebuilt, no new form, 14 in total

88 of 88 bytes, 56 differ, and the call target agrees. The one cause is still the hoist of `r0 = 0` in `ce2`.

One more condition of the hoist is worth following. As far as is known of `ifcvt.c` (not checked in a dump), the block is also left alone when the register it sets
is live at the start of the other arm. The result would then have to share its pseudo with a value that is read behind the `gUseSounds` test.
`bool result = gUseSounds; if (result) ...` should not give that, because the value on the false edge is known to be 0 and becomes a constant again.
No source form for it is known.

Tools of ROUND34.md: those for block frequencies cannot help, because the zero block is the fall-through; redundant tests, joined ints and helpers are
resolved on trees; the others need a class object, a loop or a switch. No form was justified.

## Round 35 (r35-w2): two attempts, 16 in total, parked

The saved form was rebuilt unchanged with dumps: 88 of 88 bytes, 56 differ, and the call target agrees. `ce2` reports `IF-CASE-1 found, start 2, then 3`.

- The bool form of round 29 was compiled again inside today's unit. It is not the saved form, so it counts as an attempt (15), although it gave nothing new: the same code
  and the same hoist.
- Form 16: `if (gUseSounds) {...} return false;` with an object of the whole function whose destructor does nothing. This separated the last statement from the
  return in `SpawnZone::HasFreeSlot`. Result: the zero block is still found and hoisted by `ce2`, 31 lines differ against 27, and the blocks that return true and false change places.
- The scope object therefore does not keep a join until RTL. Its label and the empty join are gone before `ce2`.
- The findings about stack slots and SSA names do not apply, because the function has no spilled value and the hoist does not depend on names.

## Round 36 (r36-w7, 2026-12-25): saved form rebuilt with all RTL dumps, no new form, 16 in total, parked

88 of 88 bytes, 56 differ, and the call target agrees. New from the dumps:

- `ce1` runs while the blocks have no jump instructions of their own (cfglayout mode) and leaves the zero block alone. The block gets a real jump to the return in `outof_cfglayout`, and `ce2`, which runs
  after that, hoists it. So the block must be unsuitable at that time, not earlier.
- As far as is known of `ifcvt.c` (not checked in the source of this compiler), the first case of the hoist also refuses a block that falls through to the block behind it, and an edge that leaves a loop. The second fits
  `EventManager::_attach`. Neither fits here: the zero block is followed by the other arm, and there is no loop.

Tools checked (FINDINGS35.md and this round):

- Late inlined helpers with a constant result, empty late calls, redundant null tests: all are resolved on trees. They change frequencies, and a zero block that is the fall-through is hoisted at
  any frequency.
- A named `bool`: threaded on trees, the zero block keeps one predecessor.
- A conversion of the result in an inner join: partial redundancy elimination moves it to the incoming edges (form 14), because the constants are available there. A late inlined helper does not
  change that, since the helper is inlined before that pass.

What is still needed is unchanged: a second conditional edge that returns 0 and exists only until `ce2`, or an inner join with a real statement.
