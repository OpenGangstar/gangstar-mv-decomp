# CustomSkyBoxSceneNode accessors

| Method | Miami Thumb entry | Bytes | WCH Thumb entry | Miami result | WCH result |
| --- | --- | ---: | --- | --- | --- |
| getBoundingBox() const | 0x2dcf0d | 8 | 0x2f8481 | this + 0x540 | this + 0x148 |
| getMaterialCount() const | 0x2dcf29 | 4 | 0x2f8491 | 2 | 1 |

The [two getter bodies](../../src/game/rendering/CustomSkyBoxSceneNodeAccessors.cpp)
adapt the WCH implementation and header in src/game/rendering/CustomSkyBoxSceneNode.cpp
and .h at commit 69988911f45f44aa0abe5305ed57be7161e1d984.
The [MIT notice](../../src/game/rendering/WCH-LICENSE.txt) accompanies the source.
The retained WCH object and the two complete WCH retail bodies agree.

Ghidra MCP disassembly and memory agree with each pinned retail image.
Miami virtual table entries at offsets 0x4c and 0xa4 from the table symbol
0x647038 hold the odd function addresses. Both methods return in r0.
The first forms an address from the incoming receiver. The second ignores
the receiver. WCH suggests a bounding-box reference and an unsigned count.
The storage and return types remain provisional. The isolated declaration
models only the consumed address and emits no virtual table.

The initial four-method GCC 4.4.0 object had no relocations. Its ordinary
link reproduced these 12 bytes at the original addresses. Raw Objdiff
against the stock three-symbol reference gave 100% in both directions for
each getter, covering four and two instruction rows respectively. That
comparison used the initial object. The separate two-method source was then
compiled and linked independently. Its fresh raw and linked Objdiff reports
measured 100% on both sides for both getters. Full retail record verification,
the full retail rebuild, and installed retail-free replay reproduced the
same 12 bytes. See the [cohort verification record](../../DECOMP_TASKS.md#cohort-185-local-record-and-validation-recovery).

The existing weak getType remains in custom-skybox-type. The link excluded
the unmatched getMaterial section and the two-byte alignment gap. Neither
the prior getter nor the intervening 20 bytes contributes new progress.
