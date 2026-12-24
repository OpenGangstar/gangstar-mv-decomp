# NPC::debug (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN3NPC5debugEPN6glitch5video12IVideoDriverE` | 0x325a90 | 696 | [NPCDebug.cpp](NPCDebug.cpp) |

Compiled inside `src/game/ai/NPC.cpp` with the flags of unit `tu-npc`. The object has the retail
size, the retail frame (0xbc) with every stack slot in place, and the same instructions, calls and
literals. Only the register allocation differs, as one consistent renaming:

| Value | Retail | GCC here |
| --- | --- | --- |
| `driver` | r8 | fp |
| zero / white byte, `&front`, end Y | sl | r8 |
| `isDead()` result, spilled addresses, end Z | sb | sl |
| `edge.Y`, the 0x644 offset | fp | sb |
| `&center`, `&color` (shared slot) | r6 | r7 |
| other low-register temporaries of the guard part | r7 | r6 |

Zero match credit.

What the retail frame proves: the guard-zone part and the view-cone part are sibling scopes
(`color` reuses the slot of `center`, `position` that of `edge`), and the rotation is a temporary
copy, not a named variable (its slot is shared with nothing).

Forms tried (6):

1. One scope: 752 B, frame 0xd4.
2. Two sibling scopes, named quaternion: 700 B, frame 0xb4.
3. Quaternion temporary (this file): 696 B, register renaming only.
4. `side` and `otherSide` each built from the expressions: 784 B.
5. `__builtin_expect` marking the guard branch cold: 704 B.
6. The two parts as always-inline member helpers: same register allocation as form 3.

## Diagnosis r20-regs1: unexplained, one more difference

An unmodified copy of `NPC.cpp` with this body was recompiled with allocator dumps. The table above omits one
difference that is not a renaming: at +0x200 retail stores the spilled product (`str r0, [sp, #12]`) before it loads
`front.Y` (`ldr r1, [r2, #4]`); GCC here does it the other way round.

`driver` is spread over the whole function with only two uses, so its priority (640) is lower than that of the
values in the drawing blocks (718 to 933) and it receives the last high register. A simulator of the allocator
reproduces the saved form's allocation of r4 to fp. In it, a colder guard part (frequency 1000 to 1450
instead of 3900) moves `driver` to r8 and most values to retail's registers. No combination of block
frequencies tried gave all of them: at best three values of
the guard part stay wrong. Together with the +0x200 order this points to a source difference
inside the guard part, probably where `end` is computed. That form is not known, so there is no proposal.

Free recheck 2026-12-25 (not counted): `nonmatching/ai/NPCDebug.cpp` in today's `tu-npc`: 696/696, 68 differing bytes.
