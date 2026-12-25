# Player::InstantLeaveVehicle (0x329d80, 376 B): research record

## Update 2026-12-25: matched (round 29, attempt 7)

The up vector is now `const Vector3& up = Vector3(0.0f, 0.0f, 1.0f);` instead of a named local, the form of the exact
sister `Character::teleportToNearestTriangle`. Nothing else changed. GCC no longer proves that the vector and
`rotation` do not overlap, so the stores of rotation.Y and rotation.Z get more dependents than `mov r8, r3` in sched2 and
go first. The side effect on rotation.X that the diagnosis below expected did not appear.

The body was then moved into `src/game/characters/Player.cpp` on the shared class views; the bytes stayed the same.
`resetDriving`, `leaveVehicle` and `onLeaveVehicle` of the old source are the slots of `stopDrive`,
`aiSetVehicle` and `finishedStopDriving`.

# Earlier notes (the source file they name was removed)

- Symbol: `_ZN6Player19InstantLeaveVehicleEv`, Thumb 0x329d81.
- Mode: `miami_got_generic_v1`. Globals (base 0x673b88):
  - `_ZN6Player8s_playerE` at +0x2844
  - `_ZN16PhysicAttributes22MATERIAL_TYPE_SIDEWALKE` at +0x1b2c (unsigned short)
  - Calls `__aeabi_fsub` through the PLT.
- Flags: usual Thumb set (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-exceptions -fno-unwind-tables
  -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`).
- Attempts: 6 (legacy-b, Round 8); budget exhausted.

## Result

Size matches (376/376) with non_reloc_diff 5. The only remaining difference is
the position of one `mov r8, r3` that saves `&rotation` (sp+32):

- retail: `add r3,sp,#32; str r5,[r3,#4]; str r5,[r3,#8]; mov r8,r3`
- ours: `add r3,sp,#32; mov r8,r3; str ...; str ...`

The bl/blx difference at +0x11a is the PLT relocation and is not a real
difference.

Required for this shape:
- `&static_cast<Character&>(*s_player)`, so there is no null-checked base
  adjustment.
- An inline matrix accessor that returns the up vector through a 3-argument
  ctor, which gives retail's `[32],[36],[40]` load/store order.
- `player->m_physics` loaded before `getBoundingBox()`.
- The vec3 type has a user copy ctor.

These changed nothing: a 4-argument quaternion ctor, float-literal
initialisers, and a named `direction` local. Declaring `up` before the
quaternion makes it worse.

## Next hypothesis

Retail glitch's `quaternion` default ctor may be defined differently (for
example a `set(0,0,0,1)` call in the body). Try the real
`glitch::core::quaternion` header form.

## Diagnosis (r21-d10, 2026-12-24); no new attempt

The saved form was recompiled unchanged. The dependence table (`-fsched-verbose=10`, written to stderr) shows a
tie in sched2. `mov r8, r3` and the stores of rotation.Y and rotation.Z all have priority 238 and six dependent
instructions, so the earlier instruction, the `mov`, wins. Retail has the two stores first. It therefore needs one of these:

- at least one more dependent instruction for both stores;
- one less for the `mov`;
- the `mov` placed after the stores before sched2.

`Character::teleportToNearestTriangle` is almost the same code and matches with
`const vector3df& up = vector3df(0.0f, 0.0f, 1.0f);`. GCC then loses the proof that `rotation` and `up` do not
overlap, so both stores get more dependents and come first, as wanted. By the same rules, however, rotation.X
(`str r5,[sp,#32]`) rises to priority 236 with nine dependents and should come before the store of rotation.W (236,
seven). Retail has it later, after `add r2, sp, #72`. The reference form therefore explains the known
difference but is expected to create a new one. It is a low-confidence idea, not a proposal.

Free recheck 2026-12-25 (not counted): PlayerInstantLeaveVehicle.cpp in today's tu-player: 376/376, 5 differing bytes.
