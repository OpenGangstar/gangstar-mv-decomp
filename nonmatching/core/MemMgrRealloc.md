# MemMgr::Realloc

Miami `_ZN6MemMgr7ReallocEPvjPKci`, 180-byte Thumb function at 0x28111c (GOT-free).
`MemMgrRealloc.cpp` is the whole MemMgr reconstruction. Its `MemMgr::Alloc`
(0x28109c) is EXACT in unit `mem-mgr-alloc` (src/game/core/MemMgrAlloc.cpp).

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
-fno-strict-aliasing`. The externals are `mspace_realloc`, `realloc` and
`malloc_usable_size`, which are local dlmalloc functions in the retail library.

Best result: 174 bytes against retail's 180. Measure gives 100 non-relocation
bytes different, with the first difference at 0x1e.

Six source attempts all produced the same code:
1. A ternary for `oldSize`.
2. An if/else for `oldSize`, with an unsigned `delta`.
3. An inline `UsableSize` helper, with `(size - oldSize) + usedBytes`.
4. An `int delta`.
5. `int oldSize = 0; if (pointer) ...`.
6. `if (!pointer) oldSize = 0; else ...`.

Remaining difference:
- GCC sets the zero `oldSize` in r9 before the null test. Retail instead places
  a separate block at the end of the function (`movs r3,#0; mov r9,r3; b join`).
- At the join, retail computes `size - oldSize` first and then adds `usedBytes`.
  GCC reassociates the expression to `usedBytes + size - oldSize`.
- The bodies after the join, including the duplicated `realloc` tail, are
  otherwise structurally the same.

Next hypothesis: the size lookup and the counter update may have come from a
separate statistics helper that is not inlined until late, or from a macro
whose shape stops if-conversion of the zero path.

## Diagnosis r21-d22 (saved form recompiled unchanged; still 6 attempts)

GCC reassociates the unsigned sums, so `size - oldSize` is not computed once and reused as in retail. A signed `delta` is not
reassociated. The complete text to compile is in the coordinator's proposal for 0x28111c (confidence high). It has not been compiled.
