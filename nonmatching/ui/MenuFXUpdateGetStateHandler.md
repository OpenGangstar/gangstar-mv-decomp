# MenuFX::Update and MenuFX::GetStateHandler (nonmatching)

| Function | Address | Retail | Form 6 | `non_reloc_diff` |
| --- | --- | --- | --- | --- |
| `_ZN6MenuFX6UpdateEib` | 0x3b4af4 | 432 | 436 | 363 |
| `_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE` | 0x3b4ca4 | 202 | 206 | 78 |

Attempts: 6 of 6 each. The source is form 6, a fragment for `src/game/rendering/menufx.cpp` with the unit's classes.

`GetStateHandler` has one difference left. In both releases retail keeps the call of `free_internal` in line after the
count test, and form 6 puts it at the end of the function. The cause is known: when `operator delete` tests its
pointer (`if (pointer) free_internal(pointer, 0);`), the call is no longer directly behind the count test, so the
"call" predictor does not lower that branch. The test itself is removed later. `fscommand_callback_handler`
in the same unit matches with this `operator delete`.

`Update` has the same difference and also:

- the first background loop: retail keeps the dead-proxy block in line;
- registers and frame: retail spills the alive byte at the call of `smart_ptr_proxy::operator=` and has a 12-byte
  frame. It also keeps the offsets 156 and 196 of the pending presses in registers.

Next step (needs a higher attempt limit): form 6 with the `operator delete` that is now in the unit. The same change
applies to SetMenu, PopMenu (`nonmatching/rendering/MenuFXSetMenuPopMenu.md`) and SearchIndex::Init.
