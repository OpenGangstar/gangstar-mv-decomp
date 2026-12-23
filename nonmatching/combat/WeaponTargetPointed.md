# Weapon::getTargetPointedByWeapon (nonmatching)

- Symbol: `_ZN6Weapon24getTargetPointedByWeaponEP9Character`
- Address 0x2c5b4c, retail size 238. No WCH counterpart.
- Flags: standard Thumb set.
- Externals: CameraManager getInstance/getPosition/getLookAt,
  `_ZN6glitch4core8vector3dIfE9normalizeEv`, Weapon::getRange, LevelObject::TestRay,
  and PLT `__aeabi_fsub`/`__aeabi_fmul`/`__aeabi_i2f`.
- WeaponTargetPointed.cpp in this folder is the whole unit source. Its
  `debug` function matches EXACT and lives in
  src/game/combat/WeaponTargetingDebug.cpp.

## Current source result
Size 238 = retail, and every instruction is identical. Only the block order
of the final null checks differs:
- Retail falls through into `shape->body(+0x0c)->userData(+0x90)->owner` and
  places `return 0` after the epilogue.
- GCC instead places the owner load after the epilogue, which gives the first
  diff at +0xce.

## Attempts (4)
1. `if (shape && shape->body->userData) return ...; return 0;`
2. A `target` local assigned inside nested ifs.
3. Early `return 0` for each null check.
4. Nested ifs with the return inside and `return 0` at the end.

All four produced identical bytes.

## Next hypothesis
The retail branch prediction treats the hit as likely. Try different pointer
types for the user data (`void*` plus a cast), or a helper that returns the
owner.

## 2026-12-23: Weapon.cpp TU merge (misc-2)

In the merged `src/game/combat/Weapon.cpp` view the body matches except the
tail: retail falls through into the hit path (`shape->body->userData->owner`)
and branches out to `movs r0, #0`, while GCC 4.4 puts the miss path first
(17-line diff). The ray uses `static_cast<float>(getRange()) * direction`
with a free `operator*(T, const vector3d&)` (retail passes the scalar first
to `__aeabi_fmul`); TestRay gets `(start, ray, false, true, false, &hitPoint,
&hitNormal, &shape, 0)`. Six return forms gave the same 17 lines: the `&&`
early return, `!shape || !userData` return 0, nested ifs with a userData
local, a ternary, and a result variable initialised before and after the
ray. Stopped by the six-attempt rule.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Remaining difference: retail falls through into the owner load and puts `return 0` after the epilogue.

Cause: the "null return" predictor. The function returns a PHI with a constant null argument, so GCC gives paths to
that null 10%. The profile dump shows it on the first test: pointer 85%, null return 10%, combined 38.6%. All recorded
forms return such a PHI.

In a snippet with unrelated types the predictor disappears when the result is held in a variable of another pointer
type and converted at the return. A base-to-derived `static_cast` is enough. `Player::getTargetInSniperScope`, which
is exact, declares this function as returning `Character*`, and `Weapon::shoot` reads the same user data into a
`LevelObject*`.

Proposed change (return type `Character*`, rest of the body as saved):

```cpp
    LevelObject* object = shape && shape->body->userData ? shape->body->userData->owner : 0;
    return static_cast<Character*>(object);
```

`Character` must be a complete class derived from `LevelObject` at offset 0, as in `Weapon.cpp`; there the user data
is a `LevelObject**`, so the load is `*shape->body->userData`.

Prediction: both tests get about 90%, and the simulation then gives retail's order. This covers every difference.
Confidence: about 80%.
