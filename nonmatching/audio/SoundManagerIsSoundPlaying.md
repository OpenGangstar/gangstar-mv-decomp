# SoundManager::isSoundPlaying (0x36ee80, 88 B): near match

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
