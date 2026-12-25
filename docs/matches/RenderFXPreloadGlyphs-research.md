# RenderFX::PreloadGlyphs(unsigned short*, int, ...) (0x3b2cc0, 480 B), nonmatching


## Update 2026-12-25 (r30-w6): matched

`RenderFX::PreloadGlyphs(unsigned short*, int, ...)` is in `src/game/rendering/menufx.cpp` and is byte-equal (480 bytes); the
whole unit is exact. Attempt 9 matched, 9 in total.

Three things changed together against attempt 7, so they were not proved one by one:

- `if (font->get_glyph(...)) { ... }` around the body instead of one joined `continue` condition;
- `const bool missing = !outlineCache && !bitmapCache; if (missing) continue;`. The flag is folded by jump threading, but the
  copied blocks keep other frequencies than a direct test. This is the same effect as `isSprite` in `RenderFX::SetFocus`;
- the glow blur casts in both arms: `x > y ? (unsigned char)(unsigned int)x : (unsigned char)(unsigned int)y`.

The form comes from the matched iPad version of the function in West Coast Hustle. The text below is the earlier history.

Source: `RenderFXPreloadGlyphs.cpp`, adapted from WCH menufx.cpp. Flag:
`-fstack-protector`. The harness was not run.

Local opcode diff: 219 against 219 instructions, 38 lines. Two causes
remain:
- **Spill slots.** The GOT base and the filter_info address swap slots:
  retail uses sp+12 and sp+16, ours sp+16 and sp+12. That accounts for 30
  lines.
- **Cold-block order.** The inline tu_string destructor's free_internal
  block comes before the blur conversion blocks in retail, and after them
  in ours. That accounts for 8 lines.

Layout facts that were needed:
- font is 136 bytes;
- tu_string is 20 bytes, which is what puts the frame locals at retail's
  offsets;
- the player pointer is loaded before `operator new`;
- the max blur is written as `!(x > y) ? y : x`.

Variants tried with no gain:
- `__builtin_expect` either way on the tu_string free and on the blur
  compare;
- if/else blur;
- a named temporary for the name;
- moving the bounds declaration;
- moving the context load.

## Diagnosis r20-regs1: both causes are block frequencies, no complete proposal

The saved form was recompiled unchanged with allocator and block-order dumps.

- *Spill slots.* The GOT base has frequency 270 (three uses at 90). The filter_info address has 451, of which
  274 come from the two blocks around the `glyph.m_resource == entity` branch (1373 each). Retail needs the
  address below 270.
- *Cold blocks.* GCC places the `free_internal` block (frequency 123) after the block that converts blurY (163).
  Retail needs the blurY block to be the colder one.

The equality branch is estimated at 30%: 15% for a pointer comparison, raised because only the other arm starts
with a call. Without that call estimate it is 15%. The address then has about 264, below the GOT base, and the
blurY block falls to about 80. A constructor of `filter_info` that is inlined late would have that effect. However,
the block-order simulator, which reproduces the saved form, then no longer rotates the loop as retail
does. Among 6,720 combinations of branch estimates, 74 gave retail's block order, all with the blurY arm at 29%
or less, and none of these also gave retail's slots. This is a lead and not a proposal.

## Round 21 (r21-d15): the cold-block order is explained, the slots are not

The saved file is a standalone source. In `menufx.cpp` the inline `~tu_string` has many callers, so GCC inlines it after
branch prediction, and its test keeps the estimate of its own body: 19.9% (opcode, call and early-return heuristics)
instead of 13.7% here. The `free_internal` block then has frequency 179 and comes before the blurY block (163). With that
one change the block-order simulator gives retail's order for all blocks, with every other estimate as saved. In the same
search no combination with retail's order brought the filter_info address below 374, so the slot swap (GOT base 270)
needs another cause.

Next step if a further attempt is allowed: the unchanged body inside `menufx.cpp`, on the unit's own classes. It should
leave the 13 slot instructions only. Attempts: 6, unchanged; only the saved form was compiled.

Free recheck 2026-12-25 (not counted): RenderFXPreloadGlyphs.cpp in today's tu-menufx: 480/480, 24 differing bytes.

## Return visit 2026-12-25 (r29-w3): two attempts, parked (total 8)

7. The body inside `menufx.cpp` on the unit's string, smart pointer and filter classes, with `glyph`, `font`, the caches and
   a player view added in front of it: 480/480, the same 24 bytes. The string destructor is inlined late there as round
   21 predicted (free block 179), but the order does not change: the blurY block starts right after the end of the glow
   block's trace, which gives it precedence.
8. The same with `switch (filter->type)`: 484 bytes, the shadow case moves into the main path. Not a switch.

Corrected numbers. The stack slots go from the highest address to the lowest in order of rising frequency (guard offset
270, filter about 450, bounds 535, GOT base 630, filter_info address about 705, 16-bit size 991; the earlier 270 and 451
were wrong). These are read from the allocator's cost table, not from a slot dump. Retail needs
`535 < filter_info address < 630`. With the equality branch at p and the main path at m of its present frequency, that
is about `0.22 < p * m < 0.27`, against 0.302 now. The glow block then has at most 286, and to keep one trace with the
blurX block (threshold 180) the blurX side needs at least 63%, against 50% now. So two estimates must change: the
blur comparison (63 to 72%) and either the equality or the `get_glyph` test. No source form was found that predicts both.
