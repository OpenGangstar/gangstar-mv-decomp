# RenderFX::SearchIndex::Init

Update 2026-12-25 (round 29, r29-w3): matched, 472 of 472 bytes, in `src/game/rendering/menufx.cpp` (unit `tu-menufx`).
Eight attempts in total, two in this round.

- Attempt 7 (448 bytes, 272 differing): West Coast Hustle's join loop, `while (count > 0) { --count; strcat; if (count != 0)
  strcat dot; }`, with the unit's present string class, `-fsigned-char` and no hint in the proxy release. Everything
  before the join is then retail's code. In the join, the `count != 0` test in front of the second `strcat` has only the
  29 percent estimate of a guarded call. So the dot is moved out of line and the first `strcat` is not repeated.
- Attempt 8 (exact): the inner test is `if (count > 0)`. It repeats the loop's own test.

The loop is entered through a test of `count` against zero, and the loop body is the dot followed by the next `strcat`.
The index entry has no constructor: the source clears it with `memset`.

- Symbol: `_ZN8RenderFX11SearchIndex4InitERS_`, retail 0x3b4ddc, 472 bytes, area rendering.
- Source: [RenderFXSearchIndexInit.cpp](RenderFXSearchIndexInit.cpp), a fragment for `src/game/rendering/menufx.cpp`
  with the unit's own classes. The control flow starts from WCH menufx.cpp.
- Attempts: 6 of 6. This source is form 6: 448 bytes, `non_reloc_diff=309`. Form 5, a standalone file with raw
  layout structs, gave 456 bytes and 311; it is in the history of this file.
- Miami layout: the character's parent weak pointer is at +60 and its name at +68. An index entry is 260 bytes
  (character, `path[256]`). Characters of a string are read as signed (`ldrsb`).

What form 6 settled: the parent walk reuses the `character` variable, as retail does. Form 5 had an extra copy.

Open:

- Join of the path: retail has the first `strcat` before a loop of "add a dot, `strcat`". A `for` that counts down
  with `if (part > 0)` around the dot gives the same steps, but GCC moves the dot out of line and does not repeat the
  `strcat`. `while (count > 0)`, `for (;;)` with a break and a written-out first pass differ as well.
- The name length: retail reads it once with `ldrsb`; here it is `ldrb` and a sign extension.
- The parent walk: retail keeps the first test of the name before the loop, and the free of the weak proxy in line.
  `get_ptr_inline` has a `__builtin_expect` that moves it out.
- The value of an existing index entry: retail adds the index to the table first and loads from +36.

## Round 21 (r21-d15): what the listing settles

Nothing was compiled; attempts stay at 6.

- The name length is `size()` with the test on the signed `m_heap.m_all_ones` and the local arm on `m_local.m_size`.
  That gives one `ldrsb; subs #1; adds #1`. The two `c_str()` calls of the parent walk test the same byte, which
  gives `ldrb; lsls #24; cmp #255` and later `asrs #24; adds #1`. Both were measured on neutral accessor snippets
  (see RenderFXDepthSearch.md).
- With `-fsigned-char`, which all exact functions of the unit accept unchanged, the cast around the first character
  is not needed.
- The hint in `get_ptr_inline` is gone from the unit, so the proxy release should be in line now.
- The join tests `count` against zero before it subtracts 1, and `index == 0` after each `strcat`. The loop continues
  with the dot in line, so its exit has a loop-exit estimate (a `break`), not the 29% of a guarded call.
- `find_index` 0x3b0e04 shows the same pattern of the string class. It is still open in this unit.

The join loop has no form that is known to work, so there is no proposal.

Free recheck 2026-12-25 (not counted): RenderFXSearchIndexInit.cpp in today's tu-menufx: 476/472, 319 differing bytes.
