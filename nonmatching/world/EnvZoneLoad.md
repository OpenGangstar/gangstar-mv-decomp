# EnvZone::Load (nonmatching)

- Symbol: `_ZN7EnvZone4LoadERKN7Structs7EnvZoneE`, retail 0x321360, 300 bytes,
  area world.
- Mode: miami_got_generic_v1 (GOT `_ZN11FileManager5s_mgrE`; PLT `__aeabi_i2f`).
- Best result: size 300/300, diff_bytes=47, non_reloc_diff=20,
  first_non_reloc_diff=0x18.
- Key fixes found:
  - Compare SColor through a type-punned u32 (no union), so the opaque-black
    temporary is built in memory on the stack, as in retail. With a union the
    compare constant-folds.
  - Assign the bounds from a 6-float Box temporary, so all six conversions
    happen before any store.
  - The black constructor stores in b, g, r, a order; `set()` stores in a,
    b, g, r order.
  - colorA is assigned from a constructor temporary, so its fields load with
    ldrb.
- Remaining differences:
  1. Register allocation of the six converted floats. Retail puts the first
     conversion in r7 and stores +48, +52, +56, +60, +44, +64; the compiled
     code uses fp/r9/sl/r8/r7 and stores +56, +52, +48, +44, +64, +60.
  2. colorA: retail loads the alpha with ldr (and r, g, b with ldrb) and
     stores in a, b, g, r order.
