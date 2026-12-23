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
