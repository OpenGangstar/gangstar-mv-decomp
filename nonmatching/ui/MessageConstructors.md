# Message constructor research

A single GCC 4.4.0 compile emitted both Miami Thumb variants at their retail size of 140 bytes. Each differs from retail at 11 byte positions outside relocation sites. Both remain pending with zero code, data, dependency or complete-unit credit.

| Variant | Retail Thumb value | Retail body SHA-256 |
| --- | --- | --- |
| C1 | 0x2bb779 | 8112ec7a6803f69759ddfffa28ec91f7e61bed1c2832f9e4cb59b9854217c485 |
| C2 | 0x2bb805 | c8c3874a6448b3835f6eb452d7fee61655aa9340dbebf4721aac26f9cb868421 |

## Retail evidence

The fresh read-only Ghidra MCP capture contains 401 responses. Its program SHA-256 is ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21 with image bias 0x10000. Both complete memory ranges agree with the pinned ELF and committed listings, including the terminal NOP and three literal words. Each Ghidra instruction listing covers the first 126 bytes. The complete selected graphs confirm two calls to C1 from CHudManager::load and one call to C2 from each MissionObjective variant. The constructor dispatches directly to HudElement C2, CustomAlloc, AnimObject C1 and AnimObject::SetAnim(int,int) at offsets +0x1a, +0x5c, +0x62 and +0x70.

The first allocation is a 44-byte AnimObject. It records line 22 and allocation tag 1, receives the original sprite at offset 40 and uses SetAnim(-1, 0) with the current animation read back from Message. The Message GOT slot at 0x6760e4 resolves to the vtable at 0x6435f8 with address points +8, +84 and +112. The filename is the 65-byte NUL-terminated string at 0x5b9ab0. The first Message-specific field is the AnimObject pointer at +88. Its animation values, text slot, timer, animation ID and current text ID occupy the next six words. The constructor leaves the 32-byte text buffer alone and clears byte flags at +148 through +150. The full HudElement and AnimObject declarations, complete enum, original member names and runtime behavior remain provisional.

## WCH source provenance

The source adapts Message.cpp from West Coast Hustle commit 69988911f45f44aa0abe5305ed57be7161e1d984, blob fefa249afd198c1f305183c6d39350955dd202c3. The pinned Message.h, HudElement.h, FrameInterfaces.h and TouchInterfaces.h support the partial class declarations. Both WCH constructor aliases share the 136-byte Thumb body at 0x329101 with SHA-256 5475510ccea68d2d151767324c785c261d2890fbea5d9759599c2bf3f8f0ebf6. Those bytes agree with the preserved WCH linked ELF. The WCH initializer list carries the same defaults. Miami's larger HUD base, allocation arguments and two-argument SetAnim are supported by Miami's own evidence. The adaptation retains the [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt).

## Compiler result

GCC returned zero with empty stdout and stderr. The 2,052-byte object has SHA-256 345167307f5e256a9ecc560d90f82728857f44fc2c47e1b7a4efa8963174a797. Its two selected bodies are identical at SHA-256 ab7e979f2536c5d1c06e6495f89672473711da421cbc871ba4283d59ec6cbba9. Both have all four retail call offsets and seven canonical REL roles, including the GOT base, vtable GOT slot and local filename. The compiled filename pool contains the 65 expected bytes and three zero padding bytes. Per variant, 33 raw byte positions differ, 22 within the relocation sites. Outside those sites, 101 of 112 byte positions agree.

| Thumb halfword offset | Retail | Object | Retail operation | Object operation |
| --- | --- | --- | --- | --- |
| +0x22 | 4919 | 66a5 | Load filename offset | Store -1 to timer |
| +0x26 | 66a5 | 66e5 | Store -1 to timer | Store -1 to animation ID |
| +0x28 | 1871 | 6725 | Add GOT base to filename offset | Store -1 to current text ID |
| +0x52 | 66e5 | 490d | Store -1 to animation ID | Load filename offset |
| +0x56 | 6725 | 2216 | Store -1 to current text ID | Load allocation line 22 |
| +0x58 | 2216 | 1871 | Load allocation line 22 | Add GOT base to filename offset |

The exact differing byte offsets in both variants are +0x22, +0x23, +0x26, +0x28, +0x29, +0x52, +0x53, +0x56, +0x57, +0x58 and +0x59. Both LDR encodings target the filename literal at +0x88. The two instruction orders prepare the same inputs to CustomAlloc. Ordinary relocation leaves the 11 positions unchanged. The sealed compile produced no compiler dumps, so the pass responsible for the order is unknown. The independent object review confirmed these differences. No normal link or Objdiff ran for this candidate.

With the pinned NDK r4b GCC 4.4.0 on PATH, the inactive source can be compiled from the repository root:

```sh
mkdir -p build
arm-eabi-gcc -O2 -fpic -fno-rtti -fno-exceptions -fno-unwind-tables \
  -fno-asynchronous-unwind-tables -mthumb -march=armv5te -mtune=xscale \
  -ffunction-sections -fdata-sections \
  -c nonmatching/ui/MessageConstructors.cpp -o build/message-constructors.o
```

Local receipts are preserved under the ignored build directory. The fresh capture is build/message-ctors-reuse-20261211/fresh-miami-context.json, SHA-256 e8c1a99e1edf1f9b786c908a06462c9788533b98605873a8bbcfccae6d96442e. The direct ELF audit is first-object-readonly-audit.json in that packet, SHA-256 d9fc38f274e4e57d7cff8efbfb10d77dce220b69b04a64559e594de3a89095b7. The independent review receipt is message-v2-actual-object-review.json, SHA-256 736d1bbff1b0e283f06aff08aa463fb50beea0510abcb570e59a8758cb1e7add.

The canonical source removes one trailing blank line to satisfy the staged
whitespace check. Its SHA-256 is `9d1396e14c782b7575991da807d737adbee6716accef00bcf00d54c67379493e`; the original
compiler input remains `0cf26bf7dae3b4f1f5a034bceca9d3ea79c9ea769b319ece947878c8487ed317`.
All comments and method bodies are unchanged. The compiler artifacts above
belong to the preserved original input, and this source remains uncredited.
