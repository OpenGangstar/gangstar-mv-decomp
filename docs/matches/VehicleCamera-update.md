# VehicleCamera::update research

## Update 2026-12-25: matched (r31-w4)

All 1004 bytes at 0x354220 match in `src/game/core/VehicleCamera.cpp`, unit `tu-vehicle-camera`, with unchanged unit flags. It took 9 attempts
in total, 3 of them in this round:

| Attempt | Form | Differing bytes |
| --- | --- | ---: |
| 7 | body nested in `if (target && target->sceneNode)` | 151, identical to the saved form |
| 8 | the two distance ranges in inline bool helpers | 487 |
| 9 | `if (!hasSceneNode(target)) return;` with `hasSceneNode` as an inline bool helper | 0 |

The body is the saved form (`VehicleCameraUpdate.cpp`) without any other change. The cause was the frequency of the whole body. Retail places
the block that stores the lower distance limit before the `frontDot < 1.0f` test. For that, the block that tests `frontDot > 0.9` must
run fewer than 5000 times in 10000, so that bbro does not start a trace with it in its first round. With the two null checks written
directly in `update` it runs 5281 times. The helper joins them into one bool before the branch prediction runs. That lowers the frequency of
the body from 7041 to about 3898. The part before the distance tests keeps a higher frequency, so `direction` is now used more often
than the reloaded target pointer. It is coloured first and gets r5, the double copy of `frontDot` gets r6:r7, and `velocityDirection`
is spilled instead of `sideDot`.

The helper is inferred from this effect. Its name is not known from retail.

The sections below are the older research. `VehicleCameraUpdateAllocation.cpp` was removed with this
match. `nonmatching/core/VehicleCameraUpdate.cpp` stays, because `cross-game-functions.json` pins it.

Selected `_ZN13VehicleCamera6updateEf`, Thumb0x354221, has a complete1004-byte extent. `nonmatching/core/VehicleCameraUpdate.cpp` preserves the best ordinary standalone source; first candidate compiled/linked but remains nonmatching, with zero code/data/metadata/dependency credit. Source SHA `5aa1094952b07776f9fcbd900088f9b3185b7c1e681916d9f7fef52e6cec47b4` is preserved in candidate1.

Fresh MCP selected memory equals the original pinned ELF. Ghidra again falsely marks fsub nonreturning and its function disassembly stops after27 instructions. Full independent decoding follows original `$t` at0x354220 through976 code/alignment bytes to `$d` at0x3545f0. All425 instruction starts, including the final cold blocks and two alignment NOPs, received fresh read-only MCP xref queries. The remaining28 bytes are the original literal pool: double-0.9,+0.9 and float-1,+1000,-1000. Fullfunction memory, mappings, code and pool are accounted separately. No data bytes are treated as instructions, and no Ghidra annotations were changed.

The selected body has74 static call sites:63 direct and11 computed virtual. Direct calls use five native definitions (Vehicle::getVelDirec204,vector::normalize116,vector::rotateXYBy184,and Camera setters14each) and ten math ARM PLT imports (double/float comparison,conversion,divide,multiply,add,subtract). Each binding has independent retail address/extent/hash plus actual PLT GOT/import proof. Every original helper body needed for ABI was freshly captured; full GetFacing188 and rotateXYBy184 decoding/ref capture supplements their truncated Ghidra views. There are no selected GOT or local-string operations and no effective dynamic relocation over1004 bytes. These are supported default-mode dependencies; helper/data credit is zero and no new context profile is claimed.

Full fresh Vehicle/Camera/VehicleCamera primary tables establish every consumed slot. GetPosition92 occurs five times, GetRight100 once, GetFront104 twice, Camera getFacing20 twice and Vehicle getSpeed140 once. GetPosition/Right/Front/GetFacing return a12-byte value with hidden destinationr0,thisr1; scalar speed returns float bitsr0. Table-prefix declarations through140 include the actual SetPosition/SetRotation/moveTo/getBody/health/death entries rather than invented slots. Return spellings for uncalled entries remain provisional. Native Vehicle::getVelDirec is invoked with the unadjusted target pointer; an opaque member-call view avoids asserting a complete inheritance or Vehicle storage layout. rotateXYBy takes double angle aligned inr2/r3 and the center reference on stack, with the natural unusedr1 gap. This preserves the actual AAPCS and source float-to-double conversion rather than phantom VFP arguments.

