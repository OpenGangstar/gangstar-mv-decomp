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
