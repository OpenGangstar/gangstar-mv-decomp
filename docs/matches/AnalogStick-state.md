# AnalogStick mode and reset

Status: both functions independently verified with exact complete object and
linked retail bytes; integrated into the coordinator's verification batch. Together the
selected function extents are 26 bytes. Padding outside those extents earns no
credit.

## Provenance and candidate selection

src/game/input/AnalogStickState.cpp adapts WCH revision
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/input/AnalogStick.cpp
and AnalogStick.h. MIT notice is retained in src/game/rendering/WCH-LICENSE.txt.
The selected bodies are the reference's mode assignment and reset operation.
Miami field offsets were established separately from actual retail code.

Main build/cross-game/wch-to-mv.json and wch-to-mv-status.json identify the
same-symbol WCH switchMode at Thumb0x326341,4bytes, and reset at Thumb0x326431,
24bytes as matched game code. Both Miami entries were pending when reserved.
The comparison also associates Miami's6byte switchMode with identical bytes
in Box2D b2RevoluteJoint::SetMotorSpeed(float), so its classification is
conflicting_bytes_and_symbol. That byte collision supplies no provenance,
type, ownership or progress evidence. Only the true AnalogStick source and
Miami symbol/layout/behavior are used here; no Box2D bytes are attributed.

## Actual Miami MCP and ELF evidence

Actual MCP endpoint127.0.0.1:8084 supplied complete metadata, instructions,
memory extents, incoming references, callers/callees and outgoing references
from every instruction for both targets before source reconstruction.
build/analog-state-mcp.json retains all results. Related constructor,
processTouch, processTouchRelease and secondary-base thunk contexts are in
build/analog-state-related.json. ELF symbols/hashes/vtable slots are retained
in build/analog-state-elf.json and actual MCP vtable reads/xrefs in
build/analog-state-vtable.json. Ghidra addresses add0x10000 to retail addresses.
All MCP use was read-only; no Ghidra annotation was changed.

| Selected symbol | Retail Thumb | Complete size | Complete SHA-256 |
|---|---|---:|---|
| _ZN11AnalogStick10switchModeENS_4ModeE |0x2b8401|6|d9648e62bf0d7624f1c2fc17dc4632876e5b7e51024b4c0aa1aba804f653f157|
| _ZN11AnalogStick5resetEv |0x2b8409|20|2323779770188f98ffa0d6e7d9af692cadebab5535dbeaaa32cb72f8158e5780|

switchMode spans retail0x2b8400..0x2b8405: mov r3,#132, store r1 at[this+r3],
return BX LR. Its four direct callsites come from CHudManager::walking(two),
flying and driving. It has no callees and writes a full32bit mode word.
reset spans 0x2b8408..0x2b841b: load flags[this+12], clear only mask 0x2
(bit 1), store flags, then zero words+96,+104,+108,+112 and return BX LR.
There are no direct callers identified by MCP, but the actual primary vtable
contains reset's Thumb pointer at retail0x643088. The124byte _ZTV11AnalogStick
begins0x643060 and contains secondary-base address points; actual MCP confirms
Ghidra0x653088 references0x2c8409 reset+1. Both selected bodies are complete
straight-line code with no literals, strings, global/GOT accesses, helpers,
indirect calls, relocations or jump tables. Neither has hidden arguments.

## Storage and ABI limits

The constructor installs vtable pointers at+0,+4,+8; initializes displacement
at+96, release bytes+100/+101, floating fields+104..+128, mode+132=2 and
stick frame+136. processTouch independently reads mode+132 as a32bit word,
branches on values0/1/other, updates float state through soft-float operations
and sets flag mask0x2 at+12. processTouchRelease clears that flag and zeroes
coordinate floats+108/+112. These instructions support the WCH semantic names
while establishing Miami's changed offsets.

The isolated class view reserves bytes 0..11 and 16..95 as opaque storage, with
observed flags+12, displacement+96, release bytes+100/+101, float fields at
+104/+108/+112, origin/position float words+116..+128 and Mode+132. It does
not model multiple inheritance or emit vtables. These long opaque spans
represent observed field offsets, not recovered complete members, a complete
class layout or proof of the inheritance hierarchy. reset is observed virtually
reachable, while switchMode is directly called. A complete allocation extent,
base class interfaces and shared class definition remain unproved. Combining
this view with other independently defined class views needs ODR review.

Mode0, Mode1, Mode2 and ModeForceWidth are provisional WCH names and values,
not proof of the original Miami enum declaration. Miami separately supports
the full-width mode field and comparisons against 0 and 1. The WCH sentinel
ModeForceWidth=0x7fffffff retains forced 32-bit enum storage; the assignments
preserve the complete incoming word and add no range checks.
The reset float assignments produce positive IEEE754 zero and leave release
bytes, positions, mode and all unselected storage untouched. Four-byte object
alignment and the configured32bit ARM ABI are assumed, consistent with retail.

## Compiler and independent comparisons

One candidate compiled with the configured GCC4.4.0, with no external bindings:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

Ignored build/analog-state-verify.py imports CURRENT main tools through
PYTHONPATH and patches only its own process ROOT/CONFIG to the isolated
worktree and pair. It calls retail_records, verify(retail=elf) and
prepare_targets. The resulting single-unit proposal/config/evidence are
build/analog-state-unit.json, build/analog-state/config.json and evidence.json.
The source object has no relocations. Both instruction modes, full symbol
sizes/hashes and linked addresses were checked against the actual retail ELF.

```
OK _ZN11AnalogStick10switchModeENS_4ModeE: 6 bytes at 0x2b8401 (compiled and linked)
OK _ZN11AnalogStick5resetEv: 20 bytes at 0x2b8409 (compiled and linked)
```

Complete object AND linked switchMode bytes:

```
8423c1507047
```

Complete object AND linked reset bytes:

```
c36802229343c360002303668366c36603677047
```

Object and linked hashes each equal the complete retail hashes in the table.
The linker places the two symbols independently at the exact addresses. The
two-byte interval between selected extents is not part of either credited body.
Objdiff-cli3.8.1 compared independently generated reference
build/analog-state/target/analogstick-state.o against both
base/analogstick-state.o and base/analogstick-state.elf. Both functions report
100.0% in both comparisons. Actual reports are objdiff-object.json and
objdiff-linked.json in that directory. The toolchain run terminated exit0 and
the compiler gate was released immediately. No shared tools, headers,
configuration, registry, commits or pushes were changed by this worker.

The coordinator subsequently integrated the unit and independently rechecked
both symbol hashes against the pinned retail image. Confirmed field and ABI
observations were synchronized as Ghidra disassembly comments through MCP
and read back successfully. Existing comments were preserved; no complete
class, original enum declaration or speculative prototype was installed.