The method returns when target or its scene-node16 is null, an extra guard absent from matched WCH. It first preserves position.Z-previousHeight76, then updates position.Z from the target. Speed/acceleration use actual lowercase const getSpeed slot140, not WCH's getter spelling. It takes two virtual getFacing values and dots them against the target's virtual Right and Front results; WCH instead references basis member vectors. It normalizes position minus target position, adjusts distance44 for near-opposite/aligned facing, saves previousSpeed48 and clamps between signed cameraMinDistance944 and cameraSideDistance948. Signed conversion is proven by i2f, independent scalar accesses avoid inventing an aggregate Vehicle subobject. The rear/forward acceleration branches use double0.9 comparisons followed by float +/-1 limits, preserve float division by signed1000, and retain NaN comparison behavior.

Velocity direction3/1 conditionally rotates the normalized direction using speed*1.5f*elapsed and sideDot-dependent sign. Direction is float throughout the angle expression, then promoted to double only for rotateXYBy. The source keeps the pinned WCH algorithmic structure, but all getters/guards/offsets are independently confirmed. The method rebuilds lookOffset52 from Front/lookAhead960, overwrites its Z with lookHeight956, calls setLookAt, records previousHeight, builds backOffset64 from direction*distance, overwrites its Z with positionHeight952, calls setPosition, then restores vertical delta. No assumptions from the previously verified goToSide's negated height are imported; this method's height conversion is positive and its final operation is addition.

Pinned WCH commit69988911f45f44aa0abe5305ed57be7161e1d984 supplies matched VehicleCamera.cpp and per-unit configuration; `wch-source-pins.json` pins all relevant body/header/config Git blobs and SHA values. Miami target fields and table differ from WCH and were not copied by layout. Proposed flags are established GCC4.4 O2/PIC baseline plus xscale/no-strict-aliasing; original Miami compiler version is not claimed. Game-body MIT notice is at `src/game/world/WCH-LICENSE.txt`; altered partial vector interface retains its complete Irrlicht notice. No quaternion source is copied for this method.

Undefined actual derived init is declared before the selected update to isolate class metadata ownership, with real derived getFacing override declared. This is an explicit standalone key-function policy rather than original TU order. Partial class views must not be combined as a whole-program ODR/type-recovery claim. No metadata/helper implementation, absolute function pointer, invented padding or inline assembly is provided. Exact complete original object/roles/allocations and normal1004-byte linking must pass before credit, with separate real raw/linked objdiff reports.

Ignored local evidence under `build/vehicle-camera-update/`: fresh-mcp,independent-full-disassembly,full-extent-refs,related-mcp,related-independent-full-disassembly,related-full-extent-refs,vtables-mcp,plt-mcp,plt-bindings,retail-proof,wch-source-pins,proposed-units JSON. Candidate1 ran once under an explicit coordinator grant and terminated before gate release.

Candidate1 preserves the full1004-byte original object and normal ELF. The current strict validator accepts all63 original canonical REL10 call roles; the11 other static sites are computed calls. OneGLOBAL/default Thumb definition and one nonempty allocated1008-byte section (four trailing `c046c046` alignment bytes outside the1004-byte symbol excluded from credit) are present, with no metadata/helper definitions. Linked comparison fails first at+0xc: stack frame is0xe4 instead of retail0xdc; later offsets differ by8, with reordered live registers/spills and cold-block order. There are159 differing bytes; literal pool values and overall selected size agree. Real raw objdiff86.37037%, normal-linked94.85648%; neither establishes an exact match. `candidate-1/complete-object-proof.json` pins original object/ELF/source, roles, mappings, every difference offset and diagnostic reports. No output is patched.

One concrete uncompiled second hypothesis restores both pinned WCH operand orders `axis.dotProduct(facing)` instead of candidate1's explicit facing.dotProduct(axis). Actual generated multiply order is otherwise the same, but source expression order can alter GCC IR value identities/liveness/allocation. This changes neither flags nor ABI/offsets/control flow and is grounded in the exact known reference body; independent retail comparison is still required, including possible NaN payload distinctions. It is prepared only under `planned-candidate-2-reference-dot-order/`; candidate1 source remains immutable and no second compiler run is authorized yet.

Candidate2 was authorized and compiled once with sourceSHA `13d3884d039d24aabafe29c879321f22a0ccf8bd4cc4e86465f1c34a6e3113de`, unchanged flags. It remains1004 bytes and fails strict full normal-linked comparison at+0xc; it is not an identical output. Original object `79c76051618c188dce75aa16ba088af252f621c4d740f658dd7bd1a43304e841`, normal ELF `63d7d4a05d187cc6ea5b6bbbc286924cd265b08669f155f9f1a398e79575c25d`. All63 original canonical REL10 calls pass; original object has only the selected1004-byte definition and1008-byte allocated section, with4 trailing alignment bytes excluded. Real raw86.27778%/linked94.763885%,167 differing linked bytes, zero credit. Candidate1 remains the best159-byte-difference hypothesis. Both complete original artifacts and independent reports are preserved; `candidate-summary.json` records both attempts. No further compiler run is authorized yet.

