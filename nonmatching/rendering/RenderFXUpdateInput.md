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

## Round 21 (r21-d15): the unchanged form in the present unit

The saved body was measured again in the current `menufx.cpp`, unchanged. Attempts stay at 6. It is 840 of 840 bytes and
now has every instruction of retail at its place except these:

- the slots of `weightX` and `weightY` (12 and 16 here, 16 and 12 in retail);
- the slots of `leftDistance` and `rightDistance` (20 and 24 here, 24 and 20 in retail);
- the order of the zero and distance stores before the loop, and of the zero stores on the empty-list path;
- three instructions at +0xc8, where retail moves `buttons` to r0 and stores `originX` before it loads `originY`.

The preheader stores are emitted in the reverse order of the PHI nodes at the loop head. Here the PHI order is up, down,
left, right, upDistance, downDistance, rightDistance, leftDistance. Retail's stores mean: right, down, up, left,
leftDistance, downDistance, upDistance, rightDistance. The last PHI also gets slot 20 in both cases, so the second and
third points have one cause. GCC inserts PHI nodes in the order of a hash table keyed by the declaration number. That
order mostly follows the declarations in the function, but it can also change with unrelated declarations earlier in
the unit. This was seen on a neutral snippet, where 20 extra declarations moved one PHI from last to first.

Next step if more attempts are allowed: declare the variables in retail's order above. The two weights and the load of
`originY` stay unexplained, so there is no proposal.

Free recheck 2026-12-25 (not counted): RenderFXUpdateInput.cpp in today's tu-menufx: 840/840, 423 differing bytes.
