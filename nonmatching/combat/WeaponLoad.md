# Weapon::Load(const Structs::Weapon&) (0x2c74bc, 564 B) - nonmatching (register allocation)

miami_got_generic_v1 candidate. The size matches (564 B). There are 29 non-relocation byte
differences:

- r6 and r7 are swapped throughout. Retail keeps `name` in r6 and uses r7 for the device and for
  the timeline controller. We do the opposite.
- In the CustomAlloc argument setup, `movs r2, #87` and `adds r1, r6, r1` are scheduled in the
  opposite order.

The control flow, constants and field order all match:
- the attach to the scene manager root at the top;
- `sinf(cone * DEGTORAD * 0.5f)`;
- the divisor reused from the just-stored field;
- `clipSize`, `unknown64`, then `clip`;
- the isDouble block without `__builtin_expect`;
- misc-2's `empty()` + `size()` animator walk;
- the rocket, grenade and molotov reload chain.

Forms tried:
1. The first form, from WCH.
2. Field-order fixes.
3. Without `__builtin_expect`. The layout then matches.
4. A direct `CustomAlloc` call in place of the placement `new[]`.
5. `device` declared before `name`.

Forms 3 to 5 give identical bytes.
