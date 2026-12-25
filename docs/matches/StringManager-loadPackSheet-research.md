# StringManager loadPackSheet context assessment

## Update 2026-12-25: matched

Exact in `tu-string-manager`; see `StringManager-formatAmount-research.md`. The assessment below is older.

The selected target _ZN13StringManager13loadPackSheetEjj is GLOBAL/default
Thumb0x366595,986 bytes, complete SHA-256
c0437eac636626d336d3b40c28d9100aff8310147f0c758e6a10994da6abf396.
It remains unsupported by the current closed verification profiles. No source
candidate, compiler probe, linked match or game/data/unit credit is claimed.
No Ghidra writes, shared-tool changes or verifier relaxation occurred.

The actual Miami catalogue classifies the target persistence/game/pending.
Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 has one same-symbol lead,
976 bytes at Thumb0x34b78d, marked matched game in StringManager.cpp, SHA-256
b5343c5df10bbb55d6bb6ca5b3cf794272e14601d657ab22fe377289bd67d004.
The reference is persistence/StringManager.cpp and StringManager.h, under the
retained WCH MIT notice. sdk-startup-stringmanager.json uses GCC4.2.1 with
O2/PIC/Thumb/ARMv5TE/xscale, no strict aliasing, no top-level reorder,
inline-limit80, stack protector and other recorded flags. These are reference
compiler hypotheses, not proof of Miami's compiler settings or exact layouts.

Fresh actual Ghidra MCP at127.0.0.1:8084 supplied the complete986-byte memory,
all447 instructions with outgoing references, calls/xrefs/decompilation and
metadata. Its body count946 excludes the40-byte internal data pool at retail
0x366888..0x3668af. The full986-byte ELF symbol extent governs comparison;
the final stack-check call is included. Ghidra instruction addresses add0x10000.
Memory, instruction coverage and independent ELF bytes are preserved in
build/stringmanager-loadpack/fresh-mcp.json and elf-context.json. No literal
word is treated as an instruction or silently excluded from the target.

There are30 call sites:26 direct calls and four virtual calls. The direct
sites resolve to five Thumb identities and nine ARM PLT imports. Actual full
ELF extents/hashes for Application::GetInstance, CustomAlloc, strchrs,
MenuManager::getCharAutoLineFeed and glitch::IReferenceCounted::drop are pinned
in elf-context.json. Each ARM import has its complete12-byte stub hash, decoded
GOT slot and unique actual REL JUMP_SLOT/dynsym identity independently checked
with the current strict PLT validator. Those imports are sprintf, memset,
memcpy, strcat, strlen, strcpy, __cxa_guard_acquire, __cxa_guard_release and
__stack_chk_fail. Ghidra external placeholders are not runtime addresses.

Fresh related-mcp.json contains full getString/loadPack callers, both
constructors, load-status accessors and all five direct Thumb helpers.
data-import-mcp.json holds39 data/reference spans and all nine ARM stub
contexts, including each stub instruction's refs. Raw relocated pointer words
in Ghidra may be rebased; the separately parsed ELF/relocation identities are
authoritative. NOBITS buffers have section/symbol extents, rather than invented
file-backed payload hashes.

The ten-word pool contains distinct roles. Word0 is GOTPC: raw0x30d5de plus
the architectural ADD-PC anchor0x3665aa yields GOT0x673b88. Word1 addresses
GOT0x676a50, with GLOB_DAT for undefined __stack_chk_guard. Words2/4 address
GOT0x675068/0x674930, each RELATIVE and initially pointing at the actual
SHEETS0x678318/LANGUAGES0x6782f4 objects. Word3 is a local format GOTOFF
to0x5c4d34, eight bytes containing ./%s.%s and its terminator. Word5 is the
observed Application field offset0x179bc, followed by a load at offset0x34
of that pointer; it is not another GOT-relative literal. Word6 addresses
the local63-byte allocator filename at0x5c4d3c. Words7/8/9 are GOTOFF
anchors for a relocated local-pointer cluster and writable static storage.
Calling the first or fifth word a generic GOT-relative destination would be
incorrect; the independent role distinctions are retained in the evidence.

The local-pointer anchor0x63d568 includes a preceding formatAmount pointer,
then loadPackSheet's needles/empty/font-open/font-close/nbsp pointers at
offsets4/8/12/16/20. Their actual target strings are independently read.
The preceding symbol's name does not establish ownership of the whole cluster.
All six words carry actual RELATIVE relocations, as do the thirteen nonzero
SHEETS and eight nonzero LANGUAGES entries. The .bss anchors0xaa8adc and
0xaa8edc address guards/sizes and buffers through observed offsets. Three
four-byte guard/cache pairs occupy0xaa8b30..0xaa8b47; source0xaa8b48 and
destination0xaa8f48 are distinct1024-byte NOBITS symbols. An unrelated named
symbol at the anchor address does not establish these locals' identity.

Miami's SHEETS is56 bytes: thirteen string pointers plus a zero terminator.
LANGUAGES is36 bytes: eight language pointers plus zero. Constructor code
sets currentPack at4 and clears416 bytes at8. Load-status/getString address
packSheets through this+8+(pack*13+sheet)*4, corroborating the eight-by-thirteen
cleared storage view without establishing a complete class allocation size.
The WCH partial header's six-by-twelve array cannot be copied. Miami getString
also has a pack1 accent-removal path absent from the reference getter.

The target opens a formatted resource via a virtual operation at slot12,
reads count/length and payload through three stream calls at slot12, allocates
the pointer array and nonempty strings, rewrites markup/control characters,
stores the final array through the observed pack/sheet index, then drops the
resource. Allocation call sites use actual filename context and lines162/240,
kind2. The stack path is protected by imported guard/failure support. Runtime
endian loops remain in instructions even when Ghidra removes them as dead.
The ordinary return path sets integer success0/1 despite Ghidra's undefined
signature. No bounds/error policy or inferred enum is added by this research.

Current ordinary Thumb/ARM-PLT call mode cannot verify the GOTPC/GOTOFF/GOT
load context. Current full-context modes authorize only the independently
registered constructors, Spawn reader and Vehicle reader; none selects this
symbol or these local writable/relocated objects. The existing local-string
profiles cover one compiler filename pool, not multiple strings, pointer
clusters, guarded local caches and two buffers. Full GOT equality alone cannot
prove this extra storage or original object ownership.

A supported production extension would first need an observed original-object
profile for every relocation/consumer and emitted section, including the
static-local guard/data definitions. The above roles are measured retail
consumers, not observed compiler-object relocation records: no probe has run.
It would also need closed, versioned ownership/layout/hash/relocation proof for
both local strings, pointer cluster, named tables and writable storage;
ordinary source-generated storage and real normal linking; preserved original
object/input/map/ELF hashes; full selected986-byte comparison; and negative
fixtures for all identity, overlap, role, extent and replay boundaries.
No rewritten linked view, absolute call cast, copied payload, invented filler
or arbitrary dictionary profile can supply those proofs. This assessment
does not authorize that infrastructure or another compile by itself.

Only the normal-prose assessment and precise local evidence are delivered.
There is no proposed active verification unit and no progress contribution.
