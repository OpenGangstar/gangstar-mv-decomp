# Application::RegisterForDrawingOnHUD (0x287f4c, 744 bytes): near miss

`ApplicationRegisterForDrawingOnHUD.patch` applies to `src/game/app/Application.cpp` and
`config/android-arm.json` at 7b5f2ee2 (`git apply`). It adds the function to
`tu-application` together with the flags `-fstack-protector` and `-finline-limit=72`.
Object-level result (`tryunit --measure`): 744 bytes against 744, 47 differing aligned
instructions. The 101 functions already selected in the unit keep `non_reloc_diff=0` with
both flags. Nothing was linked and no credit is claimed.

Attempts: 6 of 6 used. Do not compile another form without a new allowance.

The function appends to the HUD list and calls STLport's `list::sort(IDrawable::comp)`,
which GCC inlines. `_S_merge` stays out of line as an IPA clone (retail 0x285ca0, 104
bytes). The patch reproduces that clone: 104 bytes, equal outside its relocated call.

Settled points:
- `-finline-limit=72` is needed: it keeps `IDrawable::comp` out of line in the merge clone
  and delays the inlining of the sort, so the main loop reads the list through a pointer.
  With `-finline-limit=64` three tweak-page constructors of the unit stop matching.
- `push_back` is `insert(end(), value)`: the list address is computed before CustomAlloc.
- The merge loop compares through a by-value const_iterator, as STLport does. Without it
  GCC copies the loop header and the clone grows to 116 bytes.
- In `insert(position, first, last)` the plain comparison is the right one; the sixth form
  uses the const_iterator there and wrongly loses the copied loop header at +0x74.

What still differs: the block for "this list is empty, the other is not" of `list::swap`.
It sits at +0x1ac (second swap in the loop) and +0x28c (final swap) in retail; the build
puts both at the end of the function. Three reload registers rotate as a result. GCC's
block order follows the estimated frequencies, and the build rates that block at 10.1%
(pointer and early-return predictors) where retail needs more, or a hotter main loop.

Forms tried:
1. Member `sort()` with a separate two-argument merge function: 752 bytes.
2. STLport structure with free template functions and a comparison parameter: 752 bytes.
3. As 2 with `-finline-limit=64`: 748 bytes.
4. As 2 with `-finline-limit=72` and `insert(end(), value)`: 748 bytes, 45 instructions.
5. As 4 with the full swap before the "this list is empty" case: 744 bytes, 77
   instructions. The loop's second swap is right, the first and the final one are not.
6. As 4 with const_iterator comparisons: 744 bytes, 47 instructions (the patch).

2026-12-24: the same source compiled once more in the unit with its present flags and data
layout: 744 bytes, still not exact, and `list::swap`'s block is still in the wrong place.

## Diagnosis, round 21 (2026-12-24, r21-d16)

Only the saved form was compiled, unchanged, in a copy of the present Application.cpp. It has 744 bytes with its literals.

**The two misplaced blocks**, checked with the block order simulator, which reproduces this function's saved layout:

- The estimate of 10.1% for "this list is empty" in `swap` is the pointer predictor (15%) combined with an early-return
  predictor (39%). The latter comes from the `return` in the arm before it. `if (!empty()) other.takeAll(*this);`
  without a `return` leaves 15%.
- That alone is not enough. Retail has the block of the second swap (+0x1ac) in front of the merge at the end, so its
  frequency must be higher than that of the return block. At 15% it is 36; the return block has 51. The latter is about twice
  the function's entry frequency (26), which suggests that the return blocks of the inlined `sort` and `sortList` were added to it. At
  26 the order would be right.
- A higher estimate (21% or more) also moves that block to its place, but then the first swap's block comes before its
  neighbour, which is wrong (+0x186 and +0x19c). With `return` predictors only, no value fits.
- In the final swap the blocks at +0x28c and +0x2a4 tie at 15% (both round to 2); the simulator puts them in the wrong order.

**The copy loop at +0x70** needs the plain comparison in `insert(position, first, last)` (as in form 5): retail has
`cmp r4, r5; beq` in front of the loop, the saved form jumps to its test.

No complete form: the reason for the doubled return block has to be found first.

Free recheck 2026-12-25 (not counted): `nonmatching/app/ApplicationRegisterForDrawingOnHUD.patch` in today's `tu-application`: 744/744, 426 differing bytes.
