# SceneNodeManager::crc near match

Miami Thumb 0x2b3815, 56 bytes. It calls PLT `strlen` (0x27e490, GOT slot 0x673bd0) and indexes the CRC table at SceneNodeManager +36. Adapted from WCH SceneNodeManager.cpp:79.

Flags: -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing (GCC 4.4.0).

| Attempt | Form | Result |
| --- | --- | --- |
| C1 | WCH unsigned index do-while | 56 bytes. Indexed `ldrb [r4, r3]` with 6 saved registers, unlike retail's pointer walk |
| C2 | `do { ... } while (++name != end)` | 56 bytes. this/name registers swapped (r5/r4), compare `cmp r6, r4` |
| C3 | signed `for (int i ...)` | indexed form again |
| C4 | `for (end = name + length; name != end; ++name)` | 60 bytes, extra empty-loop guard |
| C5 (kept) | `result = 0; if (length > 0) { do-while over unsigned char* }` | 56 bytes, first diff at +0x14 |
| C6 | `end` hoisted before the length test, `*text++` | the length moves out of r0, so it differs from +0xc |

C5 remaining diff: retail keeps `end` in r6 and 255 in r0 (`adds r6, r5, r0` / `movs r0, #255` / `cmp r5, r6`). C5 puts `end` in r0 and 255 in r6 (`adds r0, r5, r0` / `movs r6, #255` / `cmp r0, r5`). All other instructions match.

Next hypothesis: test other lifetimes for the length and end temporaries, for example an unsigned length compared through a cast, or a while loop with the increment at the end of the body. The goal is to keep `end` out of the strlen result register.
