# GS3DStuff::OptimizeHierarchy

The source is adapted from OpenGangstar/gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/rendering/GS3DStuff.cpp. Its matched catalogue entry and the
cross-game exact-byte report identify a four-byte counterpart.

The target symbol is
_ZN9GS3DStuff17OptimizeHierarchyEPN6glitch5scene10ISceneNodeE,
Thumb value 0x28eac5. Miami instructions at 0x28eac4 return zero.
The source reference declares a static scene-node-pointer function.
The transferred definition substitutes glitch::scene for irr::scene.
Only forward declarations are needed. Complete class layouts remain
unknown, and the pointer return type follows the reference declaration.

GCC 4.4.0 uses the isolated ARMv5TE Thumb flags recorded for
gs3dstuff-optimize-hierarchy in config/android-arm.json. These establish
the function body, without recovering original exception or unwind settings.
The pinned retail image is checked before byte verification.

Both record and build report:

```text
OK _ZN9GS3DStuff17OptimizeHierarchyEPN6glitch5scene10ISceneNodeE: 4 bytes at 0x28eac5 (compiled and linked)
Verified 3/8045 game functions, 12/918742 code bytes, 0/67236 data bytes
```

The existing accessor pair remains verified. Original annotated assembly
is retained. The four additional game bytes have no data or whole-unit
completion credit.

Objdiff CLI 3.8.1 report generation gives this symbol a
fuzzy_match_percent of 100.0 and matched_code of 4.
The copied reference license is preserved in
src/game/rendering/WCH-LICENSE.txt.
