# Mission::end (0x2e530c, 232 B): research record

## Update 2026-12-25: matched (round 29, attempt 9)

The statements are those of the earlier body. The two manager pointers are now declared const:
`static CHudManager* const s_hudManager` and `static AchievementManager* const s_achievementManager`.

A load from const memory gets a REG_EQUIV note, and GCC then lowers the memory cost of the pseudo that holds the pointer. `achievements` no
longer ties with the shared zero in the register allocation, so the zero takes r6 and the manager r7. The other functions of the
unit keep their bytes.

# Earlier notes (the source files and patches they name were removed)

Status: nonmatching (register allocation and scheduling). Source is in
MissionEnd.cpp.

Best result: right size, every relocation matches, 52 non-relocation bytes
different. All calls, loads and stores are in retail order.

The difference is in the zero shared by `active = false` and `value128 = 0`:

- retail materialises it as `movs r6,#0` just before loading
  `s_achievementManager`, and keeps the manager in r7
- ours hoists `movs r7,#0` to before setTextToPrint and keeps the manager in r6

That swaps r6 and r7 for the rest of the function.

Tried:

- `active = 0` and `value128 = false`: same bytes
- no local for the manager: it is reloaded and the result is worse (119
  bytes); retail keeps a single load in a local

## Round 4 (in Mission.cpp, unit tu-mission flags)

Five more forms, 232 B with 12 diff lines at best (only the r6/r7 swap and the place of the zero):

- `failures = 0` with the chain as archived, a separate `cash` local, or a `void`
  `setTextToPrint`: same bytes, 12 lines;
- `chapterStartup = false` before `state = 5`: 14 lines;
- `setFailureCount(0)`: 236 B, because the zero is then not shared.

Mission::idle and the constructors, which had similar residues, matched in the same unit after
a change of the statement order.

## Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 8.

Register allocation: the shared zero and `achievements` have the same spill priority (1688: cost 15192, 8 conflicts). GCC breaks the tie by allocno number and takes the zero first. Retail needs `achievements` first, that is one more conflict, a lower cost, or one more use of the zero. No source form is known.

Free recheck 2026-12-25 (not counted): `MissionEnd.cpp` in today's `Mission.cpp`: 232/232, 52 differing bytes.
