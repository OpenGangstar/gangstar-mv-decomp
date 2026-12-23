# GameObjectManager::GetMetatypeFromName (0x29e29c, 268 bytes): matched

Symbol: `_ZN17GameObjectManager19GetMetatypeFromNameEPKc`, Thumb 0x29e29d. Status: matched with one further form,
which the user allowed. The number of earlier forms was never recorded; the old note listed the kept form and six
variants, so this is about the eighth. The source is in `src/game/world/GameObjectManager.cpp`, unit
`tu-game-object-manager`.

## What decided the match

The body is the one from the near miss. Only its place changed: it is now in its real file, with that file's class
views.

The near miss was a separate file and differed in one place: `movs r4, #0` came after `str r0, [sp, #12]` in front of
the loop. GCC creates the PHI nodes at the loop head by walking a hash table of declaration UIDs whose size is a
prime (31, 61, ...). The order is normally that of the declarations, but it wraps when the UIDs cross a multiple of
the prime. In the separate file `bestLength` had UID 1891 = 31 * 61, so the PHI order was bestLength, i, result. That
reversed the two instructions.

In the real file the UIDs are 4366, 4367 and 4368, which cross no multiple of 31 or 61. The PHI order is result,
bestLength, i, and the instructions come out as in retail. The UIDs were read with `-fdump-tree-ssa-uid` from a
scratch copy with an unrelated body in this place, before the function itself was compiled there.

Adding or removing declarations earlier in the file can move the UIDs across such a multiple and break the match
again. If that happens, check the UIDs before changing the body.
