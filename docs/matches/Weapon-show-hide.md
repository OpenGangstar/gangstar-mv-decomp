# Weapon::show and Weapon::hide

The ordinary production link reproduces both complete Miami functions.
The default direct Thumb-call unit selects 146 game-code bytes. The full
retail record, rebuild, regression suite and installed retail-free replay
passed independent review. See the shared
[production checkpoint](../MATCHES.md#hud-widget-and-weapon-reuse-checkpoint)
for the exact evidence and remaining publication gates.

## Retail behavior

| Miami symbol | Thumb address | Selected bytes | SHA-256 |
| --- | --- | ---: | --- |
| `_ZN6Weapon4showEv` | `0x2c5611` | 76 | `af627c67c328fba179fad89b6ac11fd13341e688ac55d7d7449b5b6e777b1b30` |
| `_ZN6Weapon4hideEv` | `0x2c565d` | 70 | `1a51b02947534af5a27798ec033ecc634299c50f087e5ed4f415e5de43a8bcc6` |

Live Ghidra reads at base `0x10000` agree with the complete selected
spans in the retail ELF, SHA-256
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The bodies have 34 and 31 Thumb instructions. Each starts with a Thumb
mapping and contains neither literal pools nor dynamic relocations.
Ghidra reports eight direct callers of `show` and three of `hide`,
including the paired calls in `CHudManager::update`.

Both methods accept `this` in r0. They set visibility for the primary
scene node at +0x10 and, when `isDouble()` succeeds, the secondary scene
node at +0x94. Both test `isGun()`, then `isProjectile()`, then
`getWeaponType() == 2` in short-circuit order. `show` additionally
requires mask 2 in the inherited halfword at +4. The virtual dispatch
passes the node pointer in r0 and the requested bool in r1.

Miami's `ISceneNode` constructor establishes the primary vptr at
`_ZTV + 0x1c`. The virtual slot at vptr +0x48 resolves to the base
`setVisible(bool)` implementation at Thumb `0x3e93f9`, which changes
mask 1 in the node word at +0x11c. The scene node receivers may use
derived virtual tables. The partial declarations preserve the consumed
fields and slot. Complete inheritance, unrelated virtual signatures,
and the original name of the inherited flag remain unresolved.

## WCH provenance

The source follows the matched WCH `Weapon.cpp` lines 83–97 at commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. Its Git blob is
`96a930c3395a9d13d3cc61bc58bce221df874d6b` and raw SHA-256 is
`308b58ffe145ab438bb894905f383e37e8ac41bb8d4112bb5ef5bb8bb9bc1b7e`.
Each WCH body is 56 bytes at Thumb `0x3303d1` and `0x330409`. Both
complete selections in the retained `weapon.elf` match the WCH retail
image with SHA-256
`b322b642d365a34c48e140234b7ef4efd965d1e81acd2b95d9034e2f4386ea8a`.
The retained link has SHA-256
`667f9a3d899b990a94076ac415f68bb28e3c948e0a13a0cf958856b91c6e6002`.
The WCH endpoint was unavailable, so the comparison used the pinned
local retail ELF, match report, compiler object, linked ELF and map.
[WCH implementation](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/combat/Weapon.cpp#L83-L97)

WCH uses a five-block path through its two eligibility predicates and
the same two visibility dispatches. Miami adds the type-2 fallback to
both checks and the halfword guard to `show`. Its secondary pointer
moves from WCH +0x6c to +0x94 and the virtual slot moves from +0x50 to
+0x48. The same four named Miami helpers are bound directly in each
compiled method. The MIT notice is already retained in the repository.
[WCH license](../../src/game/world/WCH-LICENSE.txt)

## Original object and normal link

The untouched 2,448-byte LF source has SHA-256
`b7b262e3bb4404c534519a2045eb967ed2443cc647cd4fec4a661e98ae4ca669`.
The private GCC 4.4.0 command used these eleven flags.

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

The original object contains four canonical Thumb BL relocations per
method. All 114 other selected bytes agree with retail. The first
audit's provisional shape result came from the empty `.text` Thumb
marker and `hide`'s 72-byte physical section. The 70-byte symbol
excludes the two trailing alignment bytes `c0 46`. The retained
continuation verified the exact original object and classified its
Cygwin child-fork diagnostic. The single GCC driver returned zero with
zero active Job processes, an empty stdout and an empty stackdump.

The ordinary placement link preserves both compiler sections. A
zero-payload seed supplies four absolute Thumb function declarations.
The linker resolves all eight direct calls and leaves no relocations.
Both physical sections, including the alignment bytes at `0x2c56a2`,
agree with retail. The map attributes both code sections to the
compiler object. The four helper bodies, alignment bytes and engine
declarations earn zero credit.

## Actual Objdiff 3.8.1

| Method | Raw retail side | Raw compiler side | Linked retail side | Linked compiler side |
| --- | ---: | ---: | ---: | ---: |
| `show` | 99.411766% | 99.411766% | 100.0% | 100.0% |
| `hide` | 99.354836% | 99.354836% | 100.0% | 100.0% |

Each report covers all 65 selected instructions across both methods on
both sides. The raw differences are confined to the eight direct-call
arguments. The linked report uses the ordinary ELF and has no selected
differences. Independent review checked the decoded opcodes, operands,
branch destinations, symbol pairing and complete output receipts.

| Private artifact | SHA-256 |
| --- | --- |
| Live target capture | `ba5305fde82eb9bd698aec20be7b902686d462d8364d1307a303632eaa97dc8d` |
| Live context and call sites | `92c08ad2a075fb728aedd63da62e376f17d496eebf2493e285d8151573376cc5` |
| Retail and CFG comparison | `2625564e988413ba174197a65f1ae3074b98b13f2278d8d6865decec6a8d96a6` |
| Original compiler object | `27bf9f0eec3f33ead15f0613c572eb53393138600f4e9077e9090f6f3a227196` |
| Original object continuation | `593de762d223ad7e15f49f61384fe1eccf9284161b0cda894800ea58985db8a6` |
| Ordinary linked ELF | `9daf7ccd8b651c0cdfea93e0faafec296fc807b25de6bda85c5c6028411308a8` |
| Link ownership map | `6bb98366f1d14a8d0837637cea08f27e87b99dcc4368bf0e7ae5a73feb7749ae` |
| Independent normal-link audit | `4b3aa694d2de20d9eede29f341c5741e674ff104c09ca7cd279c25816489cb33` |
| Stock retail reference | `c4d2bc408cf5c1fecc12e023122b057c030338360f0f34a4f34770b073e5d97e` |
| Raw report | `f73586b6cd397e0016595b0a056fb147167f2d3c986bfbd774abd7063b77312d` |
| Linked report | `bb01044a443966a4f6636acdd84fe8f8517cea58925fcfaaa9a279e1e70573ac` |
| Independent actual Objdiff audit | `b6c877826f06d5cbf027ccb9de0c6721082f0faf899e566540d1adf5f1624005` |
