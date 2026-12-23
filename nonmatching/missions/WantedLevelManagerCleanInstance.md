# WantedLevelManager::CleanInstance research

Symbol `_ZN18WantedLevelManager13CleanInstanceEv`, Thumb address `0x2c9e5d`,
36 bytes, mode `miami_got_generic_v1`.

Retail behaviour:

- loads the GOT slot of `_ZN18WantedLevelManager4sWlmE` once into r4;
- if the instance is non-null, calls its virtual deleting destructor
  (vtable +4);
- stores 0 through r4.

The frame is `push {r4, lr}`.

## Attempts (3 of 6)

| # | Form | Result |
|---|---|---|
| A1 | `delete sWlm; sWlm = 0;` | 40 B |
| A2 | `template SafeDelete(T*&)` helper | identical to A1 |
| A3 | local `WantedLevelManager** instance = &sWlm` | identical to A1 |

## Remaining diff

All three forms push r4–r6. They also reload the GOT slot (`ldr r3, [r4, r5]`)
after the call instead of keeping the slot address live in a callee-saved
register.

The matched `StoryManager::tearDown` retail code does reload the slot after
the call. The difference is likely that here the destructor is virtual or
the code was inlined from a header.

## Next hypothesis

- CleanInstance is a header inline function that takes the singleton
  reference as a parameter.
- Or `sWlm` is declared with a different linkage in the retail TU, such as a
  class static defined in the same file, so GCC treats the address as
  invariant.

## Attempt count: 3 (limit 6)

A1 to A3 all compile to the same 40 bytes.

## Diagnosis, round 20 (2026-12-24, r20-regs2): cause found, nothing compiled

**Attempts are still 3 of 6, so this function can be tried without the user's extra attempt.**

**Cause.** Forms A1 to A3 store zero in every case. Retail does not: `beq.n` at +0x0e goes to the `pop`
at +0x1a and skips the store, so the store belongs to the `if`. It is then in the same extended block as
the load of the GOT slot, and CSE keeps the slot in r4. With the store after the join GCC loads the slot
again, which gives the 40 bytes. `StoryManager::tearDown` has the unconditional store, which is why it
reloads.

**Evidence.** The exact `Lock::clean` (0x3232f8) and `AnimationManager::deleteInstance` (0x330268) are
written with the store inside the `if`. `Lock::clean` has the slot in a saved register, a `beq` over the
store and no second load. Virtual or non-virtual destructors make no difference to that.

**Proposed form (not compiled), in `src/game/characters/WantedLevelManager.cpp`,** which already declares
the function and has the deleting destructor at vtable +4:

    void WantedLevelManager::CleanInstance()
    {
        if (sWlm) {
            delete sWlm;
            sWlm = 0;
        }
    }

The class view needs `static WantedLevelManager* sWlm;`. **Prediction.** Equal at 36 bytes, every
difference covered. Confidence about 95%.
