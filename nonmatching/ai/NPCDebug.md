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
