# TouchScreenBase clearing operations

Status: both functions independently verified with exact complete object and
linked retail bytes; coordinator integration/review pending. The selected
extents total 40 bytes. No padding or unrelated class bytes are counted.

## Reference and scope

src/game/input/TouchScreenClear.cpp adapts the clear and clearTouchPoint bodies
from WCH 69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/input/TouchScreenBase.cpp and TouchScreenBase.h. The MIT notice remains
in src/game/rendering/WCH-LICENSE.txt. The same-symbol WCH functions are marked
matched game code in main build/cross-game/wch-to-mv-status.json. The reference
clear is 32 bytes and clearTouchPoint is 16 bytes; Miami sizes are independently
established as 24 and 16 bytes. The byte and symbol comparisons provide a lead,
while actual Miami instructions establish the selected behavior and layout.

The isolated source contains only these operations. Its unit proposal is
build/touch-clear-unit.json and its ignored scoped verification harness is
build/touch-clear-verify.py. Shared configuration, headers, tools and registry
are not modified. AnalogStick and other prior submissions remain intact.

## Actual Miami evidence before reconstruction

Actual Ghidra MCP at 127.0.0.1:8084 retrieved function metadata, all instructions,
complete memory extents, incoming references, callers/callees and outgoing
references from every instruction. build/touch-clear-mcp.json retains those
results and related constructor, touchCancelled and getTouchPoint contexts.
Ghidra addresses add 0x10000 to retail addresses. ELF symbol extents and hashes
are independently recorded in build/touch-clear-elf.json. All access is read-only.

_ZN15TouchScreenBase5clearEv is Thumb 0x36723d, spanning 24 bytes from 0x36723c
through 0x367253. It saves r4/lr, initializes an offset to zero and limit to 448,
then loops eight times, storing one zero byte at this+52+offset and incrementing
the offset by 56. Its loop ends at offset 448 before returning through pop PC.
MCP reports 34 direct callers, including application resume, game states,
MenuManager, ScriptManager and both base destructors. It calls no functions.

_ZN15TouchScreenBase15clearTouchPointEl is Thumb 0x3672ed, spanning 16 bytes from
0x3672ec through 0x3672fb. It computes id*56 as (id*8-id)*8, adds this and 48,
stores zero at the resulting address plus 4, then returns through BX LR.
Its only identified direct caller is SwipeButton::processTouch. The long id
parameter is used as a slot index; the body performs no bounds or ID lookup.

Neither selected function has literals, strings, globals, GOT reads, external
calls, indirect calls or jump tables. The only branch in clear is its local
loop. Every selected byte, including each final return instruction, is covered.

## Partial storage and ABI limits

The constructor places the first slot at this+8, advances by 56 bytes through
eight records, and clears each active byte at slot+44. It separately initializes
slot+32, three embedded point objects and trailing state. touchCancelled clears
this+52+id*56 and sets an external-ID word elsewhere; getTouchPoint tests that
same active byte and a separate hasPoints byte at this+40+id*56. These independent
accesses support the active member's offset and the record stride.

The candidate represents each slot with 44 opaque bytes, a bool active member
and 11 trailing opaque bytes, aligned to 8 bytes. The alignment follows WCH's
double-containing slot under the configured ARM EABI; the selected functions
only require the established byte offsets and stride, so they do not themselves
prove the original slot alignment or all original members. The parent view
reserves eight leading opaque bytes and eight slots. Those spans are evidence
of offsets, not a complete class, inheritance hierarchy or allocation extent.

No constructors, virtual tables or inherited APIs are emitted. Original bool
declarations are inferred from WCH and the observed byte accesses; only storing
zero is required by the selected retail code. The source leaves every other
byte unchanged and adds no validation. Valid slot indices are assumed as in
the reference; behavior for out-of-range indices is not independently proved.
Combining this isolated view into a runnable program requires a reviewed common
class header and ODR reconciliation with other views.

## Completed verification

The first candidate passed current main tools through PYTHONPATH, with the
isolated worktree as ROOT and only the pair in in-process CONFIG. GCC 4.4.0 used:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

The harness called retail_records, verify(retail=elf) and prepare_targets.
The complete object has no relocations. Both selected sizes, modes, complete
object bytes and complete linked bytes at their pinned addresses passed.
No external bindings, helper bodies, assembly replacements or output patches
were used. A Cygwin fork warning recovered automatically; the run exited 0.

```
OK _ZN15TouchScreenBase5clearEv: 24 bytes at 0x36723d (compiled and linked)
OK _ZN15TouchScreenBase15clearTouchPointEl: 16 bytes at 0x3672ed (compiled and linked)
```

The object AND linked clear bytes are:

```
10b5e021002300244900c2183432383314708b42f9d110bd
```

Their complete SHA-256 is
0b61f82e8ee2b51f00f496ced7582aa553868c2340a776f6e215a4af10be3820.

The object AND linked clearTouchPoint bytes are:

```
cb00591ac90040183030002303717047
```

Their complete SHA-256 is
8b5c163481ec6b7c06d2c90f89d36d9fa6a71bb63208d01c4af67cf76679bfcf.

The scoped configuration and retail evidence are saved in
build/touch-clear/config.json and evidence.json. Objdiff-cli 3.8.1 compares
the independently generated target/touchscreen-clear.o against both
base/touchscreen-clear.o and base/touchscreen-clear.elf. Each function reports
100.0% in both comparisons; reports are build/touch-clear/objdiff-object.json
and objdiff-linked.json. All compiler, assembler and linker processes reached
terminal success and the compiler gate was released to worker3 immediately.
No shared repository files, registry, commits or pushes were changed.

The coordinator subsequently integrated the reviewed source and unit,
independently verified the complete configured set against pinned retail,
and synchronized the confirmed slot-offset observations as Ghidra entry
comments through MCP. Both comments were read back successfully. Existing
comments were preserved; no complete class or original alignment declaration
was installed as a recovered type.
