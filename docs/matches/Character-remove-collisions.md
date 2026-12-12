# Character collision removal

The selected function is `Character::removeCollisions()` at Thumb address
`0x310b8d`. Its 72-byte extent contains 64 bytes of instructions and two
literal words. The preserved ordinary link places it in an independent
readable, executable 72-byte segment at `0x310b8c`. All 72 bytes agree with
the Miami Android retail file.

## Source and layout

The starting point was WCH commit
`69988911f45f44aa0abe5305ed57be7161e1d984`, file
`src/game/characters/Character.cpp` at lines 1130 and 1160. Its SHA-256 is
`c12a847835a5aa680f015caf2ecfc9e83cb31a9a1c9609899a9f56571ae8e95b`.
The [MIT notice](../../src/game/rendering/WCH-LICENSE.txt) applies to the
adapted source.

Live Ghidra MCP inspection of both games covered the full extents and each
direct caller and callee. WCH removal at `0x2f2b69` occupies 76 bytes. Miami
uses the same shape traversal with different member offsets. Eleven observed
Miami call sites and six WCH sites target removal. Both games use the body
pointer, the list head at body offset 100 and the next pointer at shape
offset 8. Miami loads the body at Character offset `0x550`. For a nonzero
mask, removal clears the halfwords at shape offsets 38, 34 and 36 in that
order. It then passes the world and shape to `b2World::Refilter`.
The C++ declarations describe partial layouts. Member names, signedness
and return types follow the WCH interpretation where the machine code
cannot settle them.

## Evidence boundaries

The first compiled input is preserved under its original basename,
`CharacterCollisions.cpp`, SHA-256
`8ec4169fb0a13fe58e7091370c92aaff8e1345bc12cdadc9ee7518e659f643c9`.
The context file pins the live Miami retail identity, both compiler sections,
all six REL roles, link inputs, ordered dynamic records, load fingerprints,
normalized map and selected extent. The removal section has 60 fixed bytes.
Its Thumb call at offset 52 reaches `0x56c9b5`. The words at 64 and 68
resolve the GOT origin `0x673b88` and slot `0x674e34`. A single relative
loader relocation connects that slot to the four-byte NOBITS pointer
`PhysicAttributes::s_world` at `0xaa19e0`. No dependency code or writable
game storage is selected.

The source also contains the unselected reset method to preserve the
measured compiler input. Reset compiled to 96 bytes against a 92-byte
retail extent. The linker discards its input section. The initial checker
stopped because it expected the symbol to disappear. Independent inspection
found a SysV-visible absolute entry at dynamic symbol index 815 with value
1 and size 96. The linker map reports a discarded size of zero. The verifier
requires that exact residual metadata, excludes referencing relocations and
rejects a loaded extent at zero or at the retail reset address. The reset
method, residual symbol, GOT, PLT, seeds and diagnostic views receive no
credit. Only removal appears in the unit's selected symbol list.

The preliminary linked CLI wrapper also stopped when the right section omitted
its aggregate `match_percent`. Independent review verified both actual function
scores at 100%, all 33 instruction/data rows and the complete 72-byte selection;
it inferred no missing aggregate and preserved the stopped receipt. Fresh
production compilation, recording, rebuild and retail-free replay reproduced
the same whole products and selected bytes. See
[cohort 191 validation](../MATCHES.md#cohort-191-local-record-and-focused-comparison).
