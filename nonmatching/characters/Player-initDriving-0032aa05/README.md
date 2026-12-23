# Player::initDriving(bool): nonmatching (GOT row)

- Target: `_ZN6Player11initDrivingEb`, Miami Thumb 0x32aa05, 320 bytes.
- Mode: `miami_got_generic_v1`. The GOT global is `CHudManager::s_hudManager`.
- Source: `PlayerInitDriving.cpp`, adapted from WCH `PlayerTest.cpp:1976`.
- Layout: Player = PlayerInterface (vptr, slots 33/34) + Character at +4. Player fields are at 0x704, 0x710, 0x715 and 0x79c.
- Flags: Miami Thumb set plus `-fno-rtti`.

## Status

The `--measure` result is `obj_size=320` against `retail_size=320`, with `non_reloc_diff=55`. Remaining differences:

1. Cold-block order:
   - Retail: stopAiming, aimState=4, HUD activateScreen, then the `drivenVehicle == 0` branch.
   - Compiled: the `drivenVehicle == 0` branch is placed before activateScreen.
2. Minor scheduling of `adds r0, r7` in the playAnimation call setup.

## Attempts (pool round 2026-12-15, worker audio)

1. WCH early-return structure, which had the Player field base off by 4.
2. Corrected the layout.
3. `if (drivenVehicle) {...} else {...}`.
4. `__builtin_expect` on the stateFlags 0x10000 test. This gave the hot path as in retail.
5. `__builtin_expect(!isInCinematic(), 0)` around activateScreen. This is the current best.
6. `isInCinematic() == false` without expect. This regressed.

## Next hypothesis

Retail gives the activateScreen block a higher frequency than the `drivenVehicle == 0` branch, but still under 50%. Look for a weaker predictor than `__builtin_expect` (1%) for the cinematic test, or one that lowers the null-vehicle branch further.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Two differences remain, with separate causes.

1. `adds r0, r7, #0` before the call of slot 98. In a snippet with unrelated types, a virtual call returning `void`
   puts the r0 copy early, and one returning `bool` puts it after `movs r3, #0`, as in retail. The type of the last
   parameter has no effect. The saved form declares the slot as `void`; `Player.cpp` has
   `virtual bool setAnimation2(int, float, bool, int, int, AnimationEndCallback)`.
2. Cold block order. The simulation gives retail's order when the `activateScreen` edge has 20% to 29%, the null
   vehicle edge 6.7%, and the exit edge of the flag test at most 50%. The hints of the saved form give 0.04%, and the
   plain test in the saved structure gives 39%: the block after it jumps to the return, which adds the early return
   predictor. When that block is the last one in the source, only the call predictor is left (29%). A snippet shows
   both cases. West Coast Hustle also has the null vehicle case first. The flag test through `hasFlag`, which
   `Player.cpp` has, should give the exit edge about 38%.

Proposed form, with the class view of `Player.cpp`:

```cpp
void Player::initDriving(bool value)
{
    lowerWeapon(true);
    if (coverRange == 1)
        coverRange = 4;
    if (isCovered())
        leaveCover();
    unknown715 = value;
    if (ScriptManager::getInstance()->isInCinematic() && value)
        return;
    setNextAnimation(-1, 1, false, 6);
    _SetTarget(0, true);
    delockTarget();
    if (!moveTarget) {
        aiSetVehicle(stealVehicle);
        aiSetIntention(2);
        moveTarget = stealVehicle;
        justStoleCar(moveTarget);
        if (!ScriptManager::getInstance()->isInCinematic()) {
            CameraManager::getInstance()->goBehind(moveTarget);
            CHudManager::s_hudManager->deactivateScreen();
        }
    } else if (!hasFlag(0x10000)) {
        if (!ScriptManager::getInstance()->isInCinematic())
            CHudManager::s_hudManager->activateScreen();
        setAnimation2(83, 1.0f, false, 6, 125, 0);
        justStoleCar(stealVehicle);
        stopStealingVehicle();
    }
}
```

`isCovered` and `leaveCover` must be the calls through the first vtable (slots 34 and 33), as in the saved form.

Prediction: covers both differences. Confidence: about 65%. The simulation does not model the renumbering of blocks
that the swapped branches cause.
