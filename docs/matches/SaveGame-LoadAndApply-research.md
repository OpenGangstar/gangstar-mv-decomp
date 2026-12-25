# SaveGame::LoadAndApply research

## Update 2026-12-25: matched

Byte-exact (0x2cc198, 2652 bytes) in `src/game/persistence/SaveGame.cpp`, unit `tu-save-game`, attempt 25 (3 in round 36). The local clone
of `vector<int, GameAllocator<int> >::_M_insert_overflow` (0x2cbf64, 88 bytes) is bound as a verified local extra without credit.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 23 | 19 with `Player::setArmor` and an `always_inline` `clear()` around `std::copy` | 2652/2652 | 17 |
| 24 | 23 with `std::copy` calling an inline `__copy_aux`, both without `always_inline` | 2652/2652 | 16 |
| 25 | 19 with `Player::setArmor` and `std::copy` calling `__copy_aux`, both `always_inline`, and the assignment written in the two cases | 2652/2652 | 0 |

**Case ARMR.** An inline `setArmor(int amount) { armor = 0; addArmor(amount); }` reads `Player::s_player` once and the amount before the store.

**Cases CCOL and BCOL.** Only the stack slots of the bit iterators were left. Slots of equal size follow the numbers of the temporaries:

- An odd number of inline levels around `__copy` gives the first argument the lowest slot, an even number the highest, as in retail. STLport's own
  `copy` and `__copy_aux` are two levels.
- The result of the copy has its slot above all arguments of both cases. So its temporary belongs to `LoadAndApply` itself, or to a function that is
  inlined before `copy` is. Inside `clear()` GCC inlines `copy` first, and the result shares a group with its arguments (attempts 23 and 24).

The original source probably calls `clear()` and has it inlined late. That form was not found; the assignment in the two cases is inferred.
The `int` results of `PeekBlock`, `ReadBlock` and `LoadAndApply` are inferred as well; the mangled names do not show them.

The text below is the earlier history. The patch it mentions was removed.

## Earlier history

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

Attempts: 22 in total. **The patch now holds attempt 19: 2652 of 2652 bytes, 180 differing.** Only two statements are still wrong and the
next form is written out in the section of round 35 at the end. The figures above and the text below up to that section describe older forms.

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

## Round 29 (r29-w7): six new forms, 12 attempts in total

All forms start from form 6. None is better, so the patch is unchanged.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 7 | `PeekBlock` and `ReadBlock` return `int` | 2640/2652 | 1884 |
| 8 | `do { if (!PeekBlock(next)) break; switch ... } while (loaded);`, `goto` for ENDX, bool returns | 2600/2652 | 1973 |
| 9 | `while (loaded && !finished) { if (!PeekBlock(next)) break; ... }`, bool returns | 2568/2652 | 1910 |
| 10 | `while (!finished && PeekBlock(next)) { ... if (!loaded) break; }`, bool returns | 2580/2652 | 1950 |
| 11 | `while (loaded && PeekBlock(next))`, `goto` for ENDX, `int` returns | 2620/2652 | 1958 |
| 12 | as 8, with `int` returns | 2600/2652 | 1973 |

What the dumps show:

- The `int` returns do not change the size or the number of differing bytes of forms 6 and 8. `loaded` is one pseudo register up to the allocator there. The two copies
  (r5 outside, r6 inside) come from the allocator, which colours the loop as its own region. Outside the loop it already gives
  retail's registers: `loaded` r5, block pointer r6, `this` r7. Inside the loop `loaded` is pushed as a potential spill
  (priority 3288), so the block pointer is coloured first and takes r5.
- In forms 8 and 10 `loaded` is coloured first and gets r5 in both regions, and the block pointer gets r6, as in retail. Form 8
  also has retail's loop bottom (`cmp r5, #0; bne`, then the exit block). It keeps the case constant for PPOS in fp and other
  hoisted values in stack slots; retail loads the constant again each time.
