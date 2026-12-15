# AIController::update (nonmatching)

- Symbol: `_ZN12AIController6updateEi`
- Address 0x2c8240, retail size 782 (0x30e). No WCH counterpart.
- Flags: standard Thumb set (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
  -mtune=xscale -fno-strict-aliasing).
- Externals: `_ZN12AIController8Decision3popEv`, `_ZN12AIController8Decision3topEv`,
  `_ZN12AIController8Decision4pushEPK8Behavior`,
  `_ZNK8Behavior12resolveChildEPK11LevelObjecti`,
  `_ZNK8Behavior5Child15applyTransitionEP11LevelObject`, and `memcpy` (PLT, with
  plt_got from the shared plt.json cache). The Decision struct copy lowers to memcpy.

## Current source result
Compiled size 782 = retail. First diff at +0x12: `mov sb, r1` instead of
`mov fp, r1` (elapsed register). Diff ratio is about 378/379 instructions with
register/scheduling differences. The rest of the control flow is aligned:
- The loop head keeps curDepth in a register in retail (`ldr r0, [r4, r5]`,
  with r5=0x17c, r6=0x184, r7=92).
- The compiled version loads curDepth into r2 before setting up the constants.

## Attempts (5 used)
1. First draft. Compiled size was 792. The decision when level==0 was wrong
   (descend must stay 1).
2. Fixed descend semantics with `goto unwind` when resolveChild returns null.
   Size 782, first diff at +0x12. This is the current source.
3. Swapped the copy/non-copy branch order. Output identical to attempt 2.
4. `next = 0; if (canEnter) next = behavior; while (next && curDepth < 2)`.
   Elapsed then went to fp, which matches retail, but the size grew to 800.
5. Attempt 4 with the `if (!next) break` restored. Size still differed.

## Next hypothesis (1 attempt left)
Start from attempt 4, which got fp right, and reduce the duplicated loop tests.
Try a `do { ... } while (next && curDepth < 2)` after an explicit entry guard.
Alternatively, cache curDepth in a local that is re-stored, so that GCC keeps it
in r0 across the back-edge.
