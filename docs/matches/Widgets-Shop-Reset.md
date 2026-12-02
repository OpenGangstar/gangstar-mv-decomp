# Widgets::Shop::Reset

Reference source is gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuWidget.cpp,
including its local Widgets::Shop declaration. Base storage declarations
are in src/game/ui/WidgetDialog.h. License remains in
src/game/rendering/WCH-LICENSE.txt.

The cross-game report identifies the WCH counterpart at Thumb symbol
0x2eefa5 as exact with byte and normalized-symbol agreement.
The Miami symbol is _ZN7Widgets4Shop5ResetEv, Thumb value 0x35e14d,
with 32 instruction bytes at 0x35e14c.

Ghidra MCP retrieved exact disassembly, bytes, function boundaries,
decompiler guidance, callers/callees, incoming references and outgoing
references for all 16 instructions before source changes. Ghidra addresses
add 0x10000, giving 0x36e14c through 0x36e16b. The body writes four
12-byte records starting at this+20. In each record textId is -1 and
value/flags are zero. The reference loop expresses these writes directly.

There are no body calls, globals, strings, literal pools, stack accesses,
jump tables or branches. MCP reports callers in
Menus::ServiceWeaponShop::Refresh and Menus::ServiceCarRental::Notify.
Instruction alignment is two bytes and word stores require four-byte
object alignment.

MCP disassembled both Shop constructors at 0x36f820 and 0x36f86c,
SetItem at 0x3703a8 and the availability/selected-item accessors.
The constructors initialize four records with stride12 from offset20.
SetItem independently uses index*12 and fields+20/+24/+28. The base
MenuWidget constructor at 0x36f4f4 establishes pointer words at0/4/8/12
and visible/enabled byte fields at16/17. Native alignment places the item
array at20 without explicit padding. The 36-byte Shop vtable and incoming
references were retrieved at Ghidra0x660e98 (retail0x650e98).

The submitted partial storage view uses opaque pointer types for the
base prefix and an Item array. Its field names follow the reference.
Complete inheritance, virtual slots, trailing selected-item/availability
storage and full class size remain outside this function-body verification.
Void return follows the reference; Ghidra labels this a thiscall member
with an undefined database return declaration.

No Ghidra writes were performed. Proposed annotation records four Item
records at offset20 with stride12 and reset values, plus the verified
object/linked match and complete-layout uncertainty.

With GCC 4.4.0 and the existing isolated ARMv5TE Thumb flags, the unchanged
reference loop matches on its first compile. The pinned retail loader,
reference object generator and verifier report:

```text
OK _ZN7Widgets4Shop5ResetEv: 32 bytes at 0x35e14d (compiled and linked)
```

Objdiff CLI 3.8.1 reports fuzzy_match_percent 100.0 and matched_code 32.
Raw local evidence is retained in build/widget-shop-reset-mcp-context.json,
widget-shop-reset-mcp-related.json, widget-shop-reset-mcp-base.json,
widget-shop-reset-verify.log and widget-shop-reset-objdiff.json.
Coordinator reproduction is required before granting game-progress credit.

## Coordinator reproduction

The coordinator independently rebuilt all configured units against the pinned
retail library. All 55 game functions retained exact object and linked bytes,
including the nine pre-existing HUD flag functions under XScale tuning.
Objdiff 3.8.1 reports 100 percent for every configured function. Confirmed
observations were synchronized through Ghidra MCP, with the uncertainties
above retained. Game coverage is 444 bytes; data and full-unit credit remain zero.
