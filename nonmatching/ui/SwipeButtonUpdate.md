# SwipeButton::update research

Inactive source for `_ZN11SwipeButton6updateEd` (0x2bed69, 132 bytes). No credit.
Mode `miami_got_generic_v1`. Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.

Best result: same size, non_reloc_diff 7. The only difference is the operand
order of the first two `__aeabi_fmul` calls (region.x0 and region.y0).
Retail passes the scale factor in r0 and the region coordinate in r1. Ours
passes them the other way round. The x1/y1 calls already match.

## Attempts (5)

1. WCH form plus scale factors: 136 vs 132 bytes (diff 84). The early-out
   epilogue was duplicated and the scale locals were initialised before the
   `Application::GetInstance()` call.
2. `Application*` local first, then the scale locals; source operand order
   changed to `scale * region`: diff 74.
3. `__builtin_expect(flags & 1, 1)`: same size, diff 7 (kept).
4. Mixed operand order (`region * scale` for x0/y0): identical (7).
5. `const float sx = scaleX, sy = scaleY` locals before the region: diff 20,
   because all four calls now have the region first.
