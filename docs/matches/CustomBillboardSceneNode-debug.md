# CustomBillboardSceneNode::debug

Miami Thumb symbol `_ZN24CustomBillboardSceneNode5debugEPN6glitch5video12IVideoDriverE`
at `0x2dba81` matches the full 348-byte selected extent. This includes 344
instruction bytes and the four-byte 300.0f literal. The literal is inside the
symbol. The helper bodies and reference object earn zero separate credit.

The pinned WCH implementation in `src/game/rendering/CustomBillboardSceneNode.cpp`
at commit `69988911f45f44aa0abe5305ed57be7161e1d984` matches 424 bytes at
`0x2f7e51`. It supplies the parent guard, matrix copy, and three axis lines.
The restored vector assignment comes from the same commit's `Vector3.h`.
Miami's draw calls use `GS3DStuff::draw3DLineBuffered`. The WCH version calls
the driver's draw method. The canonical source retains the WCH MIT and
Irrlicht notices.

Fresh Miami Ghidra memory and the retained listing agree with the entire
selected extent. The analyzed code includes 149 instructions, 23 direct
calls, and a computed call. There is an export reference and no modeled
caller. The primary address point is at vtable offset +28. Slot +56 in
both the billboard and base tables resolves to the native
`ISceneNode::getAbsoluteTransformation`, which returns its matrix reference
in r0. The selected body copies 65 matrix bytes and obtains its own
three-float absolute position through the hidden return pointer in r0.
Native setParent corroborates the billboard-parent test at +440. The three
buffered draws pass position and endpoint references and the verified
BGRA color word in r2.

| Probe | Source form | Non-relocation byte differences |
| --- | --- | ---: |
| 1 | WCH-style vector scale and add | 78 |
| 2 | Explicit Y, Z, X arithmetic before XYZ value construction | 14 |
| 3 | Explicit member stores for later endpoints | 30 |
| 4 | Probe 2 with the WCH reference-returning copy assignment | 0 |

All four probes use the same eleven flags and preserve 348 selected bytes,
both mapping markers, 23 named call relocations and the register BLX.
Probe 4 reproduces all 256 bytes outside the direct-call relocation sites.
Agreement with the WCH assignment establishes a matching source form.
Miami's exact original assignment declaration and complete SDK class and
inheritance layouts remain unresolved.

The normal link resolved four Thumb BL calls and 19 Thumb BLX calls to the
verified ARM PLT entries, plus the unchanged register BLX at `0x2dbaa4`.
It matches all 348 retail bytes with no remaining relocation table.
Raw objdiff scored 92.26667% on each side. Linked objdiff scored 100% on
each side. Canonical-source production live-retail and retail-free replay
reproduced the original object and linked ELF hashes in both modes.
An independent audit verified the combined run. Full 123-unit retail
recording and rebuilding passed at 184 functions, 18,432 code bytes and
256 data bytes. All 369 original, linked and reference containers reproduce
exactly, and the report SHA-256 is
`a15fee557e8ef97876d83b6689a6441c9cceea16b1326bec992c16773b7de579`.
The 208-row regression passed all 592 required ARM tests, and repository and
generated-progress checks passed. Clean-clone and publication evidence are
recorded with the integrating pull request.

The canonical C++ intentionally retains its exact verified LF compiler input, including one blank line at EOF. Its recorded source hash and Git blob include that line.
