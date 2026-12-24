# Widgets::Tutorial::OnEvent (0x3625c8, 596 B)

Symbol `_ZN7Widgets8Tutorial7OnEventERN8RenderFX5EventE`. Status:
nonmatching, parked after 6 source attempts (budget used) (legacy-b, pool round 10).
Flags: base GOT flags plus `-fstack-protector`. Strings are named file-scope
arrays (one `.rodata` section each) for got-tools-v3 local_rodata.

Best (this source): 596/596 bytes, non_reloc_diff 286, mostly bl/blx
encoding noise. Control flow, strings and field offsets all agree.

Miami vs WCH: the case-5 scroll gate is `contentHeight(+0x28) >
visibleHeight(+0x20) && cursorPressed(+0x24)`. `get_world_matrix` returns a
reference, and only the y row is used.

Remaining differences:
1. Retail loads m[1][0..2] together right after `get_world_matrix`
   (m[1][1] and m[1][2] are kept in r8/r9) and computes
   `fmul(p.x, m10)`, `fmul(p.y, m11)`, `fadd(m12, sum)`. Ours sinks each
   load to its use, with `fmul(m11, p.y)` and `fadd(sum, m12)`. Tried: a
   matrix reference, a matrix copy, `p * m` operand order, and explicit
   scalar locals.
2. Case 4 and the first-grab path: retail allocates the shared constants
   36/1 (and scrollPosition) to r2/r3, and ours to r3/r2.

## Attempts 5 and 6 (6-attempt budget now used)

Attempt 5 (`WidgetsTutorialOnEvent.cpp`, the best by non_reloc_diff) uses
the matrix-load form that made Widgets::About::OnEvent EXACT: a matrix copy
`const gameswf::matrix matrix = ...get_world_matrix()`, then
`const float x = event.position.x, y = ...; const gameswf::point input(x, y);`
with a `point` constructor, and the plain gameswf `transform` body. The
stores into `input` stop TER sinking the loads, so all matrix and event
loads are hoisted as in retail. Result: 596/596, non_reloc_diff 18. The only
remaining differences are the r2/r3 swaps (item 2 above).

Attempt 6 (`WidgetsTutorialOnEvent-case-order.cpp`) puts the switch cases
in source order 6, 5, 4, 1. All r2/r3 swaps are gone. The one remaining
difference is the final `fadd` operand order: retail is
`fadd(m[1][2], sum)`, ours is `fadd(sum, m[1][2])`. Combine the two, for
example with another case order or with `m[1][2] + (...)` in transform.
This is the next step if the budget is raised.

## Diagnosis (r21-d10, 2026-12-24); no new attempt

Both remaining differences come from the case order.

- The r2/r3 swaps of attempt 5 are reload registers, handed out in turn in source block order. Case 5 must
  come before cases 1 and 4, and case 4 before case 1. Case 6 uses none.
- The final addition is ordered by SSA version. `m[1][2]` reuses the name released last by ccp1. That is the
  `listener` copy of case 6 if case 6 comes after case 5 (attempt 5, as in retail), otherwise `&point`.

The order 5, 6, 4, 1 satisfies both. Full text: rollout/r21/proposals/0x3625c8.md of the worker pool.
