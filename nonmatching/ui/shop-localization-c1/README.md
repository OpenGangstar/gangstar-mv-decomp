# Shop localization, first compiler attempt

The first object for `Widgets::Shop::UpdateLocalization()` has the expected
336-byte size. **50 of 248 bytes outside the object's relocation fields
differ from Miami retail.** This checkpoint earns zero production credit.
No link or Objdiff comparison was attempted. There is no Objdiff score.

## Target and source

The target is Thumb symbol 56742, `_ZN7Widgets4Shop18UpdateLocalizationEv`,
at `0x360e09` in Android `libGangster2.so`. The image SHA-256 is
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The complete extent is `[0x360e08, 0x360f58)`. Ghidra MCP returned 137
instructions covering the first 304 bytes, followed in memory by 32 bytes
of literals. All 336 memory bytes agree with the pinned image after removing
the Ghidra image bias of `0x10000`. The Shop vtable entry at table offset
32 points to this function. No direct caller appeared in the MCP call graph.

The source adapts [West Coast Hustle MenuWidget.cpp](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/ui/MenuWidget.cpp)
at commit `69988911f45f44aa0abe5305ed57be7161e1d984`. The WCH MCP memory
and retained linked function agree with the 332-byte WCH retail symbol at
Thumb entry `0x2ed6bd`. Both versions make 15 direct calls. Miami loads
the string manager at Application offset `0x179e0`, where WCH uses `0x44`.
The two games place their string lookups differently.

This directory preserves the [compiled candidate](ShopUpdateLocalization.cpp)
byte for byte, including its original relative license comment. From this
directory the [WCH MIT notice](../../../src/game/rendering/WCH-LICENSE.txt)
is one directory level farther up. See the [earlier research](../ShopUpdateLocalization.md)
for the initial uncompiled state and the dependency addresses.

The partial Shop view holds the RenderFX pointer at +8, four 12-byte items
at +20, the selected index at +68 and the availability text ID at +72.
The method uses a protected 128-byte stack buffer. Instructions place the
enabled flag in r2 despite an incomplete decompiler prototype. Complete
class layouts, inheritance, return types and original compiler settings
remain uncertain.

## Reproduce the first object

Use the Windows Android NDK r4b ARM EABI GCC 4.4.0 driver on PATH as
described in [the build guide](../../../docs/BUILDING.md). Run from the
repository root with an unused output path in an existing build directory.
The command preserves the input basename and original option order.

```sh
arm-eabi-gcc.exe -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -fstack-protector -c nonmatching/ui/shop-localization-c1/ShopUpdateLocalization.cpp -o build/ShopUpdateLocalization.o
```

The recorded object SHA-256 is
`c65c75cfbb18fae90dede2b2eae8dd1bdc8d4fbbbcdc8bfc69e43b2ab4529fbd`.
Compare only the selected function section. The incidental `Shop::Reset`
definition is outside this experiment. [Evidence](evidence.json) records
the symbol and image hashes, relocation identities and exact differing
offsets. Offsets below are decimal bytes from the start of the function.

## What differs

| Comparison | Compared | Equal | Different |
| --- | ---: | ---: | ---: |
| Complete object symbol against linked retail | 336 | 207 | 129 |
| Exclude 22 audited four-byte object relocation fields | 248 | 198 | 50 |
| Exclude only the 21 fields at corresponding offsets | 252 | 198 | 54 |

The 22 nonoverlapping REL fields comprise 15 Thumb calls, one GOT base
displacement at +304, one stack guard GOT reference at +308 and five
local string offsets at +316 through +332. The Application field offset
at +312 remains in the comparison. The first call to
`Application::GetInstance` occurs at +34 in the object and +38 in retail.
The second row excludes +34 through +37 and retains +38 through +41.
The last row retains both positions. These diagnostics do not establish
what a linker would produce.

The object adds the PC to the GOT displacement at +18, two bytes earlier
than retail. The prologue also schedules stack allocation and guard loads
differently. Other instruction ordering differences occur at +94 through
+99, +200 through +207, +214 through +217 and +240 through +243.

## Next experiment

One of six first-pass attempts has run. The pending second attempt keeps
the source and appends only `-mtune=xscale`, a setting used by other Miami
widget methods. Check whether scheduling restores the first call and GOT
calculation, then compare the entire extent and audit every relocation
again. Stop if three materially different forms yield identical unmatched
output or no supported change remains. A production match would require
ordinary linking at the retail address and independent Objdiff verification.
