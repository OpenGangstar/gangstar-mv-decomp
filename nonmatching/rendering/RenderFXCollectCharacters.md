# RenderFX::CollectCharacters (0x3b13a9, 236 B)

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
