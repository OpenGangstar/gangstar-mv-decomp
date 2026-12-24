# PostBatchCompilationStep (0x296140, 172 B), nonmatching

Source: `PostBatchCompilationStep.cpp`, intended as a generic GOT unit
(`miami_got_generic_v1`).
- Global: `g_neonSourceTarget` (GOT slot 0x6752e0, STLport
  `map<string, string>`).
- Callees:
  - `SSegmentExt::AddTarget`;
  - the LOCAL IPA-CP clone
    `_ZNSt3mapISsjSt4lessISsESaISt4pairIKSsjEEEixISsEERjRKT_.clone.13`,
    declared through an asm label as GS3DStuffAddRenderables.cpp does.

Best result (local opcode diff only; the harness was not run): 87
instructions against 79 in retail, with a 44-line diff.
- The loop body, segment arithmetic, inline tree increment and clone calls
  all match in order.
- The intrusive_ptr is passed by invisible reference. It needs a declared
  copy constructor and destructor; without them it is POD and passed in r0.
- Remaining difference: GCC rematerializes the map's GOT address for the
  `it != end()` test on every iteration, keeping the PIC base in r9 and the
  GOT offset in r8. Retail loads the address once into sl. That frees
  registers and gives the shorter prologue
  (`push {r3-r7,lr}; push {r8,sl}`).

Tried, without effect:
- a hoisted `end` local;
- a `NeonMap*` local;
- a `while` loop;
- an inlined helper taking `NeonMap&`;
- `parent->right == node` operand order;
- the flags `-fno-gcse`, `-fno-tree-pre`, `-fno-move-loop-invariants`,
  `-fno-rerun-cse-after-loop`, `-fno-tree-loop-im`, `-fno-ivopts`,
  `-fno-ira-coalesce`, `-fira-algorithm=priority`, `-finline-limit=50`
  and `-fno-schedule-insns2` (some of these made the diff worse).

Free recheck 2026-12-25 (not counted), `PostBatchCompilationStep` (0x296140): `PostBatchCompilationStep.cpp` in today's `tu-gs3dstuff`: 188/172, 145 differing bytes.
