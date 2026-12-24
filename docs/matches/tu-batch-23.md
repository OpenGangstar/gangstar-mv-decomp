# TU rollout batch 23

The twenty-third batch after [batch 22](tu-batch-22.md). It adds 2 functions (3,456 bytes) to 2 existing translation
units and releases `got-tools-v3.7.18`. The scope and the headers are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x31ca7c` | `Character::loadAnimationFiles()` | Character.cpp | 2996 |
| `0x3636b8` | `ASprite::GetPixelInfoInFrame(int, int, int, int&, int&)` | ASprite.cpp | 460 |

`GetPixelInfoInFrame` matched as an object before. The verifier refused its unit, because `Rct<int>`'s vtable and destructors refer
only to each other.

## Verifier

The project owner approved two changes. Both concern foreign COMDATs: weak copies that the linker kept from another
file. They are compared with retail and never credited. The rules are in `docs/BUILDING.md`, the tests in
`tests/test_tu_v3718.py`.

- A binding may be used only by a foreign COMDAT function, as was already allowed for library COMDATs. A use counts only for
  the declared kind of binding, and the declared address or slot is compared with the linked site, in replay too.
- A vtable counts as unreferenced when only its own class's destructors refer to it and they are foreign COMDATs too.

## Character::loadAnimationFiles

Only the order of seven stack slots differed. GCC orders the spilled string addresses by a hash of their label names, so the slots
depend on how many strings the functions emitted earlier use. Two changes of `Character.cpp` give retail's number:

- `AnimationManager::getInstance` is compiled inline, as retail's string pool shows. Its copy is a foreign COMDAT, which needs
  the first verifier change.
- `Character::lowerWeapon` calls `setAnimation2` directly. An inline helper there made GCC emit five functions after
  `loadAnimationFiles` instead of before it.

The project owner allowed a seventh attempt, in which the function matched. The other 266 functions of the unit kept their bytes.

## Totals

All 222 units were compiled, linked and compared with retail again with the new verifier.
`record` verified 7,745/8,016 game functions, 682,160/915,850 code bytes (74.48%) and 256/67,204 data bytes, with no mismatches.
