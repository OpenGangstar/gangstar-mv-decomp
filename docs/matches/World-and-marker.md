# World lookup and vehicle marker

These definitions follow the matched West Coast Hustle implementations at
commit 69988911f45f44aa0abe5305ed57be7161e1d984, in
src/game/world/World.cpp and src/game/vehicles/Vehicle.cpp.
The existing cross-game report pairs both by exact bytes and normalized
symbol. The reference license is retained in
src/game/rendering/WCH-LICENSE.txt.

Miami World::GetGameObjectByName occupies four Thumb bytes at 0x2b4508
(symbol value 0x2b4509). It returns zero without accessing arguments or
object storage. The provisional bool return follows the reference.
Complete class layout and original return type remain unverified.

Vehicle::getMarkerType occupies six Thumb bytes at 0x335c60 (symbol value
0x335c61), returning -1. The weak definition follows the reference. Its
original enum and virtual-table layout remain unverified. The isolated
partial declaration supplies only the callable member signature.

Both use the GCC 4.4.0 ARMv5TE Thumb flags recorded in android-arm.json.
Verification against the pinned Miami image reports:

```text
OK _ZN7Vehicle13getMarkerTypeEv: 6 bytes at 0x335c61 (compiled and linked)
OK _ZN5World19GetGameObjectByNameEPP10GameObjectRiPKc: 4 bytes at 0x2b4509 (compiled and linked)
Verified 5/8045 game functions, 22/918742 code bytes, 0/67236 data bytes
```

The three existing matches pass in the same build. Original listings
remain committed. These isolated body matches add ten game bytes and
establish neither full-unit completion nor original unwind settings.

Objdiff CLI 3.8.1 reports fuzzy_match_percent 100.0 for each new symbol.
