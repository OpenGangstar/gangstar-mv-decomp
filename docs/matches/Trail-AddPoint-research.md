# Trail::AddPoint research

The game entry `_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b` starts at Thumb `0x2e21d9` (even `0x2e21d8`, loaded `0x2f21d8`). Its complete 378-byte body has SHA-256 `8a856568f219d73d811edc6ac9de1e73c3b56e228638d72b8649bb657c74220d`. Fresh Ghidra memory, the 185 graph instructions and the retained listing agree. The two bytes immediately after the symbol, `c046`, are a Thumb alignment NOP before the next symbol at `0x2e2354`. This NOP stays outside the selected span. The vector-reference `Trail::Update` overload has four direct call sites to this body.

## Source and ABI evidence

Miami callers pass the Trail receiver in r0, the two three-word vectors by reference in r1 and r2, and a bool in r3. The selected body reads a buffer pointer at Trail+76 and retains it through a count at buffer+4 when the pointer is present. It calls the actual `IBuffer::map(E_BUFFER_MAP_ACCESS)` with 5 and retains the mapped pointer at offset +4 of an eight-byte local guard. The real guard destructor consumes both its buffer pointer and mapped pointer, unmaps when appropriate, and drops the reference. The original enum spelling, pointer wrapper type, and exact constructor and complete class declarations remain unresolved.

The Trail constructor and Init corroborate the receiver prefix, signed lifetime at +4, capacity at +16, point array at +36, active count at +44, and last-added vector at +48. The selected body stores the left vector in that field before shifting the array. Each descending iteration copies a 28-byte point and two interleaved 36-byte vertices in member order. The vertex copies each have nine paired word loads and stores. The source uses a three-word auxiliary field for vertex bytes +12 through +23, whose semantic name is uncertain. It stores lifetime, left and right into point zero, increments and signed-clamps the count, then calls BuildPoint at index one when the count is two. It rereads the count after that call and calls index zero when the count exceeds one. Both calls pass the incoming bool.

| Retail call site | Thumb identity | Size | Selected SHA-256 |
| --- | --- | ---: | --- |
| `0x2e2200` | `IBuffer::map(E_BUFFER_MAP_ACCESS)`, `0x42b531` | 118 | `7ef4f2ff741c4608073e757c1d2a763271e1a12962802ce828f0af0a8c8b9802` |
| `0x2e2326`, `0x2e234a` | `Trail::BuildPoint(int,bool)`, `0x2e1ed1` | 776 | `3f34f8d3d20897459268294c98b6fe6f7b90d19fce63ccfaecf2c93254452b11` |
| `0x2e232c` | Complete-object `SMapBufferWrite::~SMapBufferWrite()`, `0x2e1e8d` | 68 | `109e9e9f80ff18c335c772db920397fd19fe65a3c0df230456c48a3ff0a6ab2f` |

The body has no computed calls, selected-span dynamic relocations, or literal pool. The existing default verifier accepts these three pinned retail identities and the canonical raw relocations. Complete output equality remains unresolved.

The matched WCH lead is the 322-byte Thumb body at `0x348a61` with SHA-256 `c19ee163465d6a37dc7a4dae886e4c9e829db02c8ba9565f1345a206227083b8`. Commit `69988911f45f44aa0abe5305ed57be7161e1d984` provides the algorithm in `src/game/world/Trail.cpp:194`, the receiver declaration in `Trail.h`, and the match provenance in `config/matches/sdk-startup-trail.json` and `config/functions.tsv`. WCH uses a scene-node mesh and Irrlicht vector types. Its anonymous TrailVertex explicitly uses a void memberwise assignment. Miami has two inlined copies and no consumed assignment result. The named Miami assignment functions found by symbol inspection concern stream metadata, a vertex attribute map or a vector container. Live MCP searches found no named TrailVertex, S3DVertex or vector3d assignment usable as evidence for another source candidate. The original vertex type and assignment declaration remain uncertain.

## Bounded compiler pass

To recompile the archived first source with GCC 4.4.0:

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/world/TrailAddPoint.cpp -o build/trail-add-point-research.o
```

This command produces an unresolved object and adds no active unit.

All three GCC 4.4.0 invocations used `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. All exited zero with empty streams. Each original has a sole allocated code section, the separately identified exterior NOP, and four canonical Thumb call relocations to the correct names. Only the map call has the retail offset in each candidate.

| Candidate | Vertex addressing | Selected bytes | Raw objdiff, each side |
| --- | --- | ---: | ---: |
| 1 | Separate source and destination indices | 398 | 77.47027% |
| 2 | Shared typed source with destination derived from it | 342 | 72.51892% |
| 3 | Shared typed source with destinations independently indexed from the mapped base | 342 | 72.51892% |

Candidate 1 reproduces the body prefix up to the map call and the post-loop code when aligned after its 20 extra bytes and when comparing call words by relocation role. The mapped-pointer setup and descending loop differ. Candidates 2 and 3 produce byte-identical original ELF files and reduce the stack frame from the retail-sized 28 bytes to 12. They still differ in mapped-pointer setup, loop instructions and offsets. Another spelling of the same addressing expression has no supporting evidence.

| Candidate | Original ELF SHA-256 | Selected symbol SHA-256 |
| --- | --- | --- |
| 1 | `5ff665b0634ac62bc362a09dae7d137b59de3f58ef5d38cdae8663818f100f40` | `a6cb75aab93d653aa5c8032524dc55f4a1c9d98d924524b9ec003c10de3c20e5` |
| 2 and 3 | `17e72e9922ef4d0e7ae4d9899a55a7ada6597621ef95249b3a8dcfdcdc7af438` | `59cd49157e886ee7ac2faadf792b9a253a71506c3704a754f864a40c833a5f7a` |

The archive `nonmatching/world/TrailAddPoint.cpp` preserves candidate 1 exactly, with LF source SHA-256 `13ec5c7e1711e51546e786272777fdb721bf71c50e2e99e777c6a70b9e41951e` and Git blob `083fdbb028ecfbb41289a7d2b37e7b063116e0e7`. It was compiled from `src/game/world/TrailAddPoint.cpp`. Candidate 2 source has SHA-256 `94334b4c6c9a4d1e29e078789040d88df223c55fabf1987fea38ba3d2dadf6d8`. Candidate 3 source has SHA-256 `e4ed9347d4d41a8ca98bfad84ba76ca2da56fc294e1578504fe9844e6e033ae0`. All original files and invocation, stream, input and comparison receipts are retained locally.

Three GNU reference commands produced an independent normalized retail reference with SHA-256 `9ff13f3fffd2390345bff917829550e02754b468aa7f679e45f63ef05df86e00`. The normalized reference has only Thumb mapping at +0 and the exact 378 bytes, with the exterior `c046` after the function. All three reference stages have empty whole-ELF relocation tables. Actual objdiff compares candidate 1 and candidate 3 against that reference. Candidate 2 shares candidate 3's score by whole-object identity. Candidate 1 and candidate 3 report hashes are `350ca9783b1868438b8bee88c54c09e00c0f3a933b14776a9ceac193962fa033` and `9e96e09daca4d240a0badb00a47c5f4de5237544ffae07e19e4a9b7a02258af3`. All five diagnostic commands exited zero with empty streams. The completion audit has SHA-256 `e36d2ae3a491762915eff152262f91bc50c80ef95547e296cf5d80250fd95457`.

This pass closed after three source candidates. No linked comparison was attempted. The archive remains inactive and carries zero function, code, data, dependency and unit credit.
