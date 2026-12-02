# Stream and DataStream ABI reconciliation

This is read-only ABI research, not a reconstructed header or additional
matching credit. No shared source, type database, compiler settings or
verification configuration was changed.

The pinned Miami library SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
The reference is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/Stream.h, Stream.cpp, DataStream.h and DataStream.cpp.
Its license is retained in src/game/rendering/WCH-LICENSE.txt.

## Evidence collected

Fresh actual Ghidra MCP supplied program identity, function signatures,
complete instruction listings, full ELF-sized memory spans, decompilation,
incoming/call references and outgoing references for every instruction of
the eight constructor/destructor bodies and seven virtual implementations.
All fifteen complete function memory reads equal the independently read
pinned ELF spans. Both 44-byte vtables were read in full. Related complete
FileManager and GameObjectManager caller bodies, BufferStream's constructor
and BufferStream::Open were also retrieved and their full byte spans checked.

Local raw evidence is build/stream-datastream-abi-mcp.json,
build/stream-datastream-allocation-mcp.json and
build/stream-buffer-tail-mcp.json. These are ignored research captures.
Ghidra adds 0x10000 to retail instruction/data addresses. Its loader also
rebases vtable pointers and supplies synthetic addresses for imports;
those memory bytes must not be mistaken for raw ELF file bytes.

## Complete virtual tables

_ZTV10DataStream is a strong STT_OBJECT at retail 0x651580, size 44.
Its raw SHA-256 is
a5aa5b6e4f069f0d3c68bb15d67b47cc32add805642373e1f1ee7a9bf12a8e35.
Its first two words are zero: offset-to-top and the RTTI-pointer position.
The constructor installs the address point 0x651588, eight bytes after
the object symbol. Nine four-byte function entries follow. Every entry
has a REL R_ARM_RELATIVE23 relocation against dynamic symbol zero.
All nine resolved file-backed targets are Thumb functions, with no
this-adjusting thunk or secondary table in this declared 44-byte object.

| Offset from address point | Exact mangled symbol | Thumb symbol address | Size |
| ---: | --- | --- | ---: |
| 0 | _ZN10DataStreamD1Ev | 0x3695d1 | 24 |
| 4 | _ZN10DataStreamD0Ev | 0x369871 | 32 |
| 8 | _ZN6Stream5CloseEv | 0x36a061 | 6 |
| 12 | _ZN10DataStream4ReadEPvi | 0x3695e9 | 12 |
| 16 | _ZN10DataStream5WriteEPKvi | 0x3695f5 | 12 |
| 20 | _ZN10DataStream4SeekEii | 0x369601 | 12 |
| 24 | _ZNK10DataStream4TellEv | 0x36960d | 12 |
| 28 | _ZN6Stream5WriteERS_i | 0x36a09d | 160 |
| 32 | _ZN6Stream4PeekEPvi | 0x36a13d | 46 |

Thus typed ReadInt/ReadFloat/ReadByte and other typed operations are not
additional virtual entries. The inherited Close does not forward to the
wrapped stream: it only clears the wrapper's open flag. Write(Stream&,int)
and Peek(void*,int) remain inherited Stream implementations.

_ZTV6Stream is a strong STT_OBJECT at retail 0x651610, size 44, address
point 0x651618. Its raw SHA-256 is
2024aa398ee07d9b7aab567f67e51b72fd519b266f2d29fe6eb89dca3aaa8b0e.
Its two prefix words are also zero. Its entries are:

| Address-point offset | Target | Mode / relocation evidence |
| ---: | --- | --- |
| 0 | Stream D1, 0x36a011, 24 bytes | Thumb, RELATIVE23 |
| 4 | Stream D0, 0x36a189, 32 bytes | Thumb, RELATIVE23 |
| 8 | Stream::Close, 0x36a061, 6 bytes | Thumb, RELATIVE23 |
| 12 | __cxa_pure_virtual | Undefined function import, ABS32 type2 |
| 16 | __cxa_pure_virtual | Undefined function import, ABS32 type2 |
| 20 | __cxa_pure_virtual | Undefined function import, ABS32 type2 |
| 24 | __cxa_pure_virtual | Undefined function import, ABS32 type2 |
| 28 | Stream::Write(Stream&,int), 0x36a09d, 160 bytes | Thumb, RELATIVE23 |
| 32 | Stream::Peek(void*,int), 0x36a13d, 46 bytes | Thumb, RELATIVE23 |

