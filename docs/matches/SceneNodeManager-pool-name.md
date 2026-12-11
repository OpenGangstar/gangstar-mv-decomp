# SceneNodeManager::getPoolID(char const*) const

Miami stores the symbol at Thumb `0x2b3df5`. Its 196-byte extent starts
at `0x2b3df4` and hashes to
`337106993b0494ebb657e2915fa7ceb3ad9f4cbc2589cb6290852385d1c5f0fb`.
The pinned retail ELF hashes to
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The rebased Ghidra MCP selection ended its instruction body at
`0x2c3eab`. Its complete memory read covered the 184 instruction bytes
and all 12 literal bytes and agreed with the file-backed ELF extent.

The WCH source at commit `69988911f45f44aa0abe5305ed57be7161e1d984`
keeps the same sequence of obtaining a filesystem, producing an
absolute path, hashing it and looking up the integer key. Its 188-byte
linked selection independently agreed with its retail ELF. Miami uses
a retained Glitch filesystem pointer, dispatches the absolute-path
method at primary vptr +0x34 and uses a 24-byte small-buffer STLport path
object. The input and returned string lifetimes end before the integer
lookup. The filesystem reference stays live through the lookup and is
released afterward. The private candidate's one CRLF was normalized
to LF for the repository source. It keeps the same text, basename and
GCC settings.

The local declarations describe the used mounting, path and refcount
behavior. The exact device member and reference-wrapper spellings,
complete engine hierarchy and unused virtual signatures remain
inferred. The integer overload and all runtime and engine dependencies
are context for this selection.

## Compiler and normal link

GCC 4.4.0 with the pinned ARMv5TE Thumb PIC and stack-protector flags
emits one executable section with a Thumb marker at +0 and a data
marker at +184. The private untouched original object hashes to
`bf9096397bc1fa930e53bf62ca060b26cb54964c6d8367535fb228d896c8f3aa`.
Its selected body hashes to
`ee3ea7479e86c8fa1798976d0457d99fa7188aef36b20ddd987ce35d017b5d87`.
All 156 nonrelocated bytes agree with retail. Eight canonical Thumb
call relocations and the GOTPC and GOT_BREL words cover the other
40 bytes. The object has no separate string or data allocation.

The verification profile compiles its existing GOT seed sources and
assembles typed metadata with the pinned LoadSpawnPoints-style loader
context. It uses a byte-identical copy of the compiler object under
the canonical map owner `original.o`. The normal shared-object link
matches the entire selection and preserves the full loader tables and
five complete file-backed LOAD fingerprints. The six native Thumb
helpers keep their original addresses, sizes and binding, including
weak `0x22` metadata for the Glitch-allocated STLport string constructor
and `glitch::IReferenceCounted::drop() const`. The runtime-owned stack
guard has its original undefined GLOB_DAT at `0x676a50`, and the
failure call interworks to the original ARM PLT at `0x27e850` and
JUMP_SLOT at `0x673d10`. The original-address private ELF hashes to
`7411b2b8f92400c6b8c4f2d43809409ef19387d263ff50c7dfed05bd629bf8a6`.

## Objdiff evidence

The first private diagnostic completed the stock reference assembly
and its two mapping-only objcopies. The pure check stopped because it
required EABI5 for the stock EABI4 reference. The three retained
reference objects each preserved all 196 retail bytes. The final
reference hashes to
`49e2e9a727ba4e0dc38f29f223747587431b6a2dec0ffe16c014f20b2535f2a5`.

The next attempt ran the raw comparison once. Objdiff refused the
original object's ARM implicit relocation 25, yielding no report
and null scores on both sides. The one stock selected-view objcopy
then succeeded. Its four BFD empty-loadable-segment warnings caused
the wrapper to stop before the linked comparison. The retained ET_DYN
view keeps EABI5, canonical +0 and +184 mappings, and all 196 bytes.
Its nonempty allocated payload is the selected section and it has no
relocation tables. The view hashes to
`445ce079084315fce1ad55e331a54d129feccedd6df8d75603cd04200864a66a`.

The last private invocation reused those two retained comparison files
and reported 100% on both sides. The 87 rows per side cover all 196
bytes, with three literal values `0x003bfd7e`, `0x00002ec8`, and
`0x000179bc`. The actual Objdiff 3.8.1 report hashes to
`5096ddfe61fe43a6975b38181303fc521909faf913f8b1c1fd2f0805157e83a3`.
Each normal or diagnostic operation reached a signalled driver and a
quiescent Job. The prior stops, raw streams, invocation receipts and
unchanged artifacts remain in the local research record. The
zero-based view is an Objdiff diagnostic, while the original-address
ELF and retail selection supply the match evidence.

The context, helpers, diagnostics and runtime support contribute zero
game data, dependency or complete-unit credit.

## Local production verification

The 161-unit retail record and rebuild both passed. The record verified the selected 196-byte string overload. The integer overload, weak helpers and loader context earn no additional credit.
The complete 1,736-byte compiler object and 4,419,540-byte normal ELF equal their independently verified private counterparts. Their SHA-256 values are `bf9096397bc1fa930e53bf62ca060b26cb54964c6d8367535fb228d896c8f3aa` and `7411b2b8f92400c6b8c4f2d43809409ef19387d263ff50c7dfed05bd629bf8a6`, respectively.

The record and rebuild produced the same report, SHA-256 `bec06e5a11eb96ffce02f8f32708fe727bb2fe9a043d6589d9711235a748173c`. Retail-free replay forbade retail-file access, verified all four functions in 31 successful calls, and reproduced this unit's complete compiler object and normal ELF. The full suite passed 698 tests. Clean-clone verification and exact-commit CI remain pending. See the [world reuse checkpoint](../MATCHES.md#world-reuse-production-checkpoint) for the receipts.
