# Widgets Disable family

Three Miami game UI functions have distinct 36-byte Thumb extents. Fresh Ghidra MCP listings and instruction references cover all 16 instructions per function on the pinned Miami image. Analysis addresses use the Ghidra image base of `0x10000`. The table gives native Thumb addresses.

| Function | Miami Thumb | WCH Thumb | Miami body SHA-256 |
| --- | --- | --- | --- |
| `Widgets::Statistics::Disable()` | `0x362ae5` | `0x2eeff9` | `dac9dc56fc078d6da55264683c21c8f64a36cfd6327114c11889b610d95387b0` |
| `Widgets::Achievements::Disable()` | `0x362b09` | `0x2ef01d` | `1cc6168516397502a06b07ab4b11079f69749d6246ae1681c080994be0f4bc53` |
| `Widgets::About::Disable()` | `0x362b2d` | `0x2ef041` | `483678e15027a986eb89df4b9b077b638f55194921bdbfb324efeda38f05dd52` |

## Source and layout

The [reconstruction](../../src/game/ui/WidgetDisableFamily.cpp) adapts `src/game/ui/MenuWidget.cpp` (lines 757, 764 and 1450), `WidgetDialog.h` and `RenderFX.h` from West Coast Hustle commit `69988911f45f44aa0abe5305ed57be7161e1d984`. The retained WCH compiler object and map establish sole section ownership. The linked WCH bodies were checked against pinned WCH retail locally after the WCH MCP endpoint was unavailable. The source retains the [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt).

The WCH and Miami instruction sequences have the same control flow and call roles. WCH uses a current-frame virtual slot at byte +300. Miami uses +312 in all three wrappers. About's animation pointer moves from +36 in WCH to +44 in Miami. Outside the two direct BL instructions, WCH and Miami agree on 27 of 28 bytes for Statistics and Achievements and 25 of 28 bytes for About. The normalized structural score of 1.0 measures instruction and call-role equivalence. The different immediates require Miami-specific source adaptations.

Each function calls the qualified base `MenuWidget::Disable()` at offset +4, reads the animation pointer at receiver +36, +40 or +44, and dispatches through the animation's native vtable at +18. The native address-point slot +312 identifies `gameswf::character::get_current_frame() const`. The selected wrappers store its result at receiver +32, then call `RenderFX::GotoFrame(gameswf::character*, int, bool)` at +30 with the animation, frame and `false`. The RenderFX pointer is at receiver +8. Fresh constructor evidence, About's `widgetAbout.anim` lookup and native vtable references corroborate the partial layout. The wrappers have no direct callers, global loads or string references. Separate vtable references identify each address. The concrete runtime animation type and the complete widget layouts remain unresolved.

The source uses isolated declarations for the measured prefixes and frame slot. The Statistics declaration follows the existing isolated constructor unit. The Achievements localization unit independently models other storage, and this unit models only what the selected methods access. The compiled source emits the three selected functions with no vtables or allocated helper payload.

## Original object and stock link

The GCC 4.4.0 source is byte-identical to the 3,185-byte private compiler input, with SHA-256 `786b1b83bcafb2fb3bf522a56badb8e4c2aef1b56b5dcc3d5b320f21813dc415`. Each section has 28 fixed bytes and two implicit `R_ARM_THM_PC22` relocations with addend -4. The existing default verifier binds the 84-byte native Thumb `MenuWidget::Disable()` at `0x362a91` and the 60-byte `RenderFX::GotoFrame(gameswf::character*, int, bool)` at `0x3b0a0d`. The private stock ordinary link resolved all six calls and reproduced all 108 selected bytes at their original addresses.

GCC exited zero with a recovered Cygwin fork retry on stderr and an empty stackdump. The initial wrapper stopped on that unexpected output. A separate offline audit verified the original object and its six relocations, preserving the stop receipt and diagnostics. The stock link reused that untouched object.

## Objdiff and publication status

The raw comparison scored 99.375% on both sides for each selected function. Each 16-row comparison has 14 equal rows and two differences at the original call relocations. The first Objdiff wrapper stopped after the raw CLI exited zero. Its validator expected a repeated source register in the display of the same-register shift encoded by `0x005b`. The offline continuation verified that Objdiff prints `lsl r3, #0x1` and rechecked every retained raw row, including the actual register and shift immediate from the Thumb bytes. The retained reference object and all six completed native stages carried forward to the linked-only run.

The independent linked comparison returned 100% for each of the three functions on both sides. Each reciprocal pair covers all 16 instructions and 36 bytes. The linked-only process exited zero and reached zero active Job processes with the driver signalled. The independent audit rehashed 151 input pins and preserved all 26 prior outputs. The linked comparison used the untouched private stock ELF and the same verified retail reference.

| Private artifact | SHA-256 |
| --- | --- |
| Original GCC object, 1,640 bytes | `c8628e3bea175d3516c20bc65e4c1ebc4f0f0d8a8ed46d80c4bd61f52d9c3a13` |
| Stock linked ELF, 3,923 bytes | `77d7a7abdba8412feb25a2051f7ce871382e5ab1b28b51d9544fa0ec9ce56e7a` |
| Retail reference, 1,126 bytes | `70896a34c1650ce699cfb052e0f44fc4e43ed040643bdb7c2d04b9afd32ac37c` |
| Raw Objdiff report | `dd8e1a8da61581d0cc25c5a8db998bd03697727d32d411399dd9abcc17f16235` |
| Original Objdiff stop receipt | `2ef2ce7c465c10d25faeef3f79e69551a4f2455c88b6f35a550478ff12080a31` |
| Offline raw verification | `56864f8a4269e8061ca67cf184e471fffa544011d0f6ebce6cb4fdd0a1aef7ac` |
| Independent raw review | `dbe9a6b03e13ea16d3095ac8621755c49d3545c1c66e58e8e5ba34f65d36c0f9` |
| Linked Objdiff report | `b065cab1a8bf77e973e225a70364fd8444e4c5147bee270454a57096403b56a2` |
| Independent linked-only review | `1d575cab9be7eb35ef1d3d08ed6555018b996ed1e4209e71fdbe6d2495648e34` |
| Linked-only terminal receipt | `19dd691607b858bbef0a9bccb2c99c09a0319ae00f68676001d299354d0b48f2` |

The canonical retail record and rebuild reproduced the three complete compiler/reference/link artifact roles and all 108 selected game-code bytes. The full regression suite and installed retail-free replay also passed independent review. The native callees, vtables and complete translation units carry zero credit. See the shared [production checkpoint](../MATCHES.md#hud-widget-and-weapon-reuse-checkpoint) for exact gate evidence and the clean-clone and CI publication requirements.