- Retail loads the constants of PPOS and TMOT into r1 and r0 and all other case constants into r2. Form 6 does the same. There
  these two constants are hoisted and then rematerialised by reload, so retail hoists them as well.
- In forms 10 and 11 the exit block comes directly after PeekBlock. Both edges have 50% there, and GCC takes the target with the
  lower frequency. In form 6 the exit block has a stale high frequency, which gives retail's order.

Next visit: the loop needs the block order of form 6 and the priorities of form 8. No form with both is known.

## Round 31 (r31-w4): three new forms, 15 attempts in total

The forms join the loop's conditions into one bool through an inline helper, which solved VehicleCamera::update and
MenuManager::_drawMap. None is better here, so the patch is unchanged.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 13 | `while (nextBlock(loaded, next))`, where the helper returns `loaded && PeekBlock(next)`; `goto` for ENDX | 2620/2652 | 1958 |
| 14 | `do { if (!PeekBlock(next)) break; ... } while (canContinue(loaded, finished));` | 2608/2652 | 1986 |
| 15 | `while (canContinue(loaded, finished) && PeekBlock(next))` | 2628/2652 | 1935 |

- Attempt 13 has the size and the number of differing bytes of form 11.
- Attempts 14 and 15 move more blocks than form 6. In a comparison by blocks form 6 differs in 78 rows, attempt 15 in 193 and attempt 14 in 302.
- To compile the patch, apply its source part to `SaveGame.cpp` as of commit 5b26397.

## Round 32 (r32-w8, 2026-12-25): no form compiled, 15 attempts in total

The notes were read again. No form is known that has both the block order of form 6 and the priorities of form 8.

## Round 33 (r33-w5, 2026-12-25): one new form, 16 attempts in total

The saved form was rebuilt unchanged from the source as of commit 5b26397: 2640 of 2652 bytes, 751 differing lines in a side by side
disassembly without branch targets. The patch is unchanged.

| Attempt | Form | Size | Differing lines |
|---|---|---|---|
| 16 | `do { if (!PeekBlock(next)) break; ... } while (loaded && !finished);`, the plain form of attempt 14 | 2608/2652 | 1599 |

Attempt 16 is worse. It keeps case constants and their addresses in registers and stack slots across the loop, as form 8 does, the frame differs, and
`this` leaves r7. All `do` loops tried so far (8, 12, 14 and 16) hoist too much, so the loop should be a `while` with the test at the top. The open point is the
same as before: the block order of form 6 with `loaded` coloured before the block pointer.

## Round 34 (r34-w4, 2026-12-25): no form compiled, 16 attempts in total

Form 6 was rebuilt unchanged with dumps from the source as of commit 5b26397: 2640 of 2652 bytes, 1884 differing. All 98 call targets agree with retail; the only
difference is the known local clone of `_M_insert_overflow`, which has another name in our build. The listing was read against retail from the start to the
end of the loop's comparison tree, and the allocator's order for the loop region was read from the IRA dump.

- In the loop region three values are left at the end: `loaded` (r158), `this` (r230) and the block pointer (r1077). `loaded` has the lowest priority of the three
  (cost 29600, 3288 after division by its conflicts) and is pushed as a potential spill. The other two then go on the stack without a
  spill, so the order of colouring is block pointer r5, `this` r7, `loaded` r6. Retail's registers (`loaded` r5, block pointer r6, `this` r7) follow if `loaded` is not
  the one pushed as a spill. So `loaded` needs a higher priority than one of the other two, or one conflict less.
- Retail also has the address of `next` in a stack slot (sp+24), `file` in r9 and the address of the version block in fp. Ours has `next` in r9, `file` in fp and
  the version block in a slot. These follow from the same colouring order.
- Retail's exit after a failed `PeekBlock` goes straight to the code behind the loop. Ours has a block with `adds r5, r6, #0` there, only because
  `loaded` has two registers.

