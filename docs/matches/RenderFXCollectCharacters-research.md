# RenderFX::CollectCharacters (0x3b13a9, 236 B)

Update 2026-12-25 (round 29, r29-w3): matched, 236 of 236 bytes, in `src/game/rendering/menufx.cpp` (unit `tu-menufx`).
Eleven attempts in total, four in this round.

1. The name test and the empty-name test are nested `if` statements. Each condition with a call becomes its own
   0/1 value, and jump threading then gives the push block a low frequency. One joined condition keeps 738 for the
   store block, and the reserve call stays inline (234 bytes).
2. The flag tests are plain `flags & 4` (50%). With `(flags & 4) == 4` (28%) the push block has frequency 104, the
   old size loses its place before the buffer pointer in the allocation order, and r2 and r3 swap. With 184 all registers are
   retail's.
3. Without the 0/1 values (early `break`) the push block has 634, and `this` takes a low register (232 bytes).
4. The append is the unit's `push_back_construct`, and the name length comes from the signed size byte.

Source: `RenderFXCollectCharactersPersistCore.cpp` (main already holds an earlier attempt as `RenderFXCollectCharacters.cpp`), adapted from WCH menufx.cpp with
the Miami layout:
- visible flag at +0xab, sprite enabled flag at +0xfa
- name tu_string at +0x44
- children array at +0xb8
- matches array at RenderFX+4
- is(2) at vtable slot 2

Externals: `gameswf::array<character*>::reserve` and strstr (PLT
0x27f00c). The recursive self-call is a same-unit call.

Status: nonmatching. The best attempt (the one kept here) is 252 B against
retail's 236.

Matches: visibility and enabled tests, the strstr name filter with heap
and local buffer selection, the flags&4 empty-name test, push_back, and
the child recursion loop.

Remaining differences:
- Retail places the push_back `reserve` call out of line (`bgt`). Ours
  keeps it inline (`ble` over it).
- Ours tail-duplicates the second `is(2)` virtual call into the
  empty-name path.
- Ours loads the tu_string size byte with ldrb plus a sign-extend where
  retail uses ldrsb.

Tried: nested ifs for the name filter, and a plain `char` size byte with
`-fsigned-char` (worse, 6 more instructions).

## Attempt count: at least 7 (limit 6)

RenderFX-collect-characters-research.md has four forms and this note implies at least three.

## Round 21 (r21-d15): causes

Only the saved PersistCore form was compiled again (252/236).

1. The name length: retail has one `ldrsb`, then `subs r2, r3, #1; adds r3, #1; beq`. That is `size()` testing
   `m_heap.m_all_ones` (signed char) and reading `m_local.m_size` in the local arm. A neutral accessor snippet
   gave this sequence. The saved form tests `m_local.m_size`, which gives `ldrb` and a sign extension. See
   RenderFXDepthSearch.md for the same class.
2. The block order: the simulator reproduces the saved form. It gives retail's order (reserve call out of line, no
   copy of the second `is(2)`) only when the `flags & 4` arm has about 25% or less (50% here) and the reserve branch
   about 21% or less (29% here, from the call estimate).
3. `this` and `flags` swap r8 and sl. This should follow from the reserve block becoming cold.

No source form with both estimates of point 2 was found, so there is no proposal.

Free recheck 2026-12-25 (not counted): RenderFXCollectCharactersPersistCore.cpp in today's tu-menufx: 252/236, 136 differing bytes.