The four raw import words are zero; their loader relocations establish
__cxa_pure_virtual identity. Ghidra displays synthetic 0xaf3058 pointers
at those slots. These are not retail code addresses. The external runtime
implementation's ARM/Thumb mode cannot be recovered from this undefined
symbol and is not assigned a fabricated mode. The four pure slots agree
with WCH Read, Write, Seek and Tell. The two real destructor entries agree
with an ordinary virtual destructor, not the pure-destructor placeholder
used by some existing isolated dispatch views. Zero RTTI-pointer positions
do not independently prove every original compiler option.

## Storage, construction and destruction

| Observed storage | Evidence | Interpretation / limit |
| --- | --- | --- |
| Stream +0, word | Both Stream constructors install _ZTV6Stream+8 | Primary virtual-table pointer |
| Stream +4, byte | Constructors zero it; Close zeroes it; DataStream constructor copies source+4 | Open flag, bool spelling follows WCH |
| DataStream +8, word | Both DataStream constructors store their Stream& argument; forwarding methods load it | Wrapped Stream pointer |
| DataStream +12, byte | Constructor endian calculation and typed readers/writers | Byte-swap flag |

The endian enum's BigEndian value is 1 in the reference and constructor
comparison. The constructor forms a local integer 1 and examines its first
byte, implementing the reference IsBigEndian probe; it XORs native byte
order with the requested big-endian state. On this pinned little-endian
target the swap flag is true for order 1. The probe is retained evidence;
it should not be silently replaced while matching this constructor.

Lifecycle extents below are full ELF symbol sizes, including literal words:

| Exact symbol | Thumb address | Size | Observed body |
| --- | --- | ---: | --- |
| _ZN6StreamC2Ev | 0x36a029 | 28 | Install Stream address point; open=false |
| _ZN6StreamC1Ev | 0x36a045 | 28 | Same operation at a distinct address |
| _ZN6StreamD1Ev | 0x36a011 | 24 | Restore Stream address point |
| _ZN6StreamD0Ev | 0x36a189 | 32 | Restore Stream address point; operator delete(this) |
| _ZN10DataStreamC1ER6StreamNS_6endianE | 0x36994d | 68 | Stream C2; install DataStream vptr; pointer/open/endian fields |
| _ZN10DataStreamC2ER6StreamNS_6endianE | 0x369991 | 68 | Same operation at a distinct address |
| _ZN10DataStreamD1Ev | 0x3695d1 | 24 | Restore Stream address point |
| _ZN10DataStreamD0Ev | 0x369871 | 32 | Restore Stream address point; operator delete(this) |

All D0/D1 definitions are weak; all listed C1/C2 definitions are strong.
The destructor's GOT index 0x2348 selects the Stream vtable through slot
0x675ed0, whose raw value is 0x651610. DataStream construction uses index
0x1e18, slot 0x6759a0, raw value 0x651580. Both add 8 for the address point.
No selected destructor calls Close, destroys the wrapped Stream, deletes
that pointer or clears the open/byte-swap fields. D0 deletes wrapper
storage, not the wrapped stream. This supports a nonowning wrapper
interpretation, while ownership policies of every possible caller remain
outside this body-level evidence. Ghidra's apparent destructor/constructor
pointer return is an ABI register observation, not a C++ return declaration.

Neither _ZN6StreamD2Ev nor _ZN10DataStreamD2Ev exists in either .symtab
or .dynsym. The D1 addresses have no differently named D2 alias; their
duplicate symbol-table entries retain the same D1 names. Do not create an
absolute D2 alias or invent a missing function body. WCH's inline empty
destructors provide a plausible source explanation for inlining base
destruction, but original compiler suppression, inlining and linker GC
cannot be distinguished without original build inputs. The production
verifier's own GC policy is not evidence of the original linker policy.

## Caller storage and base tail padding

