# Mission::end (0x2e530c, 232 bytes)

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
