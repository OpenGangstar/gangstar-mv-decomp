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
