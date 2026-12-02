# FPSCamera touch-input research: bounded first pass

The pending game function is `_ZN9FPSCamera17updateTouchInputsEv`, Thumb `0x353741`, complete 376 bytes, retail hash `18b28c3230e835bcb964018ca7298e239abedf720d27aba68fa4f8e5146ac97f`. Its substantive matched WCH counterpart at `0x334389` is 364 bytes. Fresh actual MCP memory, all 170 instruction starts and references, helper/cursor/list bodies, constructors, callers and full source-reference pins are retained under `build/fps-camera-touch-inputs`.

This first pass closed after two evidence-driven GCC-c-only probes. Neither reaches the retail size or instruction schedule. There was no assembler, normal link, objdiff run, output normalization, registered caller profile, active verification unit or code/data credit. No third guess is justified by the current evidence.

The retained source is `nonmatching/core/FPSCameraTouchInputs.cpp`, byte-identical to compiled candidate 2, SHA256 `5a3f64ad02200ae6aafb19cca3ce74e8a1490b35e29afc68e68e19cf6899efee`. Its basename remains `FPSCameraTouchInputs.cpp`; the actual compiled path was `src/game/core/FPSCameraTouchInputs.cpp`, retained with command provenance. No status or license comment changed the compiled source hash. The retained first-line UNCOMPILED proposal annotation is historical; the two object-only experiments and their current nonmatching status are documented here. The source contains the full modified STLport and altered Irrlicht notices plus the WCH game MIT notice path. Complete object size and original template hashes below are measurements, not successful comparison evidence.

| Probe | Source SHA256 | Selected size | Original object SHA256 | Raw template SHA256 |
| --- | --- | ---: | --- | --- |
| 1 | `739c70c668abb6a27b2436c554c5d7439ff6b0031700055d1f5f334e5fdc1480` | 368 | `a7e65812e8623b166d0e898a4fe53af43be2e2757bb70884e93ea74b83ae4c86` | `409cd7913b8989b198dbe602f802535daa8077f7914990d309b88ff20abb38b4` |
| 2 | `5a3f64ad02200ae6aafb19cca3ce74e8a1490b35e29afc68e68e19cf6899efee` | 356 | `9767629bf2b6ccb672a00b39f5661ef3b769c4db27241aec8efb17d7a3fc55c0` | `b978498d1e78b9c8aedfb15200be3f8ec89a076148d524bfa760c7570c8c1e40` |

Each probe has a sole nonempty allocated text section and sole sized GLOBAL/default Thumb definition. Both emit 16 original REL roles: 14 canonical THM_CALL10, one GOTPC25, one GOT32_26. Candidate 1 places GOTPC at 360 with original implicit addend 340 and GOT32 at 364 with addend 0. Candidate 2 places them at 348 with addend 328 and 352 with addend 0. The exact undefined global is `_ZN15TouchScreenBase17s_touchScreenBaseE`; its compiler GLOBAL/NOTYPE reference metadata is distinguished from the defined retail OBJECT metadata. No allocated singleton or additional helper definition is emitted. All sections, symbols, original relocation sites, implicit words, mappings and full text bytes were captured before any projection; no projection occurred.

Both original probes and compiler/version queries terminated successfully with empty stderr and no retry. The exclusive compiler gate was released immediately after each terminal result. Source snapshots, effective specifications, tool/input pins, command streams, objects and terminal records remain immutable in candidate-1 and candidate-2. Source 739 and the earlier uncompiled 0eb proposal are retained separately; none was discarded. Complete structured history and an inactive database proposal are in candidate-summary.json, nonmatching-proposal.json and proposed-database-row.json.

The raw same-offset diagnostic excludes each original object's 16 four-byte relocation words. Candidate 1 has 178 equal and 126 differing bytes over the common 368-byte extent; candidate 2 has 64 equal and 228 differing bytes over the common 356-byte extent. These are not objdiff scores, relocated comparisons, template equality or evidence of a normal match. Differences in instruction/block placement make direct percentage interpretation misleading. Both preserve a 16-byte stack frame and saved r4-r10/lr.

The initial uncompiled proposal omitted ordinary clear/reset lifecycle. Independent review identified actual point-sentinel self-link stores before ID-list cleanup. Source 739 introduced a genuine reusable clear operation: destroy/deallocate nodes, then shared empty initialization; constructors use the initializer and destructor calls clear. Candidate 1 already emits exact reset bytes `0094/6460` at 202/204, as does retail. Candidate 2 retains those bytes at 196/198. The remaining size deficit is not a missing reset and does not justify a footer, filler, volatile store, barrier or forced inline attribute.

