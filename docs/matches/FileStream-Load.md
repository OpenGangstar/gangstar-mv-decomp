# FileStream::Load(char const*, int*)

The private ordinary link verifies the complete 148-byte Miami Thumb selection
at 0x369cd1. The file-backed extent is [0x369cd0, 0x369d64), SHA-256
3d12b09a8ce1557ba4885b0d36e90635abda10bb8d57803092df2de4b4bb75ec.
The fresh Miami memory capture covers the complete extent, with 128 code
bytes and a 20-byte literal pool. Its five direct callers comprise
FileManager::_Load, both FileManager constructors and both ResStream
constructors. The allocation pointer returns in r0, with the optional size
written through r1 before the local file is destroyed.

## Source and ABI

The source adapts FileStream.cpp lines 130Ã¢â‚¬â€œ139 at WCH commit
69988911f45f44aa0abe5305ed57be7161e1d984. Its source SHA-256 is
9d9970d18186caa5b589407da426450887abadf01758920d82937d19a4523612.
One original WCH map contribution owns the 68-byte linked selection at
Thumb 0x34ee55, which equals the complete WCH retail selection. The WCH
MIT notice is retained with the source. [WCH license](../../src/game/rendering/WCH-LICENSE.txt)

Both versions construct a file with flag 1, read its length, allocate and
read memory, close the file, conditionally write its length and destroy the
file. Miami uses CustomAlloc with the requested filename and two zero
arguments. The Read count and optional size remain signed ints and the
allocation count uses the corresponding unsigned conversion.

The Miami FileStream object is 0x574 bytes. Its known isOpen flag is at +4,
its embedded glf::FileStream starts at +8, and its alternate file pointer is
at +0x570. The native CopyPath routine proves the embedded 0x400-byte path
at glf member +0x20. That real nested array supplies the stack-protector
trigger for GCC 4.4.0. The observed frame is 0x57c bytes with its guard
at stack offset +0x574. Unknown member state and unused virtual slots
remain partial. The .sav and .preferences selectors and allocation tag
belong to the native Open dependency. The selected source has no local string.

The original private source SHA-256 is
a1388a81e3ddfb446eb161d68b3576140317d4a5379469438104c3b252176d7d.
The repository retains the exact basename and all source text through the
closing brace and its LF. It removes only the writer-added final empty line,
which ended with CRLF. Its canonical source SHA-256 is
09111e94599ff96ed644a594dd563e404ebbf8c45954dd2a40e58680f52da71d.
The production gate requires the complete original compiler object to
reproduce after that normalization.

## Compiler object and normal link

The private GCC 4.4.0 EABI5 compiler invocation exited zero with empty
stdout and stderr and a quiescent Job. The untouched 1,536-byte object
SHA-256 is dde4725ba906b2736a20615d1cf730de8f2d85a55838104f75f1d183fa23a9ed.
It contributes a single 148-byte allocated function section. The Thumb
marker is at +0 and the data marker is at +128. All 112 non-relocated bytes
agree with retail. Seven Thumb REL call slots and the guard and GOT-base
REL words account for the remaining 36 bytes.

| Offset | Linked destination or role |
| --- | --- |
| +40 | FileStream constructor C1 at Thumb 0x369c99 |
| +46 | FileStream::Size at Thumb 0x3699fd |
| +58 | CustomAlloc at Thumb 0x281521 |
| +70 | FileStream::Read at Thumb 0x369af1 |
| +78 | FileStream::Close at Thumb 0x369b11 |
| +90 | FileStream destructor D1 at Thumb 0x369c1d |
| +124 | __stack_chk_fail through ARM PLT 0x27e850 and JUMP_SLOT 0x673d10 |
| +132 | Guard GOT displacement to undefined GLOB_DAT at 0x676a50 |
| +136 | GOT-base displacement to 0x673b88 |

The real guard starts as a zero file word and is supplied by the loader.
The original-address GNU shared link retains the verified GOT, PLT and
Android-8 dependency order, plus the same GOT and PLT seed context. It
allocates no additional selected data or metadata storage. Its complete
SHA-256 is 5f85c287f435eec378c0d69da3492c75984698a3530c9beab97533d5259f0c40.
The private V2 gate verifies exact section headers, disjoint file extents,
all five file-backed LOADs and their padding, every dynamic role, the
original object contribution and the unchanged seed bytes. The production
profile regenerates the context and checks the complete canonical ELF.
The private map uses a relative original-object path. Production requires
the same original bytes under its staged original.o map owner.

## Objdiff evidence

Objdiff returned status 1 on the untouched original GCC object. It reported
`Unsupported ARM implicit relocation 26` for the selected body's
`R_ARM_GOT_BREL` relocation at +132 against `__stack_chk_guard`. The run
produced no JSON report and both raw scores are null.

The full ordinary linked ELF remains the artifact used to prove the original
addresses and loader metadata. This run left the full image out of Objdiff and
used the repository's `tools.objdiff_view.linked_symbol_view` pipeline to
prepare a separate byte-preserving view. The view retained all 148 selected
bytes with zero-based $t and $d mappings at +0 and +128. Stock objcopy emitted
four empty-loadable-segment warnings on the canonical linked input while
preparing that view. The retained view has SHA-256
`5dde2fcdfa459f68299ea3e7d26d763a8d19eb92763c7baca0d818263beb43a6`.

The actual Objdiff report shows 100% on each side against the stock-assembled
retail reference, with reciprocal symbol identities and all 62 rows covered
across 57 Thumb instructions and five literal words. The 28,485-byte report
has SHA-256
`20f462a06762ba75385bea1cbd7056e8e511fbd767d35cd449c939854c50f894`.
The sealed run used one assembler call, three objcopy calls and two Objdiff
calls. All six process Jobs reached zero active processes without retries.

This diagnostic contributes zero separate credit for the view or for helper,
import, metadata and data bytes outside the selected function. Production
record, rebuild and retail-denied replay passed. The shared
[cohort validation](../MATCHES.md#stream-and-interface-reuse-families) documents
the local verification and publication gates.
