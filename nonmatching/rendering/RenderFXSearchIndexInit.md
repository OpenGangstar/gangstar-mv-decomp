# RenderFX::SearchIndex::Init (nonmatching)

- Symbol: `_ZN8RenderFX11SearchIndex4InitERS_`, retail 0x3b4ddc, 472 bytes,
  area rendering. Adapted from WCH menufx.cpp.
- Flags: `-fstack-protector -fsigned-char` (retail reads tu_string
  characters with ldrsb).
- Attempts: 5 of 6. Best (this source): 456/472 bytes, diff_bytes=365,
  non_reloc_diff=311.
- Miami layout: character parent weak proxy at +60, parent at +64, name
  tu_string at +68 (local flag +68, chars +69, heap size +72, heap buffer
  +80). Entry is 260 bytes (character, path[256]). The weak-proxy release
  calls `gameswf::free_internal(proxy, 0)`.
- Matched so far: callee-saved register roles (fp/r9/sl), the get_parent
  free path (`__builtin_expect(... == 0, 1)`), c_str sign.
- Remaining:
  - Retail reuses the character register as the first `part`, and reads
    the length flag with `ldrsb` directly; the draft copies the character
    (`adds r4, r5, #0`) and uses ldrb plus sign extension.
  - Path join: retail peels the first strcat, then loops over
    strlen/'.'/strcat with a separate counter. The tested forms (WCH
    `while (count > 0)`, `for (;;) { ...; if (!count) break; ... }`, and an
    explicit peeled `while (count != 0)`) all differ; the explicit peeled
    form grew to 508 bytes.