Candidate 1 also added a throw() exception specification to placement operator new. Pinned WCH PlacementNew.h explicitly declares that overload without an exception specification, and PointerVector::_Copy_Construct uses it. After independent review, candidate 2 changed only that declaration. The measured conditional placement-result construction guard disappears and the pointer payload store becomes unconditional, consistent with the retail operation. Valid-node-storage ownership and allocator behavior are unchanged; no nonnull annotation or allocation fallback was introduced. This corrects source fidelity but does not resolve the remaining 20-byte deficit.

Remaining differences include ID-sentinel allocation to r8 rather than retail r7, point-payload register use and allocation call 96 rather than 94, first size-traversal entry shape, changed-count single-point versus unchanged-count zoom block order, cleanup iterator register scheduling, and signed-short coordinate loads. Candidate 1 has 12 matching direct-call offsets with different zoom/scroll placement; candidate 2 changes further offsets. Full mapped instructions and the exact call/global roles are in each measured-role-diagnosis.json and independent-disassembly.json. Pinned WCH uses explicit current/last const iterators, a while size traversal, separate insert/_M_create_node/_Copy_Construct structure and allocator-proxy inheritance. Those are provenance leads; the current evidence does not isolate a single causal change for the size/register/CFG differences. No third source edit or probe is qualified solely from them.

The actual singleton is the four-byte GLOBAL/default OBJECT at `0xaa9390` in NOBITS .bss, with no overlapping dynamic relocation. Its exact writable PT_LOAD index 2 covers the object wholly in the loader zero-fill tail. Program-header hash is `ddb9a2fc4f7bb2883a1c1274b0fa06932add1702b45cf9e206da95697ea60e81`. No payload hash, runtime pointer value or allocated dummy object is claimed. The retail GOT origin is `0x673b88`; pool 368 and actual ADD PC 20 resolve the origin, and pool 372 selects slot `0x6740dc`. That slot contains `0xaa9390` with a unique R_ARM_RELATIVE23/symbol0 role. Fresh Android/Glf constructors write the named singleton. Full .bss/PT_LOAD/symbol/GOT metadata is in retail-proof.json; all existing caller profiles remain unchanged and none accepts this unregistered caller/global.

The cursor interface is independently grounded: virtual 64 is getTouchPoint(long), 68 getFirstTouchPoint(long), and 84 getTouchIDList() const. The nontrivial returned list has an eight-byte embedded next/previous sentinel and twelve-byte nodes containing 32-bit IDs at offset 8. The getter constructs and sorts its list internally through a hidden result pointer. The caller builds a second owned node chain containing point pointers, retains the first-point query for its observable effect, and frees both node chains with CustomFree(node,0). It does not own or delete point objects. Polymorphic point coordinates are signed shorts at 4/6. FPS fields 48/52/56/60 hold count/distance/previous coordinates; the method retains repeated linear size traversal and x*x+y*y, sqrtf, truncating conversion semantics.

Eleven full helper bindings independently validate against retail; none receives dependency credit:

| Helper | Address | Bytes |
| --- | --- | ---: |
| `_ZN11MenuManager11getInstanceEv` | `0x355edd` | 84 |
| `_ZNK11MenuManager15consumedCursorsEv` | `0x354989` | 8 |
| `_Z11CustomAllocj` | `0x2816a9` | 32 |
| `_Z10CustomFreePvi` | `0x2813b9` | 96 |
| `_ZN9FPSCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE` | `0x353569` | 472 |
| `_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE` | `0x3530a5` | 220 |
| `__aeabi_i2f` | `0x27ed90` | 12 |
| `__aeabi_fmul` | `0x27f18c` | 12 |
| `__aeabi_fadd` | `0x27efdc` | 12 |
| `__aeabi_f2iz` | `0x27e994` | 12 |
| `sqrtf` | `0x27e6b8` | 12 |

Complete helper byte hashes, PLT decoded GOT/import roles, native modes/extents and all pinned WCH source/header/config SHA/Git blobs are retained in the research ledgers and proposed database row. Borrowed helper bytes are context only.

Revisiting requires independent actual iterator/copy/lowering/caller ABI or pinned source evidence that supports one controlled ordinary C++ hypothesis. A future successful original object would still require a separate closed caller/storage/context proof: exact original roles and template, complete ordinary normal GOT/PLT/import/global identity, measured allocation/seed/map provenance, immutable source/record/tool joins and retail-free replay with unchanged existing-profile regressions. A raw source relationship, matching consumer equation or reused Application/Camera profile is insufficient. No such profile is implemented and this first pass remains nonmatching research with zero credit.
