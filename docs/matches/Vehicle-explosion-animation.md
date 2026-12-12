# Vehicle explosion and animation

The two units use separate partial declarations of Vehicle. Their reference is
`src/game/vehicles/Vehicle.cpp` in gangstar-wch-decomp at
`69988911f45f44aa0abe5305ed57be7161e1d984`, lines 1029 and 1362.
The [MIT notice](../../src/game/world/WCH-LICENSE.txt) covers the adapted code.
Miami's Android ARM image determines the layout and the five direct call targets.

## Finishing an explosion

[VehiclePostExplosion.cpp](../../src/game/vehicles/VehiclePostExplosion.cpp)
clears the byte at +0x384 and sets the byte at +0x385 before calling
`immobilize` and `hideWheels`. The WCH entry at 0x30a2ad uses the same fields
in that order. The Miami Thumb entry at 0x347e99 covers 36 bytes, including
the two-byte alignment instruction at +30 and the 0x385 literal at +32.
The alignment bytes are c0 46 in Miami and 00 00 in WCH.

## Changing the animation clip

[VehicleSetAnim.cpp](../../src/game/vehicles/VehicleSetAnim.cpp) reads the scene
node at +0x10 and takes the animator from the first list entry at +8.
The 92-byte Miami Thumb function at 0x347749 compares the new clip index
against +0x3d0. WCH at 0x309891 uses +0x3c4. Equal indices branch to +86.
On a change, the function sets the timeline scale and clip, stores the index,
installs the transition callback and restarts playback.

The boolean argument in r2 is unused. The scale travels from r3 through r8
to r1. The animator calls use byte offsets 56, 68 and 48 in the dispatch
table, and the timeline call uses offset 72. The names and return types are
inferred from WCH. Miami uses the glitch namespace where WCH uses irr.
These views describe only the accessed fields and dispatch slots.

## Comparison scope

Both units use the standard Thumb call bindings. The object has two
R_ARM_THM_CALL relocations at +18 and +24 in postExplosion and three at
+14, +76 and +82 in setAnim. Compare the complete linked spans at their
original addresses. The external addresses identify dependencies and add
no code coverage. The linked files are comparison artifacts only.
