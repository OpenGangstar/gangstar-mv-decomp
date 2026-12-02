# Application singleton: registered NOBITS GOT verification

Application::GetInstance at Thumb 0x282409 reproduces all 20 retail bytes.
The complete SHA-256 is
ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7.
The isolated original-object/context/normal-link proof and full repository
record both pass; repository coverage reaches 130/8,045 game functions and
4,862/918,742 code bytes. Game-data and complete-unit credit remain zero.

## Source and actual analysis

The pinned WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984 marks the
same-symbol Application.cpp function matched, but its 84-byte guarded local
static implementation differs. It supplies a static pointer-return signature
lead, not the transferred function body. Miami's ordinary standalone C++
implementation reads the independently established global gApplication. No
Application storage, constructor, destructor or virtual interface is defined.
The source retains its initial object-probe notes as historical context;
registered acceptance is established by the production path below.

Live Ghidra MCP supplied the complete function, all six instructions, twenty
memory bytes, callers/callees and GOT/global/constructor-reference context.
Root independently recaptured the selected function in
build/application-singleton-root-mcp.json. Related original captures and
retail metadata are described in
[the initial research record](../APPLICATION-INSTANCE-NOBITS-RESEARCH.md).
Confirmed facts were appended to the existing Ghidra instruction comment and
read back exactly; build/application-singleton/mcp-annotations.json preserves
that local transaction. No speculative complete class or runtime state was
installed as a recovered type.

## Original object and architectural consumers

The first ordinary candidate is GLOBAL Thumb code under GCC 4.4.0, -O2,
-march=armv5te, -mthumb, -fPIC, function/data sections, no exceptions/unwind,
and -mtune=xscale. The twenty-byte text section has flags 6, alignment 4,
$t at 0 and $d at 12. Its only original relocations are REL25 at 12 against
_GLOBAL_OFFSET_TABLE_ with implicit addend 4, and REL26 at 16 against
undefined GLOBAL NOTYPE gApplication with implicit addend 0. Full section,
symbol, mapping, import and relocation coverage rejects any extra code,
data, dummy BSS, helper body or alternate relocation form. The raw span
hash is cd65cb9800486ed9d213bef82bd389b004cecd4566482b057a19a43d459926f4;
its original compiler container hash is
a9f69af999a5bc2ed80676571da0f23d4df9f1914f3eb88b1cfbeb488d4aaf29.
The unresolved object is not retail-exact.

Actual loads at offsets 0/2 select literal words 12/16. ADD-PC at 4 uses
architectural PC 8. Normal GNU ld resolves the GOTPC word to 0x3f1778 and
slot offset to 0x14f4: origin 0x673b88 plus that offset is 0x67507c. Its
RELATIVE GOT word identifies gApplication at 0x6813bc. The final load reads
the runtime pointer held there; no particular runtime pointer value is
asserted.

## Typed NOBITS identity and complete normal context

The separate closed miami_application_instance_v1 mode admits only this
function and the registered gApplication metadata. Its descriptor has no
payload SHA-256 or synthetic zero bytes. Independent retail proof requires
unique matching .symtab/.dynsym GLOBAL OBJECT/default identities, address
0x6813bc, size 4, and exact SHT_NOBITS .bss flags 3, address 0x681050,
size 4,593,584, alignment 8, symbol offset 0x36c. Allocated-section or
symbol aliases and effective relocations overlapping the object reject.
This is ELF storage/identity evidence, not reconstruction of runtime state.

The generated image uses typed absolute metadata for that external object;
it allocates no retail or substitute BSS. Original selected object bytes,
pinned seven Android DSOs and fixed metadata/source recipes feed normal
GNU ld. All 3,497 GOT relocation roles, 310 imports, 3,194 named joins,
complete GOT/PLT bytes, symbol identities and selected bytes must agree.
The map proves exactly the canonical application-instance.o twenty-byte
contribution at 0x282408, with no fill, gap or extra contributor. Parsed and
disk retail, tools, inputs, map and output remain hash-bound and unchanged.

The canonical LF context record is
config/android-arm-application-instance-context.json, whole-file SHA-256
9004050facb4adb6b7fce48eb13da8599369d66ca2704d3a84fb0c220951851f.
Its semantic digest is
fac35fa5ad018878f601b3e5e8c2faafaf552d4aae594fa1e83a5e3d5ef3eced.
The new early metadata source pin is
ad131590ce7ffad58d60011dfefe8b1846fa65a3a5337022b14aab913aaf6b92;
other source pins remain the established recipes. Independent regeneration
from the actual object, retail and all seven DSOs reproduced every versioned
field and all four source pins. Existing constructor, Spawn and Vehicle
context records, recipes and unit settings remain unchanged.

## Comparison and limits

Objdiff 3.8.1 rejects the original GOTPC object with
`Unsupported ARM implicit relocation 25` and the full metadata-rich original
ELF with `Symbol address out of section bounds`. The existing diagnostic
view helper runs only after original full-context and selected-byte proof.
It keeps all twenty selected instruction/literal bytes unchanged, verifies
source/view hashes and ABI metadata, and receives zero independent credit.
Actual selected view comparison reports 100%; original raw or direct full-ELF
objdiff support is not claimed. Local reports are
build/application-singleton/{linked-view-objdiff.json,production-smoke/}.
Neither the original object nor original linked bytes are rewritten.

Normal context ownership, recorded-evidence replay, negative fixtures and
full CI gates accompany production registration. Only twenty selected game
code bytes count. Singleton construction order, ownership, lifetime, thread
safety, pointer contents and complete Application/ODR compatibility remain
unproved. The larger AnalogStick, Vehicle and StringManager targets require
separate object/context registrations; this mode does not accept arbitrary
NOBITS globals or grant those functions any credit.


Full retail record and rebuild pass at 130/8,045 functions and 4,862/918,742
code bytes. All 283 tests pass with required ARM comparison fixtures, plus
repository and generated-progress checks. All 71 preceding unit definitions
and evidence records, three context descriptors and 134 database rows remain
unchanged. The complete report retains all 8,045 functions across 228 source
units, with zero game-data and complete-unit credit. Clean-clone replay and
PR CI remain the final publication gates.
