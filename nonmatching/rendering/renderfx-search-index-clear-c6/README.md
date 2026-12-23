# RenderFX::SearchIndex::Clear checkpoint (C8)

**Matched on 2026-12-24 with attempt 9** (one extra attempt approved by the user) and selected in
`tu-menufx`. It is the body of form 7 defined as `inline __attribute__((noinline))`. GCC then emits a
WEAK COMDAT copy, as in retail, and both ~RenderFX variants (D1 and D2) keep calling it. Without the
attribute (form 8) GCC inlines the function into them and emits no copy. `Player::SetSpeed` has the
same solution. The unit has the external `gameswf::destruct<array<Entry>>` (0x3b1d61) in place of the
external Clear. The rest of this file is the history of forms 1 to 8.

Status before attempt 9: 8 attempts, the 7th and 8th by the user's exceptions of 2026-12-24. The limit is reached.
`RenderFXSearchIndexClear-7.patch` (`git apply`, unit `tu-menufx`) compiles to all 118 retail
bytes apart from the two unresolved calls: every instruction, register and branch agrees.
It is not selected, because retail has the function as a WEAK (COMDAT) symbol and this form
defines it as a normal member function. tryunit answers "retail WEAK (COMDAT) selection must be
a compiler-emitted COMDAT definition in a section group, not a hand-written one".

Attempt 8 is form 7 with `inline` in front of the definition. GCC then inlines Clear into both
RenderFX destructors (D1 0x3b2b75, D2 0x3b2c25) and emits no copy of its own, so tryunit finds no
symbol to compare. Retail calls Clear from both destructors and from `SearchIndex::Init`
(0x3b4ddd, not matched). A matching form must therefore be a COMDAT that GCC emits but does not
inline there. That is not solved, and no further form was compiled.

For a selection, the unit needs 0x3b2649 instead of the external Clear, and the external
`_ZN7gameswf8destructINS_5arrayIN8RenderFX11SearchIndex5EntryEEEEEvPKT_`
(0x3b1d61, 70 bytes, sha256 f67d7f7866b59c9cd65fc83cf6a196cf9356b65d09ec278610481b947dd45708).

Why form 7 fixes the compare: GCC puts the lower SSA version first. With the scan of begin()
working on the iterator's own index, that loop takes one more recycled SSA name, and the
index of the main loop then gets a version below that of the mask.

The notes below describe forms 1 to 6.

- Symbol: `_ZN8RenderFX11SearchIndex5ClearEv`, retail 0x3b2649 (Thumb), 118 bytes.
- Source: `RenderFXSearchIndexClear.cpp` (attempt 5).
- Externals:
  - `_ZN7gameswf4hashINS_9tu_stringEPNS_5arrayIN8RenderFX11SearchIndex5EntryEEENS_19string_hash_functorIS1_EEE5clearEv`
    0x3b25d1, 118 bytes, sha256 b015c79ee15ade01ce0ff8c21dedd659a498bee4d5728f887f81822d71acacf3
  - `_ZN7gameswf8destructINS_5arrayIN8RenderFX11SearchIndex5EntryEEEEEvPKT_` 0x3b1d61
    (hash via `tools/symhash.py`).
- Flags: standard Miami Thumb set, GCC 4.4.0.

Miami differences from WCH: entries are 32 bytes (key 20 bytes, value at +28),
and each value is released through `gameswf::destruct<array<Entry>>` instead of
`delete`.

## Attempts (6/6, budget used)

1. WCH iterator (local `mask`/`index` in `operator++` and `is_end`): equal size;
   destruct block placed mid-function instead of after the begin scan, plus
   operand-order diffs.
2. `operator++` guard `index <= mask`: identical to 1.
3. gameswf container.h form (`is_end` as one `||` expression, `operator++`
   without locals): block layout now matches; only one diff remains:
   after `destruct`, retail `cmp r4, r3; bgt end` (index, mask) vs ours
   `cmp r3, r4; blt end` (mask, index), at +0x50.
4. `operator++` early return `if (m_index > mask) return;`: same as 3.
5. `operator++` guard `mask >= m_index`: same as 3.
6. `is_end` as `mask < m_index`: same as 3.
