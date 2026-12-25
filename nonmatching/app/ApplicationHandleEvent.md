# Application::HandleEvent (0x286b80, 476 B): near match

- Flags: calibrated GCC 4.4.0 flags.
- Size: 476/476. The harness reports `non_reloc_diff=54`, with the first difference at +0xfa.
- Cases 3, 4 and 8 match, as does the non-initialised case 9 path. `glf::Event` needs a masked
  accessor (`value & 0xffffff`) to get retail's `ands` and the unsigned switch compare.
- The only difference is where the block holding `hud->isLocked()` goes in case 9:
  - retail puts it right after the `s_isInLoadingAll` true block, before the main-menu chain;
  - the object puts it at the end of the function.
  Instructions inside the blocks are the same; only branch offsets differ.
- Forms tried, all giving the same layout:
  - the minimap condition as a bool local;
  - an inline helper for the minimap condition;
  - a `pause` flag local;
  - `goto` into the pause body;
  - an inverted if/else;
  - nested main-menu checks;
  - int return types for `isActive`, `isLocked` and `isMinimapVisible`;
  - duplicated pause bodies;
  - a `player` local.
- An inline `CHudManager::getInstance()` reloads the HUD pointer, which retail does not, so it is wrong.

2026-12-24: this file compiled once more, unchanged, with the present flags of `tu-application`
(`-finline-limit=72` and `-fstack-protector` among them): 320 bytes, further from retail's 476
than with the calibrated flags.

## Diagnosis, round 21 (2026-12-24, r21-d8): cause known, no source form

The place of the `isLocked()` block depends on one probability. The branch after `isMinimapVisible()` goes to that block with 29%, because of
the call in it. In the simulator every value from 36% to 49.5% gives retail's order exactly, with all other probabilities
unchanged. 39% is what GCC computes when the other edge is also predicted as an early return. That would be the case in a small
function `return visible && !locked;` that GCC inlines only after its profile pass. The simulated frequencies after such an inlining did not give
retail's order, so this is not a proposal.

## Visit r29-w6, 2026-12-25 (no attempt used, total stays at 9)

The note and the retail code were read again. No natural source form is known that gives the branch after
`isMinimapVisible()` 36% to 49.5%. By the predictor table a user `goto` on the "not visible" side would combine to about
49% (0.29 with 0.70), and an early return on that side to 39%. Neither is supported by other code of the unit, so
nothing was compiled.

## Round 30 (r30-w8): one attempt, 10 in total, parked

With the present flags of `tu-application` GCC no longer inlines `rotateTo()`, which explains the 320 bytes. Attempt 10 writes the rotation
code out in cases 3 and 4 instead of calling the helper: 476 of 476 bytes with the unit's own flags, and the same 54 bytes differ as before.
So the unit's flags fit the function. Only the place of the `isLocked()` block is left. An early return in a small helper does not
help: such a helper is inlined early, and the prediction is removed before the caller's own profile pass.

Attempts 11 and 12 (same visit): the minimap condition in an inline helper with separate `return true` and `return false`, and the whole pause condition
(minimap or active player) in such a helper. Both give the bytes of attempt 10. With three different forms and one result the function is parked at 12 attempts.
