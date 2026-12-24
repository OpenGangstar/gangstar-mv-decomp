# CameraManager::enterMode (0x3509a8, 524 B), nonmatching

Source: `CameraManagerEnterMode.cpp`. This would be a GOT unit (the HUD
manager through the GOT, plus a jump table in .rodata). The harness was
not run.

Local opcode diff: 244 against 244 instructions, 16 lines. Two are a
bl/blx PLT difference, which is fine. The rest is instruction scheduling
in the first `positionTransition.begin` of the snap path:
- the order of the three loads that copy the position;
- where the 0.0f progress and the duration are stored;
- which register (sl or r3) holds the reused zero.

Things that mattered:
- the snap path must be the `if` branch, written as
  `!hadCamera || !(transition >= 0.0f)`;
- the snap path copies the new position and look-at into locals before
  `begin`.

Variants tried:
- every `begin` argument copied into a local: same 16 lines;
- an int 0 for progress: same;
- `current = start`: same;
- reordered assignments in `begin`: 52 and 78 lines.

## Diagnosis r20-regs1: narrowed, no proposal

The saved form was recompiled unchanged with scheduler tables. All differences in the first `begin` of the snap path
follow from two reload registers. GCC loads the 0.0f progress through r2 and the duration through r3; retail uses r3
and r0. With 0.0f in r2, the store of the end position's Y must come before it, which raises the
priority of the Y load and store. That explains the exchanged loads and the moved stores. Reload picks
its registers in rotation, so retail is one step ahead at this point, while the second `begin` and the other branch
are equal. A change in `begin` itself would affect all four expansions, so the cause should lie between the two
`getPosition` calls and the first `begin`. It was not found.

Free recheck 2026-12-25 (not counted), `CameraManager::enterMode` (0x3509a8): `CameraManagerEnterMode.cpp` in today's `tu-camera-manager`: 524/524, 17 differing bytes.
