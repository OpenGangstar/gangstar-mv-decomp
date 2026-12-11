# Item::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)

The 170-unit production record reproduced the original compiler object
and the complete normal ELF byte for byte. The selected function matches
all 152 Miami bytes at its original address. The four compiler-owned
string sections reproduce another 104 readonly bytes, including padding.
The official linked Objdiff view scored 100% on both sides.

## Retail function and return ABI

The selected symbol is
`_ZN4Item14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv`, Thumb
`0x32289d`, SHA-256
`12c972d1702f66bf3dce45a6481253772567bb5cdd97bd5dda0fe2d0e0affec2`.
The pinned retail ELF SHA-256 is
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
Fresh Ghidra MCP memory at `0x33289c` equals all 152 bytes. The 55
decoded Thumb instructions cover the first 124 bytes. The remaining
28 are seven aligned literal words. The ELF changes from Thumb to data
at offset 124 and carries no relocation in the selected extent.

The method calls the qualified LevelObject setup implementation with
the incoming arguments. It saves that routine's cleanup function
pointer in r8 and returns it after setting up the Item bundle.
LevelObject supplies `LevelObjectUnsetupSceneNode` via GOT slot
`0x676f1c`. SceneNodeManager::grab dispatches setup via primary vptr
+8 and stores the callback at Node+0x10. The Node destructor invokes
the stored pointer with four arguments. Ghidra's initial unknown
return word is therefore modeled as a scene-node cleanup callback.

Item writes an attached ISceneNode pointer and int pool ID to the
parameter bundle at +0 and +4. It looks for the collectible UID first
and doubles the minimum pool size on that path. Otherwise it looks up
the badge UID and requests the badge pool at the ordinary minimum.
The method uses r0 for this, r1 through r3 for the first three explicit
arguments and one stacked word for the parameter bundle pointer.

The unsigned type byte at this+0x24 indexes the unsigned 256-byte
minimum-size array at `0x9ed85c`. This table is NOBITS with a retained
R_ARM_RELATIVE GOT slot at `0x676800`. The four-byte factory at
`0xaa639c` is another NOBITS object. The original Item startup
initializes its vptr. Setup forms the factory argument with a direct
GOT-origin-relative literal, without a slot lookup. The linked verifier
retains the table as a typed global absolute object and the factory as
a local hidden absolute object, with no loaded copy of either storage
span.

The four compiler string sections reproduce the original bytes.

| Miami address | Value | Bytes with NUL | Trailing padding |
| --- | --- | ---: | ---: |
| 0x5bdb10 | collectible_glow_dummy-node | 28 | 0 |
| 0x5bdb2c | badge_glow_dummy-node | 22 | 2 |
| 0x5bdb44 | ./sfx_glow_badge.bdae | 22 | 2 |
| 0x5bdb5c | ./sfx_glow_collectible.bdae | 28 | 0 |

Ghidra reports an exported entry and no direct callers. The Item
primary table points to setup via vptr +8. Transformation and
LevelObject use the base implementation at that slot. The source
models the consumed portions of the game and engine ABI. The
complete class definitions, original internal string names and
common translation-unit ownership remain inferred.
[Miami source](../../src/game/meta/ItemSetupSceneNode.cpp)

## WCH source and Miami adaptation

