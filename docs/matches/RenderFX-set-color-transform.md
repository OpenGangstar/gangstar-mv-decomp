# RenderFX::SetColorTransform

Miami Thumb entry `0x3b20f5` is 384 bytes with SHA-256 `cfbc273220d43fe8ad45e36abaaed90ed2c7439051681fc4317f9404fce78ea9`. The existing full live capture equals the pinned ELF, with 157 retained instruction starts and 29 direct calls. Ghidra's graph preserves 370 bytes and 156 starts. The omitted `nop` at +370 aligns three scalar literal words at +372, +376 and +380. The selected span has no computed call or dynamic relocation.

The supplementary live MCP capture authenticates the entire 26-byte name overload and the 56-byte character setter against the same ELF. The wrapper preserves incoming `r0` through `Find` and moves the result into `r1` before calling the selected overload. The selected member ignores its incoming `this`, null-tests `r1`, and takes the packed operands in `r2` and `r3`. The real Thumb setter receives the character in `r0` and the address of the 32-byte color transform in `r1`. Its eight word copies cover every offset +0 through +28. The declarations describe these uses and leave both receiver layouts opaque. The argument has eight interleaved binary32 values. The selected function initializes every value before passing the argument. No constructor call or meaningful return use appears in either body or the wrapper. The declarations use void returns and a plain fully populated color-transform layout. The available evidence does not identify the original constructor or distinguish every source-level type with the same ABI.

Each packed input supplies the unsigned bytes in shifts 16, 8, 0, then 24, with masks on the first three channels. Eight calls to the actual `__aeabi_ui2f` ARM PLT entry establish unsigned conversion. Each of the four multiply values is divided by binary32 255.0. Miami's eight lower checks call `__aeabi_fcmpge(value, -FLT_MAX)`; only their true branches reach ordered `__aeabi_fcmple(value, FLT_MAX)`. Both predicates must pass to retain the value. Failed and unordered checks store positive zero. There are 20 literal loads. All multiply values go to offsets 0/8/16/24 before the add values go to 4/12/20/28. The final setter call follows every write, and the null-character path bypasses conversion, stores and setter entirely.

The pinned WCH lead is the same nonstatic symbol at Thumb `0x3ecf05`, size 456, with selected SHA-256 `0423d726f36b97e28c5d2a644ab6f331f4fd9d5c9a7aacb72748e9e23dd40edc`. Commit `69988911f45f44aa0abe5305ed57be7161e1d984` supplies the body in `src/game/rendering/menufx.cpp:1388`, the transform's array declaration at line 140, and the inline finite check at line 296. The member declarations are in `src/game/rendering/RenderFX.h:220–221`. The WCH match manifest names the symbol under `config/matches/renderfx-animation.json`. The WCH body is a useful source lead for the arithmetic and layout, while its character update is inlined and Miami calls the real Thumb setter. The Win32 WCH MCP service was unavailable, and this provenance is from the pinned Git objects and ELF.

The Miami ELF SHA-256 is `ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`. The WCH ELF SHA-256 is `b322b642d365a34c48e140234b7ef4efd965d1e81acd2b95d9034e2f4386ea8a`. The following WCH file identities refer to the pinned commit.

- `src/game/rendering/menufx.cpp` uses Git blob `d325dd177a4493333c4cd7456ff1dc316652ac80` and SHA-256 `c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f`.
- `src/game/rendering/RenderFX.h` uses Git blob `c42af178c0bed5eb05f1aa6d70487c07d062098b` and SHA-256 `95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba`.
- `config/matches/renderfx-animation.json` uses Git blob `0b221087763b7a581ab2cf2c8cf84a11b0d3064e` and SHA-256 `b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde`.
- `config/functions.tsv` uses Git blob `914b980d90c56e53668dc27190ba6476e1e9a932` and SHA-256 `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603`.

## Object and original-address link

