# HudElement blink

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/hud/HudElement.cpp. Its matched 50-byte Thumb function is a
symbol-only counterpart to Miami's 46-byte function. The local cross-game
report preserves this distinction. License remains in
src/game/rendering/WCH-LICENSE.txt.

Miami symbol _ZN10HudElement5blinkEbb has Thumb value 0x2ba939 and a
46-byte body starting at 0x2ba938. Ghidra MCP addresses add 0x10000.
MCP retrieved its exact memory bytes, boundaries, disassembly, decompiler
guidance, calls, incoming references and outgoing references at every
instruction. Ghidra labels it a thiscall member with two bool parameters
and an undefined database return type.

The body calls primary vtable slot 5 (byte displacement 20 from the
primary vtable address point), passing this. It sets flags bit 4 when
visibility or force is true and enabled is true, otherwise clearing bit 4.
Other bits are preserved. The flags word is at offset 12. Enabled and
force are preserved across the dynamic call. There is a 16-byte register
save and restore, no local stack data, no global/string references,
jump tables or literal pools. Instruction alignment is two bytes, word
access alignment four bytes, and the register save preserves eight-byte
stack alignment.

MCP recovered 17 incoming call sites from CHudManager::blink and update,
and one computed indirect call in this body. Its unresolved callee in the
generic call graph is clarified by the vtable memory read at Ghidra
0x6534f8. The primary address point is eight bytes after that symbol;
its slot 5 contains the Thumb address of the verified isVisible method.
MCP separately inspected isVisible, the constructor at 0x2ca7f8 and the
draw2d body at 0x2cab68. The constructor establishes the primary vtable
pointer, flags location and broader storage. Miami draw2d invokes alpha
helpers rather than the reference inline timer-color branch.

The WCH blink resets unknown52 before testing visibility. Miami has no
timer/reset write in this body, so that reference statement is omitted.
The source keeps the dynamic visibility call through a typed view of the
observed primary vtable slot, because the existing class storage view
deliberately leaves the complete virtual hierarchy unresolved. Calling
the current nonvirtual partial isVisible declaration would bypass virtual
dispatch. No complete vtable or inheritance reconstruction is claimed.
The bool parameters follow mangling. The void return follows WCH and
remains a source declaration inference.

The final source uses a partial abstract virtual interface with the observed
prefix: two destructor entries, update, hide, show, then isVisible. An
interface view of this preserves normal C++ virtual dispatch through slot 5.
No interface objects are constructed. This view is solely a representation
of recovered dispatch metadata; it does not establish the complete original
hierarchy or authorize constructing objects from the partial declaration.

Six bounded source/settings candidates were checked. The first typed
function-pointer view and the partial virtual-interface form both produce
46 bytes with the same swapped prologue instructions under default tuning:
the slot load and enabled-argument save exchange offsets 6 and 8.
Disabling strict aliasing does not change that result. Disabling the second
scheduling pass produces additional prologue changes. XScale scheduling
matches all 46 bytes and preserves every previously verified HUD function.
ARM9TDMI tuning reproduces the default mismatch. XScale tuning is also
present in the WCH reference compiler settings.

The final HUD unit retains its prior flags and adds -mtune=xscale.
The linked retail check reports:

```text
OK _ZN10HudElement5blinkEbb: 46 bytes at 0x2ba939 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for all ten HUD functions, including
blink. The nine existing HUD bodies retain exact object and linked bytes.
The worker performed no Ghidra database writes. The coordinator should
annotate the confirmed slot/flags behavior and omitted WCH timer write,
while retaining uncertainty about the complete virtual layout.

## Coordinator reproduction

The coordinator independently rebuilt all configured units against the pinned
retail library. All 55 game functions retained exact object and linked bytes,
including the nine pre-existing HUD flag functions under XScale tuning.
Objdiff 3.8.1 reports 100 percent for every configured function. Confirmed
observations were synchronized through Ghidra MCP, with the uncertainties
above retained. Game coverage is 444 bytes; data and full-unit credit remain zero.