FileManager::FileManager(bool), full body at retail 0x281cbc (328 bytes),
constructs DataStream at final sp+8 and BufferStream at sp+28; a size local
is at sp+24. DataStream and the wrapped BufferStream are separately used
and explicitly closed. GameObjectManager::LoadSpawnPoints, at 0x29f028
(224 bytes), constructs ResStream at sp+20 and DataStream at sp+4, then
uses the wrapper while the referenced stream remains live. The latter
supports a 16-byte DataStream object under the ordinary C++ layout of
the pinned reference. No direct heap-allocation size for DataStream was
established by this research; stack packing must not be described as a
measured operator-new(16) call.

The reference declarations with a four-byte vptr, open bool, aligned
pointer and swap bool naturally produce proposed sizeof(Stream)=8 and
sizeof(DataStream)=16 with four-byte alignment. Field offsets and the
caller observations are evidence; these sizes have not been independently
compiler-asserted by this read-only task, and are not a recovered complete
debug type.

BufferStream::Open at 0x369324 (104 bytes) is a critical additional check:
the instruction at 0x369368 forms this+5 for the inline buffer. Its
constructor at 0x3693b8 (88 bytes) and the existing Tell evidence corroborate
the trailing position at +0x418. The base's layout data ends after the
open byte, so derived storage can reuse base tail padding even when its
complete-object size rounds to 8. Do not add explicit bytes[3] padding
after Stream::isOpen merely to make a diagram reach offset 8. That can
move BufferStream's actual local buffer from +5 to +8 while leaving some
later aligned integer offsets unchanged. A Tell-only match would not
detect this layout regression.

## Common-header strategy, proposed only

Current verified units intentionally use different views: an explicit
vptr/open storage class, partial virtual interfaces with a pure destructor,
and minimal nonvirtual byte-reader interfaces. Their isolated body matches
remain valid, but those differing class definitions do not establish a
single combined C++ program or ODR compliance.

A reviewed common declaration should follow the complete observed slot
order above: an ordinary virtual destructor, Close, four pure virtual
read/write/seek/tell methods, then virtual stream-copy Write and Peek.
Use a real bool isOpen with no explicit padding; DataStream derives from
Stream and adds only the observed wrapped pointer and swap flag. Override
the four forwarding methods in the observed order. Preserve Tell const,
void*/const void* parameters, int sizes/offsets and Write(Stream&,int).
The latter argument qualifiers and overloads are supported by mangling;
return int versus void for several slots follows WCH and observed uses,
not vtable words alone. Tell's returned word is consumed by callers, and
Peek saves and returns the delegated Read result. Seek/Close/stream-copy
Write retain the reference void declarations without claiming that an
unused residual r0 independently proves void.

For isolated compilation, declare destructors out of line without defining
them in the common header. Do not use an invented pure destructor to
reserve slots, and do not add inline destructor bodies that unexpectedly
make an existing unit emit vtables/destructor helpers. This is a strategy
for consistent reconstruction declarations, not proof that original
destructors were out of line. Vtable/data reconstruction needs a separately
selected and verified unit; no vtable body is proposed here.

Typed methods are nonvirtual. Keep only reviewed declarations needed by
active source units, plus the WCH overload visibility using declarations.
The byte-reader instructions prove signed return normalization, so an
explicit signed-char return interface is a viable consistent research
declaration. Stream::Write(char) must retain the plain-char parameter:
its mangled name ends Ec, and changing that parameter to signed char
would create a different symbol. The byte-writer unit already records
-fsigned-char to reproduce argument normalization; do not silently change
all other units' char policy. Original char spelling and original global
compiler flags are not completely recovered.

Implementation should occur only as an explicitly scoped follow-up:
establish one candidate header, migrate one existing unit at a time, retain
its recorded flags, and compare complete object/linked symbols plus any
newly emitted metadata. Require unchanged bytes for every previously
matched function and inspect BufferStream +5 storage independently.
Retire each duplicate class definition only after that proof. Update
source hashes and recorded provenance, then run the full retail build
and required repository gates. Do not hide new vtable dependencies with
GC or dummy definitions, and do not credit unverified data or inferred
types. Until that follow-up is authorized, retain the present isolated
sources and their documented limitations.
