# RenderFX::SetFocus(character*, int) research


## Update 2026-12-25 (r30-w6): matched

`RenderFX::SetFocus(character*, int)` is in `src/game/rendering/menufx.cpp` and is byte-equal (356 bytes); the whole
unit is exact. It took attempts 13 to 17, 17 in total.

| # | Change against attempt 11 | Size | Differing bytes |
| --- | --- | ---: | ---: |
| 13 | the first condition in `const bool notify` | 356 | 14, same code as 11 |
| 14 | the focus-out part in a static helper with early returns | 360 | 245, registers as in 11 and the body goes to the end |
| 15 | `sprite = castToSprite(previous)`, then `if (sprite && sprite->m_enabled)` | 360 | 221, registers right, block order wrong |
| 16 | `isInputEnabled() && castToSprite(previous) && previous->m_enabled` | 356 | 25, registers and block order right |
| 17 | `isInputEnabled() && isSprite(previous) && previous->m_enabled` | 356 | 0 |

Cause: IRA pushes the allocno with the smallest cost per conflict first. `index` had 37200 and `previous` 37024 with the same
number of conflicts, so 176 units (22 of frequency) decided the swap. The inline helper `isSprite` (null test and class
test in one bool) joins the null path before the class test. Jump threading then removes the join but leaves the event
block with frequency 1123 instead of 785, `previous` gets 38112 and is coloured first. The cast in attempt 16 has the
same effect, but it leaves the enabled test out of line until block reordering, so reload cannot reuse r1.

The match also confirms the `c_str()` form `if (m_all_ones != -1) return local; return heap;` for this unit: all other
functions stay equal with it. The text below is the earlier history.

Inactive source for `_ZN8RenderFX8SetFocusEPN7gameswf9characterEi`
(0x3b3b1d, 356 bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md
flags plus `-fstack-protector`. No credit. Adapted from WCH menufx.cpp.

## Miami facts
- The focused smart_ptr is at RenderFX+104+40*index (controller block at +88).
- Input flags are at +248; bit 0x40 gates both the focus-out and the focus-in
  notifications. The listener is at +252, and `CanHandleEvent` is vtable +8.
- Event payload +28 is zeroed in Miami.
- Strings: "focus_out" at 0x5c8158, "focus_in" at 0x5c81a4.

## Attempts (6)
1. Flag test added to both WCH conditions: 360 bytes, non_reloc_diff 238.
2. **Kept:** `__builtin_expect(cond, 1)` on both whole conditions: 356 = 356,
   non_reloc_diff 250. The size is right, but the block layout and register
   assignment still differ.
3. Saved `inputDisabled` local: 360.
4. `!__builtin_expect(flags & 0x40, 0)`: 360.
5. `__builtin_expect(!(flags & 0x40), 1)`: 360.
6. Expect on the first condition only: 360.

Retail falls through the whole focus-out block; flags!=0, previous==0, !is
and !enabled all branch forward. GCC here lays the focus-in path first.

## Round 21 (r21-d15): the block order in numbers

Only the saved form was compiled again (356/356); attempts stay at 6.
The instructions of each block agree; the block order differs and the
register changes come with it. The block-order simulator reproduces the
saved order, so the branch estimates that give retail's order can be searched:

- The heap arm of the first `c_str()` test stays in line and that of the
  second is cold. With equal estimates on both tests this needs a heap arm of
  about 34 to 44%; 28% (the test alone) gave no hit in 60,000 samples.
  The unit's own `c_str()` (`if (size != -1) return local; return heap;`) has
  37.8% when it is the only one in a function, because the early-return
  estimate then joins the size test; if it is inlined early several times,
  copies before the last have only 28%. This was measured on neutral accessor snippets. A helper that fills
  the event, called for both notifications and inlined after branch prediction,
  would therefore give 37.8% in both places. That is the best lead here.
- Both `!(flags & 0x40)` tests need about 61% or more for the notify arm (50%
  without a hint), and the `enabled` test about 50% (29% now without a hint,
  because the arm contains calls).
- With natural estimates everywhere (no `__builtin_expect`) the simulator puts
  the focus-out body at the end, so removing the hints is not enough.

The 61% on both flag tests looks like the early-return estimate of a helper
with several callers. No complete source form follows from this yet, so there
is no proposal.

Free recheck 2026-12-25 (not counted): RenderFXSetFocus.cpp in today's tu-menufx: 356/356, 250 differing bytes.

## Round 29 (r29-w3, 2026-12-25): attempts 7 to 12

All in today's `src/game/rendering/menufx.cpp`, without `__builtin_expect`. Best form: attempt 11,
`RenderFXSetFocus-attempt11.patch`, 356/356, 13 instructions differ, only by one swap: `index` is in r8 and `previous` in sl,
retail has them the other way round. Block order, reloads and store order are retail's.

7. Both conditions plain, the first one nested: 360. `!(flags & 0x40) && character` has no side effects and becomes one `&`
   condition with 29% or 61%. In the second one the reassociation pass puts `character != 0` first (rank 5 against 3).
8. A getter `isInputEnabled()` in both conditions: 352. The first condition is now right: it becomes a 0/1 value, jump
   threading leaves the event block with 785 against 2606 for the block after the name test, so the heap arm stays in line.
   The second heap arm is in line too, retail has it at the end.
9. The second condition as two early returns: 352, block order right.
10. `event.character` stored after `event.type`: 352, store order right in both blocks.
11. `c_str()` as `if (m_all_ones != -1) return local; return heap;`: 356. The heap arm keeps a label, so the reload does not reuse
    r1. This changed the accessor of the whole unit; the other functions were not compared.
12. The first condition in a member `bool canLoseFocus(previous) const`: same code as 11. It is expanded early.

What remains, in numbers: IRA gives `previous` the priority 37024 / 11 = 3365 and `index` 37200 / 10 = 3720. Retail needs `previous` first.
A reference costs 8 times its frequency divided by 10. If the test of attempt 12 is expanded late, its early returns have 61%,
the blocks up to the event run at about 5481, 4926, 3005 and 1500 to 1833, and `previous` gets about 4000. The simulator keeps
retail's order with these values. Next: a form of `canLoseFocus` that the early inliner leaves alone (explicit
`return false` statements, or a second caller), then a check of the whole unit with the changed `c_str()`.

Attempts: 12 in total, 6 in this round.