Candidate3 source99524a7b1232a551cd45654d5e9255e97572d43c0cefc8b8debb18f4bee09ae3 restores WCH's separate oldZ/oldHeight locals and final subtraction, retaining candidate1 dot order/flags. It was authorized and compiled once, terminates exit1 after normal linking, and remains1004 bytes with all63 canonical REL10 roles validated. Original object7f75460fbf1d1b35a0f6ef1d8aaf61fb63284a83c1ef56ce9a571f88e1df309e; normal ELF9b1b0520294de22950c6ce6ae3f131cb14842b141f392ab406b5d6329430dde4. Real raw81.47454%/linked90.52315%,900 byte differences. This source does NOT hoist the height subtraction; it retains two old float values across calls and performs subtraction near the end. Retail's early subtraction is therefore supported by explicit heightDelta form, and candidate1 remains best. The stack frame still0xe4; the changed first mismatch+0xc is an instruction scheduling/register move, not a smaller frame. Source3 and original outputs are immutable; all tools terminal and compiler gate released.

## Bounded closure and preservation

No GCC GIMPLE/RTL dumps or emitted .s files were retained by the three compile commands; only original object/normal ELF and independently decoded instruction schedules are available. No compiler was launched to invent missing intermediate evidence. Candidate1's +8 frame is explained concretely by spill allocation: retail keeps the converted double frontDot pair inr6/r7 across its comparisons, while candidate1 stores the pair atsp8/sp12; retail spills velocityDirection and keeps sideDot infp, while candidate1 keeps velocityDirection infp and spills sideDot. Both retain the same63 canonical direct-call roles and11 computed-call slots. The first code mismatch at+0xc is subsp228 versus220. Literal28bytes are exact. This identifies a register/spill-schedule difference, not a demonstrated new infrastructure or helper-ABI blocker. It does not establish runtime behavioral equivalence.

Candidate3 rules out replacing explicit early heightDelta with WCH's late oldZ-oldHeight form for this compiler/flags. The prepared fourth hypothesis only changes source predicate order to the integer-first order which candidate1 already generates. Without stronger evidence this is too weak to justify another compile. Work stops after three actual, materially different outcomes, not six exhausted attempts or a three-identical-output claim. Candidate4 remains clearly uncompiled for possible future evidence-driven research. A revisit should establish an independently supported original source/type/alias/lifetime or per-unit compiler setting before additional experiments; no register forcing, synthetic stack members, filler, output patching or random flag sweep is proposed.

Best candidate1 is preserved verbatim after two new status/license comments in `nonmatching/core/VehicleCameraUpdate.cpp`. New canonical Git-LF source hash `ca152923c92510777acab9d631d1bcb5198e9c399345bb20a01aba44c1e87dba` differs from immutable compiled-source hash `5aa1094952b07776f9fcbd900088f9b3185b7c1e681916d9f7fef52e6cec47b4` only because of those comments. Original WCH/Irrlicht notices remain intact; the game license path is explicitly ../../src/game/world/WCH-LICENSE.txt from the new source directory. `build/vehicle-camera-update/nonmatching-proposal.json` contains a separate inactive zero-credit database row, all15 helper pins, flags, full source/object/ELF/selected hashes,159 mismatch offsets and all three actual outcomes. No production unit was added or shared source/config changed.

# Older allocation notes (from nonmatching/core/VehicleCameraUpdateAllocation.md)

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Zero match credit.

Externals:
- `Vehicle::getVelDirec`
- `vector3d<float>::normalize`
- `vector3d<float>::rotateXYBy(double, const vector3d&)`
- `Camera::setPosition` and `Camera::setLookAt`
- PLT: i2f, fmul, fadd, fsub, fdiv, fcmplt, fcmpgt, f2d, dcmplt, dcmpgt

The blocks, calls, constants and branch layout follow retail. The compiled size is 1000
bytes against retail's 1004.

The difference is register and stack allocation of the long-lived locals:
- Retail spills `velocityDirection` to sp+16 and keeps `acceleration` in sl.
- This build keeps `velocityDirection` in fp and spills `acceleration`.
Every block after that point shifts registers.

The other recovered semantics are recorded in the source:
- `distance` (+44) changes with acceleration while the view looks along the vehicle's
  up axis.
- `distance` is clamped to the target's [+944, +948].
- When reversing or driving forward, the camera swings around the vehicle with
  `rotateXYBy(±speed * 1.5 * dt * sign(frontDot))`.

Attempts: 2 here and 3 for `VehicleCameraUpdate.cpp`, so 5 of 6 in total. One remains.
1. if/else on `velocityDirection`. This is the form kept here.
2. `switch (velocityDirection)` with cases BACKWARD and FORWARD. Same allocation:
   `velocityDirection` in fp, with `acceleration` and `frontDot` spilled.

