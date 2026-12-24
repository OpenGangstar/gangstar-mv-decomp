# SaveGame::LoadAndApply (0x2cc198, 2652 bytes): near miss

`SaveGameLoadAndApply.patch` applies to `src/game/persistence/SaveGame.cpp` and
`config/android-arm.json` at 5b26397 (`git apply`). It adds the function to
`tu-save-game` and `-finline-limit=72` to that unit. Object-level result
(`tryunit --measure`): 2640 bytes against retail's 2652; the 29 functions already
selected in the unit stay identical outside relocation fields. Nothing was linked and no
credit is claimed.

`SampleAndSave` was added to the unit after that commit, with its own declarations of `Stream`,
`DataStream`, `FileStream`, `Player`, `ScriptManager` and other classes. The patch does not apply
to the current file as it is. Merge the declarations first. The unit now has `-finline-limit=72`,
and `SampleAndSave` is exact with it.

Attempts: 6 of 6 used. Do not compile another form without a new allowance.

What agrees with retail in the sixth form:
- the stack frame, all block, iterator and tag slots;
- the comparison tree and almost the whole block layout;
- the register of every merged block-destructor exit. GCC's reload hands out r0, r1, r2
  in turn, in source order, so these registers reveal the source order of the cases:
  -1, RNSC, CASH, WEPN, AMMO, PPOS, USHP, TCON, TWAN, STAT, CDIE, CBUS, CFAL, PCON, WLIM,
  TWEP, TSAV, RUSC, MINT, ACHI, CCOL, BCOL, ARMR, TCAM, TSNI, TMOT, THEL, MMSK, ENDX.
  Swapping MINT and MMSK would give the same registers, so their places are a guess.

What differs: retail keeps `loaded` in one register (r5) for the whole function. The
sixth form keeps a loop copy in r6 and an exit copy in r5 (`movs r5, #1; adds r6, r5, #0`
before the loop, `adds r5, r6, #0` on the ENDX path). The block pointer then takes r5
instead of r6, the address of `next` takes r9 instead of a stack slot, and a few blocks
move.

Forms tried:
1. `bool loaded`, `while (loaded && PeekBlock(next))`, `goto` for ENDX, no inline limit:
   2380 bytes. `_M_insert_overflow` is inlined and vector<bool>::clear is not.
2. As 1 with a `finished` flag for ENDX and `-finline-limit=72`: 2464 bytes.
3. `while (PeekBlock(next))` with `if (!loaded) break;`, clear always inlined: 2676 bytes.
   GCC moves the case constants out of the loop, which retail does not do.
4. `int loaded` and `int` return type, the loop of form 1: 2620 bytes. The frame matches.
5. As 4 with the case order above and `finish = std::copy(...)` in place of clear: 2620
   bytes. All exit registers match; the loop exit block sits directly after PeekBlock.
6. As 5 with the `finished` flag of form 2: 2640 bytes, the best form.

Next idea (untested): GCC appears to know that `loaded` is 0 or 1 because ReadBlock is
declared `bool`, and so replaces the exit value by the constant 1. Declaring ReadBlock and
PeekBlock as returning `int` (the return type is not part of the mangled name) would remove
that knowledge and may merge the two copies.

The compiler clone of `_M_insert_overflow` is 88 bytes, the same size as retail's local
clone at 0x2cbf64; its bytes were not compared. A match would need it as a verified local
extra, as in `tu-achievements`.

Free recheck 2026-12-25 (not counted): `SaveGameLoadAndApply.patch` in today's `SaveGame.cpp`: 2640/2652, 1884 differing bytes.
