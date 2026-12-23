# RenderFX::UpdateInput (nonmatching)

Source: [RenderFXUpdateInput.cpp](RenderFXUpdateInput.cpp), a fragment for the `tu-menufx` unit. The logic starts
from West Coast Hustle's menufx.cpp; Miami also skips the click animation while input behavior bit 0x40 is set.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN8RenderFX11UpdateInputEii` | 0x3b3cf4 | 840 | 840 B, `non_reloc_diff=423` (`tryunit --measure`) |

Six attempts, so the limit is reached. The control flow, the block order and nearly all registers equal retail.
Three differences remain, and the first shifts the code after it by a few bytes:

- The loop preheader sets the four pointers before the four distances; retail sets the distances first.
- The stack slots of `weightX` and `weightY` are swapped (12 and 16; retail 16 and 12).
- `originY` is loaded one instruction early, before the store of `originX`.

What the attempts showed:

- Early returns everywhere change the register priorities: `this`, `buttons` and `index` move to the stack (808 B).
  Nested `if` blocks give retail's registers.
- The weights must be conditional expressions. Assigning them with `if` swaps the operands of both products.
- The focus tests must be nested `if`s that return. `(buttons & 2) && down` tests the pointer first.
- The loop bound must use the inline `size()` getter; `m_size` swaps the compare.
- An early return for the consumed event, or declaring `weightY` first, gives identical bytes.
- West Coast Hustle's distance/character pair struct for left and right swaps more comparisons and slots.
