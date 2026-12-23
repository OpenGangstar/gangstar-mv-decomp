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