The earlier committed research for this function is in VehicleCameraUpdate.cpp. It is a
separate specimen and is left unchanged.

## Allocation analysis (worker r13-regs, nothing new compiled)

Read from the dumps of `VehicleCameraUpdate.cpp`, the best form. GCC spills the values with the lowest cost
per conflict first:

| Value | Cost | Per conflict | Ours | Retail |
| --- | ---: | ---: | --- | --- |
| `sideDot` | 9,856 | 428 | spilled | fp |
| `elapsed` | 14,688 | 473 | spilled | sp+12 |
| `velocityDirection` | 14,080 | 502 | fp | sp+16 |
| `speed` | 21,120 | 782 | r9 | r9 |
| `frontDot` | 18,640 | 847 | sl | r8 |

Retail needs `velocityDirection` below `sideDot`. Its cost is its definition and first test (7,041 each) plus the
second test (3,521), times 0.8. With 28 conflicts it must drop below about 11,980, but the definition and the first test
alone cost 11,266, so the second test would have to run almost never. The other way is for `sideDot`
to exceed about 11,550, which means that its two uses run about 7,390 times in 10,000 together, not 5,281. That
would need the rotation blocks to be more likely, although retail has both out of line. Retail tests
`velocityDirection == 3`, then `== 1`, and only then `frontDot`. Even switch
probabilities make the `sideDot` uses rarer, so they do not help either. No form that predicts retail was found.

## Second reading of the dumps (worker r18-world, no new attempt)

The unchanged `VehicleCameraUpdate.cpp` was compiled again with dumps. Five of six attempts
remain used.

- The frame is 8 bytes larger because the double copy of `frontDot` is spilled. Retail holds it
  in r6:r7. Here the pointer to `direction` gets r6 and the reloaded target pointer r5, so no
  adjacent pair is free. Retail has them the other way round, which leaves r6:r7 free.
- Both pointers are coloured straight after `this`, the target pointer first. Retail's registers
  suggest that `direction` comes first there.
- Retail places the block that stores the lower distance limit before the `frontDot < 1.0f`
  test. This source places it after the acceleration and rotation tests, so the block
  frequencies probably differ as well.

Next idea: look for a form that changes the block frequencies around the two distance limits.
That could change the block order, the order of the two pointers and the cost of `sideDot`
together. No source form that predicts all three was found, so the last attempt was not used.

## Round 21 (worker r21-d11)

The shared lead about a late-inlined `crossProduct` was checked by reading only. It does not apply directly: update calls
`getFacing` through the vtable (slot 5), and the cross product is in that function. A helper with a branch of its own,
such as a clamp for the two distance limits or a sign helper for `sideDot`, could change the block frequencies in the
same way. No form was worked out. Attempts so far: 5.

Free recheck 2026-12-25 (not counted): `VehicleCameraUpdate.cpp` in today's `tu-vehicle-camera`: 1004/1004 bytes, 151 differing bytes.

## Round 29 (r29-w1, dumps only, no attempt used; attempts so far: 5)

`VehicleCameraUpdate.cpp` rebuilt unchanged: 1004 bytes, 151 different. All tests after the two null checks are floating point or
combined conditions, so GCC gives every one of them 50 percent. With p for the first and q for the second rotation block, retail's choice
(`velocityDirection` spilled, `sideDot` in fp) needs `23 * (3 - p) < 28 * (1 + p + (1 - p) * q)`. With q = 0.5 that is p above 0.73,
although retail has the block out of line. Nested tests or a switch give p = 0.28, which is worse. The frequencies of the rotation blocks
are therefore not the cause. What is left is the number of conflicts: about 33 instead of 28 for `velocityDirection`, or
at most 19 instead of 23 for `sideDot`. Also open is why retail puts the block that stores the lower limit before the
`frontDot < 1.0f` test. No form predicts either, so the last attempt is still unused.

## Round 30 (r30-w6): attempt 6, parked

Attempt 6 is `VehicleCameraUpdate.cpp` with the two rotation conditions in inline bool helpers (`isBackingUp(direction, dot)` and
`isDrivingForward(direction, dot)`): 1004 bytes, 436 different, worse. The helper splits each condition into branches with 28% for the integer test,
so the rotation blocks fall to 986 and 493 and `sideDot` becomes cheaper still. In the saved form the condition stays one value
(`velocityDirection == 3 & frontDot < -0.5f`) and has 50%, which is closer to what retail needs.

The control flow of the saved form was compared with retail block by block. It is the same, except that retail puts the block that stores the
lower limit before the second acceleration block. Attempts so far: 6.
