# MyBillboard destructors and thunks, blocked by one linker-stage check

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

With the patch, `tryunit --measure` gives equal size and `non_reloc_diff=0` for all eight functions
and for the 18 functions the unit already selects. This compares the object only. The unit has not
been linked, so nothing here is exact yet.

GCC also emits its own constant-propagated clone of the CBillboardSceneNode base destructor (retail
`.clone.4` at 0x2de748, `.clone.2` in our object; 144 B). Outside the relocation fields it equals
retail, as do the uncredited IBillboard, IBillboardSceneNode and CBillboardSceneNode destructors and
their thunks.

## What blocks it

The full run stops with

    .text._ZN6glitch5scene19IBillboardSceneNodeD1Ev: a shared code section defines undeclared symbols: .LTHUNK4

The construction vtables of MyBillboard make GCC emit the IBillboardSceneNode and CBillboardSceneNode
destructors. Each shares its section with a `_ZThn4_` thunk, for which GCC adds a local `.LTHUNKn`
alias of the destructor. `check_shared_code_group` in `tools/got_generic.py` refuses that alias in a
section of extra definitions, while the same alias is accepted beside a selected function. These
library functions have no `tu.tsv` row, so they cannot be selected instead.

To unblock: let that check accept a local `.LTHUNKn` that has the value and size of a declared member.
Then add the `comdat_referrers` entry of `_ZTV11MyBillboard`, the `verified` digests of the clone and
whatever the later checks ask for. Those later checks have not been reached.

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