Checked against the tools: `loaded > 0` tests and joined conditions change block frequencies, and all forms that moved the frequencies (8 to 16) lost the
block order of form 6; the order and the number of `case` labels are fixed by the exit registers; the late and early helpers were tried in attempts 13 to 15; the search
helper with an index and the `> 0` accessors have no place in this loop; array elements and views of an object do not concern `loaded`.

Next step: a form with the block order of form 6 in which `loaded` has more weight in the loop, for example one more test of `loaded` that is removed after register
allocation decisions are fixed, or one value less that lives across the whole loop. No natural form is known.

## Round 35 (r35-w3, 2026-12-25): attempts 17 to 22, right size, parked at the limit of the visit

Form 6 was rebuilt unchanged with dumps first (2640 bytes, 1884 differing). All forms use the source as of commit 5b26397.

| Attempt | Form | Size | Differing bytes | Differing rows |
|---|---|---|---|---|
| 17 | form 6 with `while (!finished && loaded && PeekBlock(next))` | 2660/2652 | 1837 | 212 (form 6: 881) |
| 18 | form 6 with `finished = true` also in the `default` case | 2660/2652 | 1837 | 212 |
| 19 (in the patch) | 17 with `PeekBlock` and `ReadBlock` returning `int` | **2652/2652** | **180** | 151, nearly all literal pool rows without relocation |
| 20 | 19 with `clear()` calling `erase(begin(), end())`, `erase` using `std::copy`; inline `Player::setArmor` | 2448/2652 | 1617 | 880; `clear` stays a call |
| 21 | 20 with `erase` calling `__copy` directly | 2448/2652 | 1617 | 880; `clear` stays a call |
| 22 | 21 with `clear` and `erase` `always_inline` | 2628/2652 | 1653 | 743 |

What this settles:

- The test order `!finished && loaded` gives `loaded` one register (r5) in the whole function and the block pointer r6, as in retail. This was the open
  point of all earlier rounds.
- With `bool` results GCC knows that `loaded` is 1 on the way out through `ENDX` and sets the constant again. With `int` results it keeps the value, and retail does as well.
  So `int` is inferred from the code of this function; the return type is not part of the mangled name.
- All 98 call targets of attempt 19 agree; the only difference is the name of the local clone of `_M_insert_overflow`.

What is left in attempt 19, apart from pool rows:

1. Case `ARMR` (0x632 to 0x640). Retail reads `Player::s_player` once and the value before the store. An inline `setArmor(int amount) { armor = 0; addArmor(amount); }` on
   `Player` has that evaluation order. Its tree in attempt 22 has the single read; the code around it was not compared, because attempt 22 moves other blocks.
2. The stack slots of the first and third iterator given to `__copy` are exchanged, in `CCOL` (sp+160 and sp+176) and in `BCOL` (sp+136 and sp+152). The dumps give the rule: the slots follow the numbers of the
   temporaries, and each level of inlining reverses them. With one level (`std::copy` in the function itself, attempt 19) the first argument has the lowest slot. With two levels it has the
   highest, as in retail. The separate `clear` functions of attempts 20 (two levels) and 21 (one level) show both cases.
3. Attempt 22 has two levels and retail's slots, but there `end()` goes straight into `__copy` and becomes a copy of the whole structure (`D.4800 = finish`), which reads `finish` again. Through
   `std::copy` the parts are copied one by one, as in retail.

Next step, not compiled because the six attempts of the visit are used: attempt 19 with `setArmor` as above, and with `std::copy` kept but one more inline level around it, on the vector class:

```cpp
__attribute__((always_inline)) void clear() { finish = std::copy(end(), end(), begin()); }
```

and `s_carCollectibleSwitch.clear();` and `s_boatCollectibleSwitch.clear();` in the two cases. `std::copy` in the patch already has `always_inline`. Without the attribute GCC keeps
`clear` as a call. After that the declarations have to be merged with today's `SaveGame.cpp`, and the clone of `_M_insert_overflow` (0x2cbf64) has to be verified as a local extra.
