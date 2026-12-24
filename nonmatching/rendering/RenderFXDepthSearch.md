# RenderFX::DepthSearch(int): near match (6/6 attempts used)

Retail `_ZN8RenderFX11DepthSearchEi`, Thumb 0x3b11d9, 422 bytes. Zero
credit. No WCH counterpart. Source `RenderFXDepthSearch.cpp` was
reconstructed from Miami assembly.

Behaviour (verified against the instruction stream):
- Breadth-first search over a queue of {character*, path} entries:
  `gameswf::array<DepthSearchEntry>` at RenderFX+40 and per-depth start
  indices `gameswf::array<int>` at +24.
- A path component is matched with strchr('.'), falling back to
  strlen, then tu_string size()/c_str() and strncmp. The character name
  tu_string is at +68.
- A full match returns the character. A partial match passes `dot + 1` to the
  children. The children come from `is(2)` and the display list at +184/+188.
- A null path returns 0. The level loop is the tail call
  `return DepthSearch(depth + 1)`.
- Externals: both array::reserve instantiations, strchr 0x27f030 (got
  0x673fb0), strncmp 0x27f09c (got 0x673fd4), strlen.

Attempts:
1. tu_string tested `m_local.m_size == -1`: 422/422 bytes, first diff +0x36.
2. Size test `m_heap.m_all_ones == 0xFF` (unsigned): reproduces retail's
   `ldrb; cmp #255` / `ldrsb; subs #1` exactly; 207 vs 206 insns. This is the
   kept version.
3. `int i` declared before the cached locals: no change.
4. Signed-char separator deref: worse (209).
5. Both tests on `m_local.m_size`: 422 bytes, over-CSE'd.
6. Local size via a signed `m_all_ones`: 207.

Remaining differences:
- Retail keeps `separator` in r4 as well as its spill slot. Its stack slots
  are sp+4 = i, sp+8 = next offset, sp+12 = separator; ours use another order.
- c_str() reuses the size test's byte (`lsls r1, r3, #24` ... `asrs; adds #1`).
- Retail reads `*separator` with `ldrsb`.

The `ldrsb` hints that the path or separator is not a plain unsigned `char`
in the original, or that the test is done differently.

## Round 21 (r21-d15): the string class is identified

Only the saved form was compiled again (424/422); attempts stay at 6.

`ldrb; lsls #24; cmp #255`, then `ldrsb; subs #1` in the local arm, then
`asrs #24; adds #1` for the second test comes from one class. `size()` and
`c_str()` both test `m_heap.m_all_ones` (signed char), and the local arm reads
`m_local.m_size`. GCC shares the test byte, but not the other union member's
field. A neutral snippet with only these two accessors gave the sequence
instruction for instruction. With `m_local.m_size` in both tests the local arm
loses its `ldrsb`. MenuWidget.cpp, which is exact, has the same class.

`*separator` read with `ldrsb` means that plain char is signed. All 118 exact
functions of tu-menufx compile to the same bytes with `-fsigned-char`, and also
with the class above. The proposal combines both: rollout/r21/proposals/0x3b11d8.md
in the pool worktree.
