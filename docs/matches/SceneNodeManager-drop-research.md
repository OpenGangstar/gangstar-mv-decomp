# SceneNodeManager::drop research

The reserved Miami method is `_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE`, Thumb `0x2b3451`, selected size 228 and SHA-256 `ffebcc9464606b8b95cb5ccfd64861fda6b39b1eba307d589b9a2abdc45422f1`. Complete live memory equals the pinned ELF. All 111 retained instruction starts agree with the 224-byte Ghidra graph. The selected final word at +224 is `bc790100` in file order, the integer Application offset `0x179bc`, mapped as data. The target has no selected GOT context or dynamic relocations. It uses the existing default verifier and one real Thumb direct dependency, the full 20-byte `Application::GetInstance()` at `0x282409`. The selected BL is at `0x2b34cc`. The register calls are at `0x2b34da`, `0x2b34ea` and `0x2b352a`, all native Thumb `blx r3`.

The source uses the matched WCH algorithm lead in SceneNodeManager.cpp:128 at `69988911f45f44aa0abe5305ed57be7161e1d984`. Its 210-byte Thumb body has SHA-256 `6461752417cc331b36a8e8b4c10633ef7fbec7e598fdad2f88bd64204d8022aa`. The WCH mangling has a const Irrlicht scene-node pointer. The Miami mangling instead takes a non-const Glitch pointer. The source, header, manifest and catalogue pins establish WCH provenance. The WCH source's found/search structure and descending dual-index traversal supply a grounded first source formulation. They make no claim of normalized fingerprint identity, identical original source, or shared compiler policy. Miami's lookup calls, timestamp clearing and visibility operation are independently observed.

The receiver in r0 contains the pool begin/end pointers at +24/+28. A non-null node in r2 and a signed pool ID in r1 must pass the unsigned bound after the explicit negative check. The pool has an unsigned timestamp at +12, signed active count at +16, and a node-pointer begin/end range at +24/+28. Manager constructor, grab and update evidence corroborates these fields. A node entry has availability at +0, the input object pointer at +4, and the unsigned timestamp at +12. The paired indexes start at size - 1 and refer to the same record in every iteration. Search continues backward through the occupied suffix ending at size - activeCount. A zero active count, invalid input, or miss returns zero. LevelObject's retained caller depends on the return value.

The found path first marks the selected node entry available and then obtains the entry to stamp. The captured Application::Init(IDevice*) writes its input pointer at the same literal offset `0x179bc` read by drop. Live IDevice constructors install the timer pointer at +32. The concrete CTimer primary address point is its vtable symbol +8, with zero offset-to-top and slot +12 targeting `CTimer::getRealTime() const`. The captured timer wrapper returns the native time value through r0. Its actual clock primitive forms the low 32 bits of milliseconds using multiply and add after the microsecond division. The WCH declaration supplies the unsigned return type. The C++ candidate keeps the complete modulo-2^32 value through both timestamp stores, without signed comparisons, widening, or conversion of the consumed tick value.

The r0 timestamp is stored into the chosen entry first and the pool second. The next virtual call reads the node's game-data slot. A nonzero value causes a fresh entry lookup and clears its timestamp before the pool's timestamp. The routine compares the selected index against the first occupied index and swaps the two node-entry pointers when they differ. It recomputes the occupied index from the pool count for the stores, decrements the active count, calls setVisible(false), and returns one. The source preserves the input validation, pointer widths, timestamp order and distinction between availability and visibility.

The independently captured primary ISceneNode, CMeshSceneNode and CEmptySceneNode tables use the primary address point at vtable symbol +28 and zero offset-to-top. Slot +200 reaches Thumb `ISceneNode::getGameData() const` at `0x3e9815`, whose body reads the word at receiver+288. The selected function only tests it for zero. Slot +72 reaches Thumb `ISceneNode::setVisible(bool)` at `0x3e93f9`. Live relocation evidence supports each consumed pointer, including the CTimer slot. The standalone declarations describe the consumed primary slots and fields. Uncalled signatures in the prefix, exact original pointer return categories, semantic names of unused fields, complete SDK designs, and concrete scene-node subclasses at individual call sites remain unresolved. No earlier SDK declaration or active project file is changed.

## Bounded compiler pass

