# MenuState::OnEvent research

Inactive source for `_ZN9MenuState7OnEventERN8RenderFX5EventE` (0x35c08d, 236 bytes). No credit.

## Build and layout

- Generic GOT mode (`miami_got_generic_v1`).
- One GOTOFF string: "btn" at 0x5c3a74.
- MenuState fields: menu RenderFX* at +4, widgetIds at +92, count at +96.
- MenuManager widget table: widgets at +0x1e8, count at +0x1ec.

## Attempts (6)

Kept source (attempt 5): WCH's in-loop consumed check folded into the loop condition, `index < count && !event.consumed`. Size and layout then match. The only difference is 2 bytes in the loop latch: retail `cmp r4, r9; blt` (index, count), ours `cmp r9, r4; bgt`.

| # | Variant | Result |
|---|---|---|
| 1 | WCH loop with an early return on consumed | 252 bytes; the OnEvent call block is tail-duplicated |
| 2 | `break` form | 248 bytes |
| 3 | If/assign widget lookup | same as attempt 1 |
| 4 | `\|\|` range test | same as attempt 1 |
| 5 | Consumed test in the loop condition (kept source) | 2 bytes off, as above |
| 6 | Source operand swap `count > index` | no change |

## Next hypothesis

Make `count` a non-const local, or use a `while` loop with the index increment in a different position.
