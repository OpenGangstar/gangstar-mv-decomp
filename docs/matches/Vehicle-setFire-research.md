# Vehicle::_setFire (`_ZN7Vehicle8_setFireEi`, 0x34fc48, 792 B)

## Update 2026-12-25: matched (attempt 10, r29-w6)

`src/game/vehicles/Vehicle.cpp`, unit `tu-vehicle`, 792 bytes at 0x34fc48. Four attempts of round 29, each of which removed one cause:

| Attempt | Change | Result |
|---|---|---|
| 7 | types of the unit; the sound starts through the inline `play3D(288, GetPosition(), true, true, 0)`; `skidPlaying` test first | 796 bytes; separate stack slots as in retail, but in reverse order |
| 8 | `if (!skidPlaying)` arm first; the health ratio written twice instead of stored in the condition | 792 bytes, only the block order differs |
| 9 | `if (!skidPlaying && !explosionFlag) ... else if (skidPlaying)` | 269 bytes, block of `setSourcePos` in place |
| 10 | the two stop sequences written out as in `Vehicle::Update`, not in an inline helper | exact |

- Stack slots: the result of `GetPosition()` passed straight to a reference parameter is a compiler temporary. Temporaries belong to no
  lexical block, so they never share a slot. A named local in a nested block does.
- Loop test: the assignment inside the condition made a bool temporary. Its released SSA name went to the copied loop test and turned the operands around.
- `setSourcePos` had 178 of 880, just above the 20% limit of the second round of `bb-reorder.c`. The `&&` form lowers it to 152.
- An inline helper with `if (timeline) {...}` gets its own profile with the early-return heuristic (78.3% taken). Written out, the same
  test has 69.8%. That moved the body from 180 to 160, below the limit of 176, which decides which block follows the ratio test.

The members keep the unit's names `skidHandle` and `skidPlaying`; here they hold the handle and state of sound 288.

The history below is unchanged.

Status: nonmatching after 6 attempts (round 9, worker audio). GOT generic mode (got-tools-v2).
Census kinds: PLT and RELATIVE-named (`PhysicAttributes::MATERIAL_TYPE_WATER`).

Best (the kept source): 792/792 B, 308 non-reloc diffs. Control flow, calls and constants match.

What the function does:
- An unused water-contact scan, kept by GCC because the loop is `i <= count`.
- If a fire node exists: start the fire node animation; play the looping fire sound 288 (`SoundManager::playEx` with `forcePlay` set), or update its source position if it is already playing; then start the smoke node animation.
- With no fire node: show smoke when 0 < health/maxHealth < 0.3; otherwise stop both animations and stop the sound.
- Below 30% health, swap the damaged texture once. This uses the same material code as Vehicle::repair.

Remaining differences:
1. **Block placement:** retail places the `setSourcePos` block after the sound-stop block. Ours places it straight after the epilogue, which shifts every out-of-line block.
2. **Stack slots:** retail gives the two `GetPosition()` results separate slots (sp+0x18 and sp+0x24) and keeps the material at sp+0x3c. Ours shares one slot (sp+0x1c) and puts the material at sp+0x28.
3. **Water-loop compare:** with the `if (!fireSoundPlaying)` form the compare emits `cmp r0, r3; bge`; retail emits `cmp r3, r0; ble`. The earlier `if (fireSoundPlaying)` form matched this compare, but cost 2 B elsewhere (the 0x1c9 offset came from the literal pool instead of the `adds` pair).

Tried:
- `if (!fireNode)` ordering: identical output.
- Moving the material swap into an inline helper: identical output.
- Computing the smoke ratio inside the condition: required, so retail loads health only when the smoke node is non-null.

Free recheck 2026-12-25 (not counted): `VehicleSetFire.cpp` in today's `Vehicle.cpp`: 792/792, 308 differing bytes.
