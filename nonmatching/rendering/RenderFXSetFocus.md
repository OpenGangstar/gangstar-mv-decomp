# RenderFX::SetFocus(character*, int) research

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