GCC 4.4.0 produced a 1,848-byte object from the LF C++ source with Git blob `462589adf68f260114533a9496b4df6c6b2ed154`. One compiler invocation exited zero with empty stdout and 602 bytes of stderr from one internally recovered Cygwin fork. There was no external retry. The flags were `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.

The selected object contains 268 exact non-relocated bytes and 29 canonical Thumb call relocations. It retains Thumb mapping at +0 and data mapping at +372, with the three literal words occupying the final 12 bytes of the selected function.

The normal recipe used five GNU commands and two objdiff invocations with no additional GCC command. All seven returned zero with empty stdout and stderr. The EABI4 declaration object contains five typed absolute functions and zero allocated bytes. It binds four actual ARM PLT entries and the 56-byte Thumb `_ZN7gameswf9character10set_cxformERKNS_6cxformE` setter. The EABI5 normal ELF places the selected section at `0x3b20f4`, has no relocations, and matches all 384 retail bytes. The link resolves 28 ARM BLX calls and one Thumb BL call to the real setter. Raw objdiff reports 89.46875% on both sides. Linked objdiff reports 100% on both sides.

| Artifact | SHA-256 |
| --- | --- |
| LF C++ | `e9d0b5442ae5b94f234d0729e512262ae1771bbbc81ac19cf2b50ca3408fa0bc` |
| Original compiler object | `5e9644413bdbfbd13d351a5ecbc9402558d82c39b8e7129a78afa643a1237dc5` |
| Raw selected symbol | `51650d6f5449191ea15fd4edb6437fe55141f0a9c5d9463298d15231be1a802f` |
| Normal ELF | `d53899480bc23a931f091f4c39d6bf86932db4e04f7dc5b4af8d35b6d0a091a5` |
| Retail reference object | `1e9c5edc77191e7126b51be41b884ae1bdf655ccfd29a870366e4d5984136768` |
| Linked selected symbol and Miami retail span | `cfbc273220d43fe8ad45e36abaaed90ed2c7439051681fc4317f9404fce78ea9` |

The selected RenderFX member is attributed to game rendering. The gameswf setter is excluded as a library function. The published repository credit is one game function and 384 code bytes. The runtime imports, gameswf setter, declaration metadata, reference object and separate data earn zero credit.

## Production replay

The production verifier reproduced the original object and normal ELF from
the canonical LF source in both live-retail and retail-free replay modes.
Each run authenticated all 384 selected bytes. The two modes used eight
commands in total, including compiler version queries. All commands
succeeded on the first attempt and emitted empty stderr.

Full 121-unit retail recording and rebuilding passed at 182/8,045 functions,
17,750/918,742 code bytes and 256/67,236 data bytes. The rebuild reproduced
both RenderFX containers and the report byte-for-byte, SHA-256
`aff255301390b94a6d8326b4f99948e708b93ac5407dabb1a49a5892bb32a36d`.
The report retains all 8,045 entries across 228 viewer units, with zero
completion credit. Source-based grouping places this function in the
`ui/menufx.cpp` viewer unit; its raw function attribution is rendering.
Both the earlier run and the final 203-row regression passed all 592 required
ARM tests. Repository and generated-progress checks passed. The clean clone
passed all 592 required tests and reproduced all 121 units with the retail
image absent. Its report and both CI artifacts match the same report hash.

[PR #64](https://github.com/OpenGangstar/gangstar-mv-decomp/pull/64) merged
feature `3faf2ab1297c3d74d1e0711a7f4ff393ed49eed7` as main
`0d8d390f3790d86e879aff790e56766f5b188851`. Feature CI `47064577417`
and main-push CI `47065977639` passed both jobs; report artifact IDs are
`15699496915` and `15699033593`. The merge tree equals the verified feature
tree, `bfac94e2c2420250feb388b859b69b0d717d9814`.

The local publication proof has SHA-256
`79a2a12b4ddd056154d9d19fe8f1016a7ce0283772789bb4e385c31ca7fb7f89`.
Final publication provenance was appended to the existing Miami Ghidra EOL
comment at loaded entry `0x3c20f4`. Readback preserved the former comment as
an exact prefix, all 384 bytes, the prototype, function metadata, calls,
xrefs and all 155 other instruction records. That edit receipt has SHA-256
`f611dd29ffa94e6d5e1ba2a499353fc06c5a1b315e4807e0f68b6c09b932809e`.
