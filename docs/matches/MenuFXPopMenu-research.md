# MenuFX::PopMenu research

Update 2026-12-25 (round 29, r29-w3): matched. `_ZN6MenuFX7PopMenuEv`, 0x3b55d8, 936 of 936 bytes, in
`src/game/rendering/menufx.cpp` (unit `tu-menufx`). Ten attempts in total, four in this round. The earlier history is
in the shared note, `MenuFXSetMenuPopMenu-research.md`.

- Attempt 7 (916 bytes): all expanded queries with the inlined release are one method, `operator->`.
- Attempt 8 (932 bytes, 176 differing): bit 8 as the plain test `inputBehavior & 8`. The comparison `(flags & 8) == 8`
  adds the estimate of a comparison with a constant (28 percent) to that of a guarded call (29 percent), which gives
  13.7 percent. The plain test keeps 29 percent. Block reordering then handles the block one round earlier.
- Attempt 9 (936 bytes, 53 differing): the same for bit 1.
- Attempt 10 (exact): the query for the sprite's enabled flag is the shared `operator->` with a cast around it, instead
  of a third copy of the expanded body. This swaps two registers.

`array::resize` is written with `if (new_size == 0) {} else if (...)`. PopMenu does not need this, but SetMenu does.