The implementation follows WCH Item.cpp lines 109–135 at commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. The source blob is
`001ee6948ca3d4b8a71527adf5cbbc62cc104d33`, with raw SHA-256
`8e27f0523d51a71579d63b04313e22c5e51ec440604fa255f2c1f3797dec0038`.
All 140 bytes of the selected WCH link at Thumb `0x2fc2e5` agree
with its retail function. The WCH extent SHA-256 is
`7dbf7e6a31e69cf6034c87ebace2007223f7967190dce938a304a14f872159c7`.
The WCH MCP endpoint had no listener. The pinned WCH source, native
link and retail selection supply the reuse evidence. WCH has a void
return and different asset filenames. Miami retains the cleanup callback
and uses the observed Glitch declarations and Miami asset names.
[Pinned WCH source](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/meta/Item.cpp#L109-L135)
[WCH license](../../src/game/world/WCH-LICENSE.txt)

## Original object and complete ordinary link

GCC 4.4.0 compiled the private source once, with empty stdout and
stderr and a quiescent driver Job. The 3,244-byte private and production
sources have the same LF bytes and end in a single newline after the
closing brace. Both have SHA-256
`3589747bd53e7a7e57c4fb5ea74495b58f66114f0c9acff5fcdaf76dee61c9c7`.

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

All 96 bytes outside the 14 relocation words match retail in the
original object. Seven words are canonical direct Thumb calls to
four named dependencies. The other seven contain one GOT base
relocation, one GOT table relocation and five GOTOFF relocations
for the strings and factory. The private runner initially expected
hidden visibility on the factory's undefined symbol. The assembler
retained default visibility and still emitted the expected zero-addend
GOTOFF relocation. The independent audit verified that role without
editing the original object.

The sealed AS and LD stages completed once each with zero active
processes at exit and empty streams. The ordinary GNU -shared
-Bsymbolic link resolves the exact original object. The context uses
the seven ordered NDK DSOs, the complete retail GOT and PLT, and
verified zero-payload metadata declarations. The factory binding
is a hidden global absolute object in the assembler input and a local
hidden absolute object in the linked .symtab. The loader proof covers
all eight program headers, the entire section table and six file-backed
LOAD payloads. The GNU map attributes all five selected contributions
to the compiler object. The production verifier reproduces the complete
ELF and map, normalizing only the DSO paths in the ordered map LOAD
rows. It checks the readonly and external bindings as context and
assigns credit only to the selected function after the cohort gates.

| Private artifact | SHA-256 |
| --- | --- |
| Ghidra MCP capture | 6c0054560d1e16b39f124b59a167209bba154853cf47ccabd4fcc3a2ca72d78c |
| Retail and WCH proof | 8bb078ce9f7c6a9f1f01e079821294d048f584c94da1271cdd26ade629491961 |
| Original object | f12026cb4a4ca99f56065bbd758180a98e83a21c8a17658cb7d5c6fad3da3484 |
| Corrected original audit | 90c618559b2544f560139cf6d76fcedfb475bdaa629dfa3351eea7b826052a52 |
| Normal ELF | 003cf05d95d9a6c36929ce96e5fcf16ce27b7c57281dea7e7b3183a010cefd99 |
| Normal GNU map | dd4ed1f27766fdc00214dd75c2f4f22401908eea5d2df032df56bad11d5d151d |
| Complete framing and loader proof | 829ae6f27beb5ee1d9a40813c8c2fd9fd5a6f2ce197fe0ba51600f14b9cddb60 |
| Independent actual normal-link audit | 03782ed93d630939f779ba7b8a8c6ef584bbe804e60911617a4c30fc5ef5632c |

## Official Objdiff diagnostics

Objdiff 3.8.1 exited with code 1 when reading the original object and
reported `Unsupported ARM implicit relocation 25`. The original has
one relocation of that type, `R_ARM_BASE_PREL` against
`_GLOBAL_OFFSET_TABLE_` at offset 124. The raw comparison produced
no report or scores.

The comparison between the production retail reference and the
byte-preserving linked view exited with code 0 and scored 100% on both
sides. Each side covered all 55 Thumb instructions and seven literal
words, with no differing offsets. The full canonical ELF was verified
through the normal production link gate. Both Objdiff jobs finished
with zero active processes, and the independent audit verified all 51
input pins after execution.

| Production artifact | SHA-256 |
| --- | --- |
| Retail record report | 94f236341319d643ef40770e9aa040e714f5e6b42dc1dc910de36f2454bd731d |
| Official retail reference | d73379581db82a2e26930ce32839dfd6012f35980d46aaf28b8e68d2d4fe72e2 |
| Official linked diagnostic view | 2668d8128640e03f5bc5942b6d176a0f3e997fc367146aa2bf251ea60440e3cf |
| Raw CLI stderr | b6b943b6beaf7dd448efa6a6cf301d406687bfc7811f8f1d4793e586b9bdbed2 |
| Linked Objdiff report | 3fef62bd9f8f64b1cd360dd082b915e02c7ffa37dac0a3978760414242b6f75b |
| Independent actual Objdiff audit | 8eea857aa0c59d86f386a8e07c48fe4939516f729ce5aaa4ec27c693c0a3112b |
