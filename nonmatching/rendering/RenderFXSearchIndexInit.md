# RenderFX::SearchIndex::Init (nonmatching)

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
