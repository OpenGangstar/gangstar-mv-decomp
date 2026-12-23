# MyBillboard destructors and thunks (CustomSkyBoxSceneNode.cpp)

Unit `tu-custom-sky-box-scene-node`, source `src/game/rendering/CustomSkyBoxSceneNode.cpp`. Eight
functions, 276 bytes.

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

## Verification

All 27 selections of the unit are exact after linking. The new ones:

    EXACT tu-custom-sky-box-scene-node _ZThn4_N11MyBillboardD1Ev size=20 sha256=046c33998f2a539209cef0a3a9eda134ffac2204b1c1b8d5db01eaba5248334a
    EXACT tu-custom-sky-box-scene-node _ZN11MyBillboardD1Ev size=84 sha256=c707b005d82ddde85c91cedba5dec891eda2595bc813a807fff3e4d49bd2e52d
    EXACT tu-custom-sky-box-scene-node _ZTv0_n24_N11MyBillboardD1Ev size=16 sha256=bde9a618dac3adea0c02bcd7c74fe2e9463ee2d04fcadd947dc30a28ca708e75
    EXACT tu-custom-sky-box-scene-node _ZTv0_n12_N11MyBillboardD1Ev size=16 sha256=8ccfbe06ad1881080b3c9f597f2e4c8cf100a4d73f599f0bd6051bd3a7d2ed85
    EXACT tu-custom-sky-box-scene-node _ZThn4_N11MyBillboardD0Ev size=20 sha256=046c33998f2a539209cef0a3a9eda134ffac2204b1c1b8d5db01eaba5248334a
    EXACT tu-custom-sky-box-scene-node _ZN11MyBillboardD0Ev size=88 sha256=2691f21f8148a463ab4dacd2fbcb3ff7e44d9111f936599014e070a72db1214d
    EXACT tu-custom-sky-box-scene-node _ZTv0_n24_N11MyBillboardD0Ev size=16 sha256=040d2561940abe96e556f857185cd1033621c7f1a73022734d2967a953d6c14b
    EXACT tu-custom-sky-box-scene-node _ZTv0_n12_N11MyBillboardD0Ev size=16 sha256=0a4c5e12b7f19783a911b8e8103f76a2808c4f92dff73c1fc2aae77d98209165

The vtables, construction vtables and VTTs are `comdat_referrers` and equal retail. The two
`_ZTv0_n24_` thunks are `kept_weak`, because no emitted table points at them. GCC also emits its own
constant-propagated clone of the CBillboardSceneNode base destructor (retail `.clone.4` at 0x2de748,
`.clone.2` in our object, 144 bytes). It is a `verified` local extra and earns no credit.

## Engine functions kept from this file

The construction vtables make GCC emit the destructors of IBillboard, IBillboardSceneNode and
CBillboardSceneNode with their thunks: 18 functions between 0x2dced0 and 0x2ddb1b. Retail kept these
copies from this file's object. They are `library_comdats`: compared with retail one by one, never
credited. 16 of them lie in four shared sections (`"shared"`), and IBillboard D1 (0x2dced0) is the
first function of the object. Both cases need got-tools v3.7.16 (docs/BUILDING.md).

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
