# SceneNodeManager constructors

The complete-object and base-object constructors are separate Thumb definitions in the pinned Miami build. Each contains 112 instruction bytes and eight bytes of in-symbol scalar literals.

| Constructor | Thumb symbol | Size | Original-address linked SHA-256 |
| --- | --- | ---: | --- |
| `_ZN16SceneNodeManagerC1Ev` | `0x2b335d` | 120 | `354bf2b7ce7c7ef43e3a0efe9afacfd0f12654b1245d82dbc9014b54a77cf05b` |
| `_ZN16SceneNodeManagerC2Ev` | `0x2b32e5` | 120 | `e3813f99c2cf275d512270df71cdf8b1744c15b3bbb8d73d5480cf6ec1f39aee` |

Ghidra MCP supplied the full symbol memory, boundaries, modeled instructions, per-instruction references, and the lifecycle context. Both complete spans agree with the pinned retail ELF. The singleton's `getInstance()` calls C1 after acquiring its local guard. The captured native graph has no C2 caller. The 1,068-byte singleton storage and the lookup, destructor, CRC consumer, and timer update establish the accessed offsets. The constructor has an ARM C++ receiver/result in r0 and contains no virtual dispatch, global load, GOT access, or imported call.

The tree header starts at +0, with a color byte, a root pointer at +4, and self-sentinel links at +8/+12. The node count is at +16. A four-byte region beginning at +20 is untouched. Three empty pool-vector pointers occupy +24/+28/+32. The 256-entry CRC table begins at +36. The constructor sets the timer values at +0x424 and +0x428 to 1000. The exact original names and types for uninferred storage and the full container declarations remain provisional.

The two selected spans contain no dynamic relocations. In each original compiler section, canonical `R_ARM_THM_CALL` entries at +0x30 and +0x5e reference the native Thumb `crcReflect(unsigned int, char)` at ELF value `0x2b32bd`. Its complete 38-byte address and hash are validated as dependency metadata. Ordinary linking materializes all four direct BL displacements using a typed absolute Thumb declaration that allocates no bytes. Both linked extents, including the pool at +0x70, agree with the pinned image. The map identifies the same pristine compiler object as the sole input contribution to each section.

## Reference and source

The source adapts the matched constructor at WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984`, `src/game/world/SceneNodeManager.cpp:176`, and the relevant observed storage from `SceneNodeManager.h` and `PointerVector.h`. WCH C1/C2 alias one 128-byte range at `0x321aa1`. Its two 10000 timer stores, comparator-state clear, and other instruction differences preclude binary equality with either Miami extent. The CRC iteration and real reflector calls supply the reusable implementation. The WCH MIT text is retained in `src/game/world/WCH-LICENSE.txt`; the translation unit carries the original applicable STLport notice and modification statement.

The first compiler candidate wrote the color byte before the root pointer. Its only nonrelocation mismatch was the four bytes encoding those two stores. The second candidate initializes the root pointer first, then writes the color and the two sentinel links. The final class declaration and source remain in one translation unit. The second compile produced both separate 120-byte sections, the same scalar pool, and only the four canonical call relocations. Each raw section differs from retail solely at the two unresolved call displacement bytes.

| Actual objdiff run | Result for each constructor on both sides |
| --- | ---: |
| First compiler object | 96.17857% |
| Second compiler object | 99.82143% |
| Normally linked second object | 100% |

All eleven normal-link, reference, and objdiff commands succeeded with empty stdout and stderr. The independent retail reference retains both complete original 120-byte spans and mode boundaries. The verified local linked image has SHA-256 `b76ddd48a69a78aa848ccdbde294c1bf08d21d413603ab6aadc1846435f0d3c0`. The external binding, dependencies, verification artifacts, and scalar words as standalone data earn zero additional credit.

## Installed production verification

The full 140-unit retail recording and rebuild passed with 959 successful
native commands each. Each phase retained 960 attempts and 1,920 stdout and
stderr streams. Recording retried the unchanged TouchScreen compiler command
at indices 936–937 after a terminal Cygwin `vfork` failure. Rebuilding retried
one unchanged compiler command at indices 830–831 for the same host cause.
Successful commands with internally recovered Cygwin diagnostics are recorded
separately from those terminal retries.

Both phases preserved all 139 prior unit configurations and evidence records,
244 prior cross-game database rows, and 643 prior named binary artifacts.
The five new binary artifacts contain the two constructor definitions and
their verification context. The original compiler object, zero-allocation
helper declaration, and normal linked ELF match the independently reviewed
private artifacts byte for byte. The production reference has a different
section order from the private reference; each full 120-byte span and its
Thumb/data mappings are checked independently.

The installed-unit replay reread the accepted record and rebuilt through the
standard verifier with `retail=None`. Its four actual commands, eight captured
streams, exact original object, declaration and normal ELF all passed. The
replay proof is SHA-256
`f7059791cc312c7a3e876ee1267febcf47fc221712684076d04182ae730d49c2`.
Independent acceptance checked the actual compiler invocation and promoted
only the two Scene rows, at 120 code bytes each. The Mission::idle archive
retains zero credit. All 604 repository tests passed without skips, with the
required ARM comparison fixture enabled; repository and progress checks pass.

The local report contains 202 matched game functions and 20,844 matched code
bytes (2.27%), 256 matched data bytes, and zero complete units. Its SHA-256 is
`f87f7262ee4a00fbe6e9bf8b350532af5520b0453b6f3c7b932cfe5f91660806`.
All 8,045 function identities and 200 prior matched owners are preserved.
The report has 430 viewer units and 139 source paths. Exact-commit clean-clone,
CI, and live publication verification remain separate release gates.

The coordinator appended the verified field and CRC findings to both live
Ghidra entry EOL comments. Complete bytes, all 54 instructions, prototypes,
calls, references, other comments and sibling state passed guarded readback.
The C1 and C2 receipts are SHA-256
`1b8767face07a786fba2ee4e30f182e83fbf49e99af9f49380b589ceba7db3bb`
and `2d4c49ed22cfdde2dd892ed696b950db7a9a06f6c9beef03e358e62099402469`.
Durable project persistence remains unverified.
