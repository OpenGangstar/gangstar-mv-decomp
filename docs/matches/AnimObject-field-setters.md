# AnimObject field setters

Reference source is gangstar-wch-decomp revision
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/AnimObject.cpp and AnimObject.h. The reference
catalogue labels all three functions matched. Cross-game scanning pairs
each with a unique exact-byte and normalized-symbol counterpart.
License is retained in src/game/rendering/WCH-LICENSE.txt.

| Method | WCH Thumb symbol | Miami Thumb symbol | Bytes |
| --- | --- | --- | ---: |
| Unload() | 0x349339 | 0x363011 | 6 |
| SetPosition(float, float, float) | 0x3493c1 | 0x3630d9 | 8 |
| ChangeAnim(int) | 0x3493c9 | 0x3630e1 | 4 |

Ghidra MCP on port 8084 retrieved exact boundaries, instructions, memory,
decompiler output, call graph, incoming references and outgoing references
at every instruction. Ghidra addresses add 0x10000 to repository instruction
addresses. The pinned image SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.

Unload writes zero to the word at offset 40. SetPosition stores r1/r2/r3
at offsets 4/8/12, and ChangeAnim stores r1 at offset 16. These are Thumb
bodies with no calls, stack accesses, literals, jump tables, globals or
string references. Object word alignment is four bytes; instructions
require two-byte alignment.

MCP reports three incoming calls to Unload from Load and two destructor
variants, four call sites to SetPosition from ScriptManager::setup,
GSFailure::ctor and MissionObjective::setMessage, and one incoming call
to ChangeAnim from SetAnim. Each result fits within the returned page.

MCP also inspected Reset at Ghidra 0x373020 and both constructors at
0x373040 and 0x37306c. Constructors initialize the sprite word at 40,
write a vtable pointer at 0, invoke Reset, and initialize offset 36 with
the floating-point 0.5 bit pattern. Reset initializes the three coordinate
words, animation at 16, frame at 20, frameLimit at 24, speed at 28 and
the byte at 32. MCP read the 12-byte AnimObject vtable at Ghidra 0x661198
and its incoming references.

The source models these observed fields with reference types. Member
meanings, full virtual slots and original return declarations remain
provisional. SetPosition's float parameters and ChangeAnim's int are
encoded by the original mangled symbols. Ghidra's float decompilation
shows undefined incoming general registers because its default floating
ABI interpretation is incomplete. The matching target compiler receives
the coordinates through r1/r2/r3 with the configured flags.

GCC 4.4.0 with the existing ARMv5TE Thumb flags produced:

```text
OK _ZN10AnimObject6UnloadEv: 6 bytes at 0x363011 (compiled and linked)
OK _ZN10AnimObject11SetPositionEfff: 8 bytes at 0x3630d9 (compiled and linked)
OK _ZN10AnimObject10ChangeAnimEi: 4 bytes at 0x3630e1 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for each. This group adds eighteen
verified body bytes without data or complete-unit credit. The worker
performed no Ghidra database writes. The coordinator should annotate
confirmed field offsets and retain unresolved source-type declarations.
