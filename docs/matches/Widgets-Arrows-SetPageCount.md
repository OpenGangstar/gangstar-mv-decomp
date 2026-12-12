# Widgets::Arrows::SetPageCount

The [Miami method](../../src/game/ui/ArrowsSetPageCount.cpp) occupies 112 bytes
at Thumb entry `0x35e0cd`. Its WCH counterpart occupies 100 bytes at Thumb
entry `0x2ebe9d`. The implementation adapts `src/game/ui/MenuWidget.cpp` and
`src/game/rendering/CharacterVisibility.h` from gangstar-wch-decomp commit
`69988911f45f44aa0abe5305ed57be7161e1d984` under the existing
[MIT notice](../../src/game/rendering/WCH-LICENSE.txt).

When the count changes or reset is set, Miami preserves a positive current
page, capped at the new count minus one. This rule also applies during reset.
Otherwise, within that update, the requested page is accepted only if it is
nonnegative, below the count and reset is clear. The order of those signed
comparisons accounted for the six differing bytes in the first build.

The count and current page occupy offsets 20 and 24. A change or reset sends
event 2 to the listener at offset 12 if present. Miami dispatches through
virtual table offset 60, where WCH uses 52. Miami reloads the count after
the callback and writes whether it exceeds one to byte 171 of the character
pointed to at offset 4. WCH calls through virtual table offset 324 for this
operation. These observations identify only the fields and slots used here.
Other virtual signatures and the full class layouts remain unresolved.

The second private build and its ordinary original-address link each matched
the complete retail span of 56 Thumb instructions. The function has no
relocations or alignment tail. The stock reference also reproduced all 112
bytes with a single Thumb mapping at offset zero.

Against that stock reference, the private raw object and linked ELF each
scored 100% on both sides of the Objdiff symbol comparison. Each report
covers all 56 instructions, including 16 local branches and the indirect
listener call at offset 46. The linked comparison gives the empty target
data and BSS sections zero. The percentages above apply only to the function.
The private build used CRLF line endings. The repository source uses LF and
requires separate verification in the standard build.
