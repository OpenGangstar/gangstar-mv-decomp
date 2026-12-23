# MenuFX::Update and MenuFX::GetStateHandler (nonmatching)

| Function | Address | Retail | Form 6 | `non_reloc_diff` |
| --- | --- | --- | --- | --- |
| `_ZN6MenuFX6UpdateEib` | 0x3b4af4 | 432 | 436 | 363 |
| `_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE` | 0x3b4ca4 | 202 | 206 | 78 |

Attempts: `Update` 6 of 6; `GetStateHandler` 7 (6, plus one extra form that the user allowed). The limit is used up
for both. The source is form 6, a fragment for `src/game/rendering/menufx.cpp` with the unit's classes. It is still the
closest form of both functions.

`GetStateHandler` has one difference left. In both releases retail keeps the call of `free_internal` in line after the
count test, and form 6 puts it at the end of the function. The cause is known: when `operator delete` tests its
pointer (`if (pointer) free_internal(pointer, 0);`), the call is no longer directly behind the count test, so the
"call" predictor does not lower that branch. The test itself is removed later. `fscommand_callback_handler`
in the same unit matches with this `operator delete`.

`Update` has the same difference and also:

- the first background loop: retail keeps the dead-proxy block in line;
- registers and frame: retail spills the alive byte at the call of `smart_ptr_proxy::operator=` and has a 12-byte
  frame. It also keeps the offsets 156 and 196 of the pending presses in registers.

Form 7 of `GetStateHandler` was form 6 with the `operator delete` that is now in the unit: 180 B against 202, with
`non_reloc_diff` 104. The other functions of the unit stayed equal at object level. The change fixed what it was meant
to fix: both calls of `free_internal` stay in line after the count test. It also changed the test of the alive byte.
GCC now keeps the whole dead-proxy block in line and branches around it (`bne`), and it no longer copies the
first `alive` test to the end of the inner loop. Retail branches to the block (`beq`) and has that copy, which
accounts for the 22 missing bytes.

Next step for `GetStateHandler` (not compiled; needs a higher attempt limit): form 7 with
`__builtin_expect(!m_proxy.m_ptr->alive, 0)` in `get_ptr_set`. `get_ptr_inline` in the unit combines that hint with the
same `operator delete`, and `fscommand_callback_handler` matches with it.

Next step for `Update` (needs a higher attempt limit): the same two changes to form 6. They may also
apply to SetMenu, PopMenu (`nonmatching/rendering/MenuFXSetMenuPopMenu.md`) and SearchIndex::Init.
