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

## Attempts 1 to 6 (pool round 2026-12-15, worker audio): all produce the same layout

1. Early `return` in the `!model || !(flags & 1)` branch.
2. `if (model && flags & 1) { if (isCurrent) return; ...anim... } else { reload }`.
3. The same as attempt 2, with `if (!isCurrent) { ... }` instead of an early return.
4. The bit test written as `static_cast<int>(flags << 31) < 0`.
5. The whole body nested under `if (hasAmmo)`, with no early returns.
6. `if (model && flags) { if (isCurrent) return; } else { reload; return; }` followed by the animation path at top level. This is the kept source.

## Next hypothesis

The layout is insensitive to the shape of the `if`. The retail probabilities may come from something these views lack, such as a noreturn or cold attribute on an inline helper, or a loop or `switch` construct. Another option is that the condition is a non-inlined-looking inline member (for example `hasReloadAnimation()`) that returns `bool` through a temporary. Check other Miami functions that test `model->flags & 1` for the source idiom.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Two differences remain, with separate causes.

1. Block order. The simulation gives retail's complete order when the flag test has 50% instead of 39% and the
   pointer test 85%. The inline `isVisible()` accessor gives those numbers: it returns
   `sceneNode && (sceneNode->flags & 1)`, and the profile of `NPC::onEvent` shows 85% and 50% for it. `Character.cpp`
   has this accessor and `Character::setOnFire`, which is exact, uses it. No recorded attempt used an accessor.
2. `adds r0, r4, #0` before the call of slot 98. In a snippet with unrelated types, a virtual call returning `bool`
   instead of `void` moves the r0 copy to retail's position. The saved form declares the slot as `void`; the selected
   units declare `bool setAnimation2(int, float, bool, int, int, AnimationEndCallback)`.

Proposed change to the saved form: declare slot 98 as in item 2, add the accessor, and use both.

```cpp
    bool isVisible() const { return model && (model->flags & 1); }

void Character::reloadWeaponImmediately()
{
    if (!getWeapon()->hasAmmo(getWeaponInfos()))
        return;

    if (isVisible()) {
        if (animator.isCurrentMainAnimation(121))
            return;
    } else {
        getWeapon()->reload(getWeaponInfos());
        getWeapon()->playReloadSound(this);
        return;
    }

    if (getWeapon() && getWeapon()->isGrenade()) {
        getWeapon()->reload(getWeaponInfos());
        if (getWeapon()->getWeaponType() == 12)
            getWeapon()->reloadGrenade(getWeaponInfos());
        else
            getWeapon()->reloadMolotov(getWeaponInfos());
        lastCombatTime = Application::GetInstance()->device->timer->getTime();
    }

    if (AnimationManager::getInstance()->getAnimation(*reinterpret_cast<const Data::AnimationSet*>(&animator), 121) > 0) {
        coverRequested = true;
        setAnimation2(121, 1.0f, false, 6, 125, 0);
        getWeapon()->playReloadSound(this);
        if (isMeleeBlocked())
            coverPending = true;
    }
}
```

Prediction: covers both differences; the other changed lines are branch distances and literal offsets. Confidence:
about 75%.

## Attempt 7, round 19: not exact (376 of 392 bytes)

The user allowed one extra attempt. It was compiled in `src/game/characters/Character.cpp` with tryunit; the source and
config change is `attempt-7.patch`, made on commit 23ebe982. The tree does not contain it.

The diagnosis above is confirmed. The block order and the `adds r0, r4, #0` before slot 98 are now as in retail. One
difference is left, and it comes from how the form was carried over, not from the proposal:

- The proposal reads the time directly, `Application::GetInstance()->device->timer->getTime()`. The compiled form used
  the unit's helper `Character::currentTime()` instead.
- GCC did not inline that helper here. At +0xe8 the object has `bl Character::currentTime`, where retail has the call of
  `Application::GetInstance` and the inline timer read. That is 16 bytes less; only branch distances and literal
  offsets change with it.
- The extra caller also pushed the helper out of line in `Character::meleeKick`, which then no longer matched (500 of
  516 bytes). The other 251 functions that could be compared at object level stayed the same.

Next form, not compiled: `attempt-7.patch` with the store written as the proposal had it. In this unit that is
`lastCombatTime = Application::GetInstance()->device__f50->timer->getTime();`. It should cover the rest of the function
and leave `meleeKick` alone. It needs a new approval, because seven forms have been compiled.
