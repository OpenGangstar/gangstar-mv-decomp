# MenuFX::SetMenu and MenuFX::PopMenu

Update 2026-12-25 (round 29, r29-w3): both matched in `src/game/rendering/menufx.cpp` (unit `tu-menufx`). Ten attempts
each, four of them in this round. PopMenu's steps are in `MenuFXPopMenu-research.md`.

SetMenu (`_ZN6MenuFX7SetMenuEPKcb`, 712 of 712 bytes):

- Attempt 7 (712 bytes, 212 differing): the three queries with an inlined release are one method (`operator->`), as the
  round 21 proposal says. With Update and PopMenu in the same file, this method has enough callers, so GCC expands it
  only after its branch estimates. Every copy then keeps the 39 percent of its own function.
- Attempt 8 (135 differing): the first bit 8 test as a plain `inputBehavior & 8`; the second query as a separate method
  with one caller. The latter gave retail's position of the dead-proxy block for a wrong reason.
- Attempt 9 (135 differing): plain bit test for the second one too, with the shared query. All that was left was the
  order of the capacity test and the size store in the inlined `resize`.
- Attempt 10 (exact): `array::resize` tests `new_size == 0` first and allocates in the `else if`. With 50 percent on both
  sides, connecting traces of equal length takes the first successor edge. The order of the two edges follows from how
  the condition is written.

The bit 1 test keeps the comparison `(flags & 1) == 1` here, while PopMenu needs the plain test.

Source: [MenuFXSetMenuPopMenu.cpp](MenuFXSetMenuPopMenu.cpp), a fragment for the `tu-menufx` unit. The control
flow starts from West Coast Hustle's menufx.cpp; the bit 8 enabled-flag handling is Miami's.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN6MenuFX7SetMenuEPKcb` | 0x3b521c | 712 | 704 B, `non_reloc_diff=415` (`tryunit --measure`) |
| `_ZN6MenuFX7PopMenuEv` | 0x3b55d8 | 936 | 930 B, `non_reloc_diff=748` (`tryunit --measure`) |

Six attempts of 6, each compiling both functions. The operations, the call order and the choice of which
`weak_ptr` queries are called, partly expanded or fully expanded follow retail. In the last form the dead-proxy
blocks lie in the middle and repeat the next flag test, as in retail. Open: the order of some of these blocks, and
the first `PlayAnim` block of PopMenu, which retail puts out of line.

What the attempts showed:

- Bits 1 and 8 need `(flags & f) == f`, which moves the guarded blocks out of line. Bit 0x40 needs `!(flags & 0x40)`.
- The `m_enabled` stores need a query whose result has another class type than `m_ptr`. Only then does GCC keep
  the separate `movs r3, #0` that retail has.
- The probability of the dead-proxy branch depends on what the proxy release looks like when GCC predicts branches,
  which is after the early inliner and before the main one. If the release is still a call there, "call" (29%) and
  "early return" (61%) combine to 39%, which gives retail's placement. If it is already expanded, the branch gets 61%
  and the block stays in line (form 5: 696 and 910 B). `__builtin_expect` sends it to the end (forms 1 to 4).
- The early inliner expands `set_ref` unless the unit's code would grow. With three different callers it grows,
  so `set_ref` stays a call until the main inliner.
- The likely original classes (`check_proxy`, and a class-body `smart_ptr_proxy::operator=`) let GCC choose the
  expansions itself. They gave 700 and 876 B, a different mix, and also broke RenderFX::SetTexture.

Next step (needs a higher attempt limit): repeat form 6 with the `operator delete` that tests its pointer, now in the
unit. It keeps the call of `free_internal` in line, as retail does in every expanded release here. See
`nonmatching/ui/MenuFXUpdateFragment.md`: in `GetStateHandler` that change alone also moved the dead-proxy
block in line, which retail does not do there, so check the hint for the `alive` test as well. After that, the block order around `SetContext` and the first `PlayAnim`.

## Round 21 (r21-d15): form 6 measured again in the present unit

The bodies are unchanged; only the unit around them has changed (the pointer test in `weak_proxy::operator delete`,
out-of-line `smart_ptr_proxy::operator=`, the inline `set_ref`). Attempts stay at 6.
The fragment's `set_ref` is now part of the unit, `get_ptr_reset` is the unit's `get_ptr` and `get_ptr_set`,
`operator->` and `get_ptr_inline_as` still have to be added.

- SetMenu: 700 of 712 bytes. The instructions inside the blocks agree up to register numbers of the shared parts;
  what is left is the block order and the branch forms and copied blocks that follow from it.
- PopMenu: 912 of 936 bytes, not compared in detail.

SetMenu, block order: retail puts the dead-proxy block of the `SetContext` query right after the `push_back` reserve
call, and that of the `m_visible` store later. Here it is the other way round. The estimates are now 29% for
`SetContext` and 39% for `m_visible`. In the simulator retail's position needs about 39 to 50% for `SetContext` and 29%
for `m_visible`. The simulator does not reproduce this function completely, so this is a trend and not a proof.

The cause is how the early-return estimate is inherited. If a query is inlined early several times in one function,
only the last copy keeps it: 39% there, 29% in the copies before it. If it is inlined late, every copy has 39%. This
was measured on neutral snippets. So the three expanded queries of SetMenu (`next->firstCharacter->is(2)`, the
`m_visible` store, `SetContext`) are probably one and the same method, with `SetContext` as the last copy. Form 6 uses
`operator->` for the first two and `get_ptr_set()` for the third.

Next step if more attempts are allowed: `get_ptr_set()` for all three. Two positions stay unexplained: the
`current->Hide()` block, which retail puts near the end, and the reserve call of `resize`. For that reason there is no
proposal.

Free recheck 2026-12-25 (not counted): MenuFXSetMenuPopMenu.cpp in today's tu-menufx: SetMenu 696/712, 535 differing bytes.

Free recheck 2026-12-25 (not counted): MenuFXSetMenuPopMenu.cpp in today's tu-menufx: PopMenu 920/936, 746 differing bytes.
