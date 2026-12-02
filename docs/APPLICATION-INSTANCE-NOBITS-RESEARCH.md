# Application singleton: NOBITS prerequisite object proof

Research-only first object candidate. No normal link, registered production
profile, replay proof, game/data/unit credit or runtime singleton claim.

The reserved pending game/app function is
`_ZN11Application11GetInstanceEv`, GLOBAL/default Thumb0x282409/20.
Fresh actual MCP captured complete20 bytes, all six instructions, every
instruction's outgoing references, both literal words, callers and global
read/write references. Original pinned ELF bytes agree. Ghidra's12-byte
instruction body excludes the two final literal words, which remain part
of the complete20-byte symbol extent.

Pinned WCH69988911f45f44aa0abe5305ed57be7161e1d984 marks the same-symbol
Application.cpp implementation matched, but its84-byte local-static
construction differs materially. Only the static Application-pointer
signature and semantic singleton role are source leads. Miami's source is
the ordinary independently observed `return gApplication` with an extern
Application-pointer declaration. Its method-only class view accesses no
class field, allocates nothing and establishes no complete Application size,
constructor, hierarchy, original pointer typedef or initialization policy.
The WCH MIT notice remains in the repository's rendering/WCH-LICENSE.txt.

Fresh related C1/C2 constructor contexts at0x2859f5/0x285ab5,192 bytes each,
corroborate writes to gApplication. The getter unconditionally reads stored
pointer bits; it has no lazy initialization, null check, helper call, vtable
access or allocator. Do not copy WCH's local-static lifetime machinery.

## Actual original object

One ordinary GCC4.4.0 candidate used O2/ARMv5TE/Thumb/PIC, function/data
sections, no exceptions/unwind tables and xscale tune. The exact command,
flags, compiler stdout/stderr and source snapshot are retained. Compilation
returned0 without any environment retry.

The original ET_REL ARM40/EABI5 object has flags0x05000000. Its sole sized
definition is a GLOBAL/default FUNC at Thumb value1, size20, in
`.text._ZN11Application11GetInstanceEv`, PROGBITS/flags6/address0/align4.
Mapping symbols are local `$t` at0 and `$d` at12. Its nonempty allocated
payload is exactly these20 code/literal bytes; `.text`, `.data` and `.bss`
are otherwise empty. No singleton body, dummy allocated BSS, helper,
metadata payload, relocation application or output patch was supplied.

```
02 4b 03 4a 7b 44 9b 58 18 68 70 47 04 00 00 00 00 00 00 00
```

Exactly two original REL records exist, both in the selected section:

| Offset | Role | Referent | Compiler metadata | Implicit word |
|---|---|---|---|---:|
|12|R_ARM_GOTPC25|`_GLOBAL_OFFSET_TABLE_`|UND GLOBAL NOTYPE/default, value0/size0|4|
|16|R_ARM_GOT_BREL26|`gApplication`|UND GLOBAL NOTYPE/default, value0/size0|0|

These are actual captured roles, replacing the earlier predictions. Compiler
UND metadata is separate from the retail GLOBAL OBJECT definition; their
type encodings must not be conflated.

The first12 instruction bytes equal retail exactly. The complete unresolved
20-byte object span does **not** equal the linked retail bytes: its literal
words are genuine implicit-addend placeholders.

## Decoded consumer and original NOBITS identity

LDR at0 loads r3 from literal12; LDR at2 loads r2 from literal16. ADD-PC at4
uses architectural PC8. The R25 addend is12−8=4; normal relocation should
produce retail word0x003f1778, resolving GOT origin0x673b88. The second
literal is the GOT-slot offset0x14f4, not the singleton's address itself.
Indexed LDR at6 reads slot0x67507c to get gApplication's address0x6813bc;
LDR at8 reads the actual pointer stored there, then BX LR at10 returns it.

The original slot has a unique anonymous RELATIVE relocation whose raw
word is0x6813bc. Exact named metadata joins it to `gApplication`, GLOBAL
OBJECT/default, size4, in `.bss`. Its storage is SHT_NOBITS8/flags3,
section address0x681050/size4593584/alignment8; symbol offset0x36c.
No effective dynamic relocation overlaps that four-byte variable. There is
no file-backed variable body to hash. ELF initial zero-fill does not assert
the runtime pointer value. Live Ghidra's GOT pointer includes its0x10000
image relocation bias; original ELF metadata/relocations govern the pin.

## Hashes and evidence

| Input/span | SHA-256 |
|---|---|
| Original retail ELF | `ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21` |
| Original compiler object | `a9f69af999a5bc2ed80676571da0f23d4df9f1914f3eb88b1cfbeb488d4aaf29` |
| Raw20-byte object symbol | `cd65cb9800486ed9d213bef82bd389b004cecd4566482b057a19a43d459926f4` |
| Retail20-byte symbol | `ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7` |
| Physical source | `b12e5900eccaefb93896632ed16199c262d15738c891059a26af474b3488b541` |
| Canonical Git LF source | `1468e4c7fcbc7a23ec035498bc173a4fb46ffde8c57e86e9ed813d60b8b2bf56` |

Source is `nonmatching/app/ApplicationGetInstance.cpp`. Ignored
`build/application-instance/` holds fresh-mcp.json, constructor-context.json
and retail-proof.json, including full source pins and original GOT/NOBITS
metadata. Its candidate1 directory retains command.json, source.cpp,
compiler-result.json, application-get-instance.o, object-report.json and
terminal-summary.json. All toolchain processes terminated and the gate
was explicitly released after this one candidate; no linker ran.

The feasible next proof is a separately closed20-byte object validator,
strict gApplication NOBITS descriptor validation, ordinary complete context
link with typed ABS-only external metadata, full original GOT/PLT/global
join checks, selected20-byte linked comparison and pinned replay/negative
tests. Existing constructor/Spawn/Vehicle profiles and file-backed global
hash rules must remain unchanged. No fabricated hash of four zero bytes,
allocated dummy singleton, mutable output projection or arbitrary GOT
allowlist may substitute for that proof. AnalogStick's larger five-global
stack-event caller remains a distinct later profile and uncompiled task.


## Subsequent production checkpoint

The initial research-only statements above describe the earlier probe/design
stage. The coordinator subsequently registered the separate closed singleton
mode and verified its full original object/context/normal linked bytes and
map ownership. Full retail record now reaches 130 functions and 4,862 code
bytes, including only the singleton's twenty selected code bytes. NOBITS
data and larger AnalogStick/Vehicle/StringManager targets remain uncredited.
See [production evidence](matches/Application-singleton.md) for the registered
proof and remaining runtime/ABI limits. Full rebuild and publication gates
are tracked separately from this historical checkpoint.
