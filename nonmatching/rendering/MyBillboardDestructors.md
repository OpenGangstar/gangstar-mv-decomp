# MyBillboard destructors and thunks: exact after linking, blocked by the ownership rules

Source: `MyBillboardDestructors.patch` (apply it to `CustomSkyBoxSceneNode.cpp` and
`config/android-arm.json`). It replaces the earlier thunk-only source.

| Symbol | Address | Size |
| --- | --- | --- |
| `_ZThn4_N11MyBillboardD1Ev` | 0x2de7d8 | 20 |
| `_ZN11MyBillboardD1Ev` | 0x2de7ec | 84 |
| `_ZTv0_n24_N11MyBillboardD1Ev` | 0x2de840 | 16 |
| `_ZTv0_n12_N11MyBillboardD1Ev` | 0x2de850 | 16 |
| `_ZThn4_N11MyBillboardD0Ev` | 0x2de860 | 20 |
| `_ZN11MyBillboardD0Ev` | 0x2de874 | 88 |
| `_ZTv0_n24_N11MyBillboardD0Ev` | 0x2de8cc | 16 |
| `_ZTv0_n12_N11MyBillboardD0Ev` | 0x2de8dc | 16 |

## State

With the patch, `tryunit` links the unit and prints EXACT for all 27 selections: these eight functions
(276 bytes) and the 19 that the unit already selects. They are still not selected, because
`check_repository` refuses the unit, for the reason below.

GCC also emits its own constant-propagated clone of the CBillboardSceneNode base destructor (retail
`.clone.4` at 0x2de748, `.clone.2` in our object; 144 B). It is a `verified` local extra: its linked
bytes equal retail. The vtables, construction vtables and VTTs are `comdat_referrers` and equal retail
too. The two `_ZTv0_n24_` thunks are `kept_weak`, because no emitted table points at them.

## What blocks it

The construction vtables of MyBillboard make GCC emit the destructors of three engine classes with
their thunks: 18 functions between 0x2dced0 and 0x2ddb1b. Retail kept these copies from this file's
object. After the link all 18 equal retail, relocated words included. But no declaration fits them:

- As plain extra definitions `check_repository` refuses all 18: "is not a game function in
  config/tu.tsv". That is right, because nothing compares the bytes of a plain extra.
- `foreign_comdats` is for copies from another object. Its v3.7.15 rule refuses them rightly.
- `library_comdats` is the right kind, but its rules (v3.7.14) do not cover this layout:
  - 16 of the 18 share a section with a thunk, and a library COMDAT must be alone in its section.
  - The four `_ZThn4_` thunks are ARM code, so `$a` marks their start, not `$t`.
  - `_ZTv0_n24_N6glitch5scene19CBillboardSceneNodeD0Ev` (0x2ddafc) has no mapping symbol, because it
    continues the Thumb code before it. The start of its section (0x2ddad4) has one.
  - `_ZN6glitch5scene10IBillboardD1Ev` (0x2dced0) is the first function of this file in retail, and a
    function at the edge of the file's range is refused.

The earlier refusal of the `.LTHUNKn` aliases is gone since got-tools v3.7.16.

To unblock: `library_comdats` needs a rule for a shared section in which every member is a library
COMDAT and the section start carries the mapping symbol, and a decision about the function at the edge.

## What mattered (5 of 6 attempts used for D1 and D0)

1. `__attribute__((used))` on the inline destructor: the CBillboardSceneNode destructor is inlined.
2. The same with that destructor `noinline`: a call, but with the VTT argument. `noinline` stops the
   clone, and the MyBillboard base destructor that `used` emits passes an unknown VTT.
3. `SunMoonBillboardSetup` in the unit as an uncredited extra definition, so that its inline
   constructor makes GCC emit the vtable and through it the destructors, without `used`: still no clone.
4. Without `noinline`: inlined again.
5. `-finline-limit=72`, which 19 other units use: all equal. The value itself is not proven.

`ISceneNode` needs its real virtual functions (taken from `BulletTraceManager.cpp`), since the
vtables are now emitted.
