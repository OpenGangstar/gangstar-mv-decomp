# AnimationManager::getCombatAnimList

Update 2026-12-25 (round 29, r29-w3): matched, 164 of 164 bytes, in `src/game/characters/AnimationManager.cpp` (unit
`tu-animation-manager`). Eight attempts in total, two in this round.

- Each stance has its own `switchAnimations` call. The factor 692 and the GOT slot are then shared along both paths, and
  the two calls are merged only after register allocation.
- With `if (!alternate) ... else ...` both sides get 50 percent, and the factor 692 has the lowest spill priority (1818)
  and goes to sl. Retail has the weapon there, so the side with the stances must be more frequent.
- The alternate case is an early return. That gives 39 against 61 percent, the weapon becomes the first spill candidate
  (1844), and all registers follow. The more frequent side is also placed first, as in retail.

- Symbol: `_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon` 0x32fedc, 164 B.
- Declarations: the round-10 version of src/game/characters/AnimationManagerLoad.cpp,
  plus Character (68 placeholder virtuals, then the slot at byte 0x110),
  `animationSet` +0x2c, `combatAnimationSet` +0x2e0, `combatStance` +0x588, and
  Weapon set indices at +0x2c/+0x30/+0x34. Alternate list index 15.

## Result

The logic matches retail, but the register allocation differs.
- Ternary index, alternate branch written first: 172 B, 127 diffs.
- Same with a hoisted `target` reference: 172 B, 119 diffs.
- `if (!alt)` written first with an explicit if/else on the stance: 168 B, 97 diffs.
  It keeps the GOT slot address across calls as retail does, but holds 692 in
  sl, not r5.
- `if (!alt)` written first with a ternary index: 168 B, 103 diffs.

Retail tail-merges the two stance cases into one multiply-and-call, and keeps
the weapon in sl, the target in r8 and 692 in r5.

## TU retry (tu-animation-manager, char-mission)

Compiled inside the merged AnimationManager.cpp TU, with `switchAnimations` defined in the
same file (it stays a call) and Character given 68 placeholder virtuals before the slot at 0x110.
- Hoisted `target` with a ternary index (the form above): 168 B, non_reloc_diff 103.
- A `Data::AnimationSet*&` reference to `s_animationSet` per branch: identical bytes.
- Inline `*getAnimationSet(i)`: not inlined, so 124 B with calls.
Ours keeps the character in r5 and the GOT base in r4, and reloads the GOT slot before each
call. Retail keeps the slot address in r6 (r4 on the alternate path) and 692 in r5.

Free recheck 2026-12-25 (not counted): `AnimationManagerGetCombatAnimList.cpp` in today's `tu-animation-manager`: 168/164 bytes, 103 differing bytes.
