# NPC::debug

## Update 2026-12-25: matched (r30-w5, attempts 9 and 10)

EXACT in `tu-npc` (696 bytes). Two changes to form 3:

9. `const Vector3& front = GetFront();` instead of a named object. This gives retail's store of the spilled product before the load of
   `front.Y` at +0x200. The registers stay renamed as in the table below.
10. In addition an object of the whole function with an empty destructor (`DebugScope`). Exact.

Cause of the renaming: the guard part had a frequency of 3898, because its test has the call heuristic (29%) and the early return
heuristic together (39%). The allocator simulation of form 9 gives all of retail's registers when the first block of the guard part has 725
and the rest between about 2800 and 3400. 2900 is the call heuristic alone. The early return heuristic applies because the false edge
leads to a block that calls the base class and returns. An inlined empty destructor leaves a label on ARM, so the call and the return are
separate blocks when branches are predicted, and the heuristic does not apply.

What is proved is only that something separates the call from the return. That it was an object with an empty destructor, for
example a debug or profiling scope that does nothing in this build, is an inference, and the name is invented.

The text below is the history before the match. The saved source it names was removed.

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

## Round 29 (r29-w8): 2 attempts, attempts so far: 8

| # | Form | Size | Result |
| --- | --- | --- | --- |
| 7 | the three guard conditions in a local `const bool` | 696 | same bytes as form 3 |
| 8 | `if (gDebugGuard && guardRadius > 0.0f) { if (!isDead()) { ... } }` | 720 | blocks of the attack-range part move to the end, registers further away |

In form 3 the `&&` with the call to `isDead` already gives a PHI, so form 7 changes nothing. The guard part has the frequency of the test of this
PHI, 3900. Form 8 has no PHI and gives the guard part 927. The value that puts `driver` in r8 in the allocator simulation, 1000 to 1450, is between
these two, and even there three values of the guard part were wrong. So the frequency alone is not the cause. The next thing to look
for is still the +0x200 store order, that is, how `end` is computed.
