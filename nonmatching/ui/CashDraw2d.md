# Cash::draw2d research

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
