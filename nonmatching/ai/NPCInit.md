# NPC::init (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN3NPC4initEv` | 0x326424 | 332 | [NPCInit.patch](NPCInit.patch) |

`NPCInit.patch` applies to `src/game/ai/NPC.cpp` as of the commit that adds it. Compiled with the
flags of unit `tu-npc`, the object has the retail size and 4 differing bytes outside relocated
fields. All other selections of the unit still match at object level. Zero match credit.

The only difference is one swap at +0xfe, in the stores after the second animation:

| Offset | Retail | GCC here |
| --- | --- | --- |
| +0xfe | `mov r2, r8` (GOT base) | `ldr r6, =0x6fc` |
| +0x100 | `ldr r6, =0x6fc` | `mov r2, r8` |

What form 7 fixed: the call at vtable +0x188 is `setAnimation2`, which returns `bool`. With that
return type the function pointer loads before `adds r0, r5, #0`, as in retail.

Attempts: 7 (6 by misc-2, plus the one extra form that the user allowed). The limit is used up.

1. to 6. (misc-2) `void setAnimation`; an integer speed; swapped `+0x584` and `+0x6fc` stores; an
   explicit `IEventReceiver` cast; a zero local; a loop over both animations. The best had two
   scheduling swaps.
7. This file: `bool setAnimation2`, and `EventManager::attach` returning `bool` as in our
   `EventManager.cpp`. One swap is left.

Shape facts that hold: the loop needs `int i` with an `(unsigned int)i < nodes.size()` compare, and
the flag test needs `(flags4 & 1u) || (flags4 & 128u)`.

Untested idea: `state &= 0xffe0ffff` clears the five bits 16 to 20, so `state` may be a union or
struct with a 5-bit field there. Writing it that way could change the priority of the 0x6fc
literal, which both `state` accesses share.
