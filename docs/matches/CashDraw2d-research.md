# Cash::draw2d research

Update 2026-12-25 (round 29, r29-w3): matched, 208 of 208 bytes, in `src/game/ui/Cash.cpp` (unit `tu-cash`). Eleven
attempts in total, five in this round. The draw2d thunk (0x2b9df0) and the vtable are now emitted by this unit as well and are
listed under `extra_definitions`; the thunk is still counted in the legacy unit `cash-draw2d-thunk`.

- Attempt 7 (two instructions differ in kind, one in its register): the guard is stored in a `bool` before it is tested, so that
  the flag test has no heuristic and stays at 50 percent. The icon drawing is one member function `drawIcon` for both sides, with the side
  as a constant argument. With two callers GCC expands it only after its branch estimates, so at that time each arm is a block that
  starts with a call.
- Attempt 8 (one register differs): the width is negated in its own statement and then added. GCC 4.4 keeps the
  negation as `x + 1 + -(right - left)`, and combine turns this into `left - right`, as in retail.
- Attempt 9 (204 bytes): the arm of the right-aligned amount comes first, and both arms share the final `resetAlpha` call, which block
  reordering duplicates. With this order reload takes its scratch registers in retail's order. A `!left` on a `bool` is
  computed with `eors`, though.
- Attempt 10 (204 bytes): the same with the member tested directly, identical code.
- Attempt 11 (exact): the alignment member is a one-byte enum, compared with its zero value. The unit has short enums, so
  the member still takes one byte and the other functions keep their bytes.

The retail vtable shows that `HudElement::getTouchRegion` is not const. The declaration in `Cash.cpp` is corrected.

Inactive source for `_ZNK4Cash6draw2dEv` (0x2b9e05, 208 bytes). No credit.

## Build

- Generic GOT mode, with `-fno-short-enums`.
- The GOT slot at 0x2844 is `Player::s_player`.

## Fields

| Offset | Field |
|---|---|
| +12 | flags (bit 0) |
| +44 | ASprite |
| +88 | cash |
| +104 | icon frame |
| +108 | x |
| +112 | y |
| +116 | alignedLeft (bool) |

## Miami behaviour

- Drawing is wrapped in HudElement::setAlpha / resetAlpha.
- The icon is painted once.
- Frame width is `GetFrameBoundingRect(f)[1] - GetFrameBoundingRect(f)[0]`, with the two calls in that order.

## Attempts (6)

Kept source (attempt 6, explicit `resetAlpha` and `return` in the left branch): 208 bytes, the same size as retail, and non_reloc_diff is 114. Block layout is the remaining problem:

- Retail falls through into the right-aligned path and moves the left-aligned path out of line.
- Retail's early exits branch forward to the shared epilogue.
- Ours puts a separate epilogue copy after the early exits and places the left path first.

| # | Variant | Result |
|---|---|---|
| 1 | Original | 212 bytes: `x + 1` was kept live across the calls |
| 2 | `const frameWidth` temporary | fixed the arithmetic (204 bytes) |
| 3 | WCH split-if form | identical code |
| 4 | `!left` first | eors bool materialisation |
| 5 | `left == false` | identical code |
| 6 | Duplicated `resetAlpha` | — |

## Round 21 diagnosis (r21-d9), no proposal

The kept form was recompiled unchanged (208 bytes, 114 differ). The block reordering simulator reproduces its layout and shows what retail's needs:

- the exit of the flag test may have at most about 50% (now 61%: call heuristic 71%, early return 39%);
- the left-aligned arm may have at most about 39% (now 71%, because only the right-aligned arm starts with a call).

Two source shapes would do this. A `bool` that holds the whole guard gives the flag test 50%. If the icon drawing of the
left arm sits in an inline helper that only the late inliner takes, that arm is one block with a call that returns early, and gets 39%. Neither is supported by
other evidence, and both are needed at once. Attempts: 6.

Free recheck 2026-12-25 (not counted): CashDraw2d.cpp in today's tu-cash: 208/208, 114 differing bytes.