Both original GCC 4.4.0 compiles exited zero and produced identical 1,324-byte ELF files. The first candidate used the pinned WCH search/found arrangement. The second spelled the observed positive bounds branch explicitly and sent each miss to one early false return. All other source behavior and flags stayed the same. The emitted control flow stayed the same. Both originals reach the false restore at +0x64. Retail invalid paths enter at +0x1c and valid pool indices branch positively into the search. The source-to-object evidence isolates this difference without implying a different entry ABI.

Each original contains a sole 224-byte Thumb symbol with the correct literal at +220, its canonical Application::GetInstance relocation at +0x7a and register BLX opcodes at +0x88/+0x98/+0xd6. Retail uses 228 bytes, literal +224, Application call +0x7c and BLX opcodes +0x8a/+0x9a/+0xda. The first compared difference is at +0x8. The native move-and-test of the node becomes a compare in both originals. No extra allocated section, relocation, or trailing padding is present.

| Evidence | SHA-256 |
| --- | --- |
| Candidate 1 LF source, archived unchanged | `10ec94f4e44622a45855682e5d28c3b60e5ad817f6a5be61b604a6a74297a9b7` |
| Candidate 2 LF source | `bb02ac61c64d8b680ee493aedd702e4e9821e0125d3dc49739fbe941c5d7ab1b` |
| Both original ELF files | `e9c67375054c76380054615630d3f30d8b23a3042fa9a059875ad0714e7e7c6b` |
| Both selected original symbols | `d485d7b8e9386305e3916f7815ea5fd4ce2f27f08c2a49169f206617108435f6` |
| Independent normalized retail reference | `5324239ba6944737820abc482a99b393790572c18e78ee395db94fb9ce96d054` |
| Actual raw objdiff report | `937673c5239ef3585822def407b70688fe750b28a864da192931e893b34e05eb` |
| Raw completion audit | `14c571cb34c97ea070c7ea8a6c02d4b5ba3ac4d82f3b3d91b8b1a5bcff49f20b` |

The source archive `nonmatching/world/SceneNodeManagerDrop.cpp` is the byte-identical first source, Git blob `d01df7c993c63828e9ceb67a3a4321b43510a819`. Both candidates were compiled from `src/game/world/SceneNodeManagerDrop.cpp`, with candidate 2 occupying that working path after its archive was made. Both exact sources, compiler inputs, original objects, streams and receipts remain in the local evidence. Candidate 1 retained 603 bytes and candidate 2 retained 1,809 bytes of Cygwin fork diagnostics from the successful GCC processes. Both compiler stdout streams are empty. No external retry occurred.

Four GNU reference commands produced and separately checked the 228 retail bytes at every stage. The normalized reference has only Thumb mapping at +0 and data mapping at +224, with the exact scalar `bc790100`. Every complete reference ELF has zero relocation sections and records. One actual objdiff invocation reported **73.53571% on both sides** for the first original. The second has the same score because its entire ELF is identical. The five raw diagnostic commands exited zero with empty streams. The score measures the original comparison. No linked validation was attempted.

## WCH Git provenance

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `src/game/world/SceneNodeManager.cpp` | `d3ba8e931049ef859bdd279c6fd67f045bb60ce1` | `1fad6725eb6c11098856ebb3fad0727b3f8020a4ac11b42e5caae8d99cc90455` |
| `src/game/world/SceneNodeManager.h` | `ab70dd9369e09ccd472aae6022d19e88282c3d99` | `0aa98c8c2b7c8dd3f620cda2a7e7df094883f2557ae9b12fe60ff0c807ff0add` |
| `config/matches/sdk-startup-scenenodemanager.json` | `628d0117cb53036d65072ecff8609638bec29e45` | `074102faa112d44612504ba5964333362a0392d34971be1210b1ee2d5988dffa` |
| `src/game/core/SceneNode.h` | `8cb5c5fee53a4c9c31e992b771a6de133b5f860d` | `7b411c8e921b4988a9947e0338dcb941ae5b37cc557213a5aa82cf03916bc71a` |
| `src/game/core/IrrlichtDevice.h` | `f7fafd7eaed5ac1be4cab2fa5860f500fc6f5ba6` | `ea658a4755e539ff18be3220ac14930d50cc91ba79576270f79d7505d887e118` |
| `src/game/app/Application.h` | `c47f44b488a6c44faef63700b95e031b83fca471` | `807ec6762ed70d90121b53dd569b7c2b808497fda46f8259419668a3b1c43363` |

The pass ends after two source versions. The archived unit remains inactive with zero game function, code, data, dependency and completion credit. A future probe needs evidence beyond another spelling of the assembled entry control flow.
