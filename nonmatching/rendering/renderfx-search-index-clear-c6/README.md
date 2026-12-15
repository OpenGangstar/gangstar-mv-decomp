# RenderFX::SearchIndex::Clear checkpoint (C6)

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

## Next hypothesis

The comparison comes from jump threading of `operator++`'s guard into `is_end`.
Try a `const_iterator` holding `const hash*` (so `m_hash->m_table` loads are not
re-read), or an explicit `int index = m_index;` copy taken after the `destruct`
call in the loop body, to change SSA version order for the canonicalized compare.
