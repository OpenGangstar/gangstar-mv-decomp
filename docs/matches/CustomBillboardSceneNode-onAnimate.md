# CustomBillboardSceneNode::onAnimate

The Miami Thumb member at `0x2dbcc5` matches all 614 bytes in the selected
symbol after normal linking. The selected symbol contains 272 Thumb
instructions. The section includes two alignment bytes, `c046`, after
the symbol. Separate data, alignment, dependency, and complete-unit credit
are zero.

Fresh Miami Ghidra memory agrees with the complete retail ELF and retained
instruction listing. Ghidra models only the first 116 bytes and 53
instructions. Its decompiler emits a subroutine-no-return warning at
the first floating-point subtraction. The underlying flow classification
remains unestablished. The Billboard primary address point is table offset
+28, and its +20 slot dispatches to this override. The generic native scene
node child loop dispatches through that slot. This establishes an indirect
call route, with no concrete modeled callers.

The routine checks visibility, updates the billboard orientation using the
camera, and, when a parent exists, follows its absolute position and applies
a signed Z offset. The first native absolute-position call receives hidden
result storage even though the function discards the vector. The camera
and parent calls also pass hidden result storage in r0 and the node receiver
in r1. The camera target getter returns a borrowed vector reference in r0
through slot +264. The setters consume quaternion and position references
through slots +156 and +164. The matrix writes 64 float bytes and separately
clears its cache byte at +64. The animation state uses verified offsets
from the incoming object address. It reads elapsed time again after the
qualified base callback, advances it with unsigned wrap, and resets it when
it strictly exceeds the clip length. Every path writes the current update
time. Full SDK class and inheritance layouts remain unresolved.

The implementation adapts the matched WCH `CustomBillboardSceneNode::OnAnimate`
(uppercase O) at `0x2f800d` in pinned commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. This is a manually reconciled
case-sensitive source lead for Miami's lowercase `onAnimate`. The
704-byte WCH implementation and the vector, matrix, and quaternion
interfaces informed the reconstruction. Miami obtains the parent's
position through native `getAbsolutePosition`, while WCH uses `getPosition`.
WCH's by-value target snapshot corresponds to Miami's early X and Y
loads. Miami also clears the camera-position Z word before the two
subtractions. Miami's original local declarations remain unresolved.
WCH provenance comes from pinned Git blobs and retail ELF. The source
retains the WCH MIT and Irrlicht notices.

| Probe | Source form | Selected bytes | Fixed-offset non-relocation differences |
| --- | --- | ---: | ---: |
| 1 | WCH algorithm with a separately based animation-state view | 590 | 471 |
| 2 | Independently addressed animation fields | 640 | 298 |
| 3 | Named fields based at the incoming object address | 612 | 502 |
| 4 | Probe 3 with target-value capture and the observed camera Z clear | 614 | 0 |

All four probes preserved the 35 direct call roles and three virtual
calls. Probe 3's 502 fixed-offset differences include the displacement
from a two-byte shift. When aligned by instruction and call role, the
differences are confined to the camera setup, and all ten internal branch
targets agree under the alignment. Probe 4 matches all 474 bytes outside
the 35 canonical call relocations.

The default link resolves 12 Thumb BL calls and 23 Thumb BLX calls to
verified ARM PLT entries. The three register BLX opcodes match retail.
The ten typed absolute bindings allocate zero bytes. An independent
reference object carries the full selected extent and the same exterior
alignment, and the linked ELF has no relocation tables. Raw objdiff scored
94.70588% on both sides. Linked objdiff scored 100% on both sides. The
independent audit checked the object, linked image, reference stages, and
211 closing records. Coordinator canonical-source live-retail and retail-free
replay reproduced the original object and linked ELF in both modes. All eight
commands exited zero on their first external attempt; the two compiler runs
retained their internally recovered Cygwin diagnostics. The production proof
has SHA-256 `93a49a7cc624e47d9841bd41fe525ddd0b1954540614dd22a741e9c63c11cd03`;
its independent audit has SHA-256
`8d996f4a9fdfdbec7aefd55169ddc9e82a1fe65ea0a9b20becd333e6573263f4`.
The verified entry comment was synchronized through Miami MCP with complete
byte and metadata readback. The full 124-unit retail record and rebuild
reproduced all 372 compiled, linked and reference containers. All 123 prior
units and 369 prior containers were preserved. Recording completed 859
successful commands with one unchanged external retry; rebuilding completed
the same 859 commands with three unchanged external retries. Raw terminal
streams remain in the local evidence. The resulting report has SHA-256
`3bc7b806d5b99a70a87bedc89f4422aea2dcc71a0e1d25466f3b4b22b92d41ab`
and counts 185 game functions, 19,046 code bytes and 256 stored-data bytes.
All 592 regression tests, the repository check and progress check passed.
Clean-clone and publication gates remain pending.
