# CustomSkyBoxSceneNode::getType() const

Reference implementation comes from gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/rendering/CustomSkyBoxSceneNode.cpp. The header declares a virtual
int return. The reference catalogue labels the eight-byte Thumb symbol
at 0x2f8479 matched. The cross-game report classifies this pair as exact
with bytes_and_symbol evidence. The reference license is retained in
src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP on port 8084 confirmed the pinned Miami SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Its image base is 0x10000, added to repository even instruction addresses.
The retail Thumb symbol is 0x2dcf05. Ghidra's function body runs from
0x2ecf04 through 0x2ecf07, comprising a literal load and return.
The retail sized extent additionally includes the four-byte literal at
0x2dcf08. Retail ARM mapping symbols are $t at 0x2dcf04 and $d at
0x2dcf08. Both the instructions and literal are included in verification.

MCP memory reads identify the literal as 0x5f796b73, the reference's
packed sky_ identifier. The literal is four-byte aligned and the Thumb
instructions require two-byte alignment. The body's only outgoing
reference is a read of that local literal. There are no direct callers or
callees, global loads, string references, jump tables, stack accesses or
object-field accesses in this body. An external entry-point reference is
the sole function-entry xref returned by Ghidra; that does not rule out
indirect dispatch.

Related methods and the constructor at Ghidra 0x2eec0c were inspected.
MCP read the 308-byte vtable at Ghidra 0x657038 (retail 0x647038), including
the pointer to this Thumb function, and its incoming references.
The isolated class declaration deliberately leaves the full inheritance,
virtual slots and object layout unmodeled. The int return follows the
reference provisionally; the original enum identity remains unknown.
Ghidra's current undefined return and __stdcall label are analysis
defaults and are not accepted as recovered source declarations.

GCC 4.4.0 compiles the reference's character-shift expression using the
existing ARMv5TE Thumb flags in the isolated custom-skybox-type unit.
The verifier compares both object and linked bytes against the pinned
retail extent, including the literal pool:

```text
OK _ZNK21CustomSkyBoxSceneNode7getTypeEv: 8 bytes at 0x2dcf05 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent and eight matched code bytes.
Original assembly remains tracked. This isolated body match grants no
data, full-unit, vtable, inheritance or unwind-metadata completion credit.

Suggested coordinator MCP comment at 0x2ecf04:

> Retail symbol 0x2dcf05 has an eight-byte Thumb extent: four instruction
> bytes and a four-byte local literal at retail 0x2dcf08, value 0x5f796b73.
> GCC4.4.0 object and linked bytes verified. Full layout and original enum
> remain unresolved; int return follows the WCH reference provisionally.

Raw local evidence is in build/skybox-mcp-context.json,
build/skybox-mcp-related.json and build/skybox-objdiff.json.
