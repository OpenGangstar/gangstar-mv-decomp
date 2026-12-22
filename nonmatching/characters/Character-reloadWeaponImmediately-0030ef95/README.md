# Character::reloadWeaponImmediately() — nonmatching

- Target: `_ZN9Character23reloadWeaponImmediatelyEv`, Miami Thumb 0x30ef95, 392 bytes.
- Source: `CharacterReloadWeaponImmediately.cpp`, reconstructed from Miami retail assembly (no WCH counterpart).
- Flags: the standard Miami GCC 4.4.0 set.
- Externals: the Weapon methods hasAmmo, reload, reloadGrenade, reloadMolotov, playReloadSound, isGrenade and getWeaponType; `CharacterAnimator::isCurrentMainAnimation`; `Application::GetInstance`; `AnimationManager::getInstance`; and `AnimationManager::getAnimation`.

## Status

Compiled size equals retail size (392 bytes). Instruction selection and call sequence match. Only basic-block order differs. Retail lays out the blocks in this order:

1. Entry and the `model && model->flags & 1` test.
2. The `isCurrentMainAnimation(121)` test.
3. The shared epilogue.
4. The no-animation path (`reload` and `playReloadSound`).
5. The animation path.

GCC 4.4 instead places the no-animation path as the fall-through of the `model` / flags test, which flips `bmi`/`bpl` and moves the epilogue. The first byte difference is at +0x2c.

## Attempts (pool round 2026-12-15, worker audio): all produce the same layout

1. Early `return` in the `!model || !(flags & 1)` branch.
2. `if (model && flags & 1) { if (isCurrent) return; ...anim... } else { reload }`.
3. The same as attempt 2, with `if (!isCurrent) { ... }` instead of an early return.
4. The bit test written as `static_cast<int>(flags << 31) < 0`.
5. The whole body nested under `if (hasAmmo)`, with no early returns.
6. `if (model && flags) { if (isCurrent) return; } else { reload; return; }` followed by the animation path at top level. This is the kept source.

## Next hypothesis

The layout is insensitive to the shape of the `if`. The retail probabilities may come from something these views lack, such as a noreturn or cold attribute on an inline helper, or a loop or `switch` construct. Another option is that the condition is a non-inlined-looking inline member (for example `hasReloadAnimation()`) that returns `bool` through a temporary. Check other Miami functions that test `model->flags & 1` for the source idiom.
