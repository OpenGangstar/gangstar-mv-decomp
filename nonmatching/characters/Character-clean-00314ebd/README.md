# Character::clean (0x314ebc, 772 B)

Symbol: `_ZN9Character5cleanEv`. Status: nonmatching after 5 attempts (round 14, got-tools-v3.2, standard Miami GOT flags). Census kinds: GLOB_DAT, RELATIVE.

Best (the kept source): 772/772 B, **8 non-relocation diffs**. The only difference is the position of one instruction. In the first `slot98(83, 1.0f, false, 6, 125, 0)` virtual call (+392), retail emits `adds r0, r4, #0` last, after `movs r3, #0` and immediately before `blx ip`. Ours emits it before `movs r1, #83`. The second call (91) matches.

What fixed the rest:
- Load `EventManager::s_eventManager` into a local before forming the receiver pointer (`this + 976`).
- The fields at +1128, +1132, +1136, +1144 and +996 are floats. Their 0.0f constant is a separate pseudo from the integer and bool zeros, which gives retail's r5/r6 register split.
- Zero `turnDirection` member by member in X, Y, Z order. A `vector3d()` assignment stores them in reverse.
- The two 32-byte blocks at +804 and +836 are reset by an inline `reset()` with the store order value8, flag0, scale, flag1, flag2, value4, value12, value20, value24, value28.

No effect on the remaining diff: an inline wrapper for both calls, and passing a `LevelObject*` local to `isCritter` and the first call. This is a sched2 tie-break (instruction order), so the first call's `this` argument probably comes from a different source shape. Untested: a cross-jumped form where the first call appears in both arms of the `isCritter` branch.
