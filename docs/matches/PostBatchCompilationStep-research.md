# PostBatchCompilationStep (0x296140, 172 B): research record

Update 2026-12-25: matched in `src/game/rendering/GS3DStuff.cpp` (round 29, 4 attempts, 10 in total).

What was missing:
- The loop condition is `it != map.end()` with STLport's iterator, whose `operator!=` is written as `!(*this == other)`. With a plain
  pointer comparison GCC copies the loop header and rematerializes the address of the map for every test; with the negated form the
  loop header stays shared, the address stays in one register (sl) and the prologue gets shorter.
- Both lookups come first (`sourceIndex` as a value, `targetIndex` as a reference that is read after the second call), then the two
  segments.
- `_Rb_tree::_M_lower_bound` has its STLport body in the unit. Its instance for `std::string` is inlined into
  `map<string, unsigned int>::operator[]`, which makes the clone at 0x29608c exact too (180 bytes, a local extra in the config). The
  instances for `const char*` stay outside (`extern template`).

# Earlier notes (the source files and patches they name were removed)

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
