# CameraManager::enterMode (0x3509a8, 524 B)

## Update 2026-12-25: matched

The form proposed in the last section matches: 524 bytes, linked bytes exact, in `src/game/core/CameraManager.cpp`
(`tu-camera-manager`, all symbols exact). It was the eighth compiled form. The blend branch comes first and the snap branch keeps its
locals. The sections below are the history from before the match; the saved source they name was removed.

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

## Diagnosis r28-d3 (2026-12-25): cause found, proposal written

The saved form was rebuilt unchanged in today's unit: 524/524, the same 17 bytes. No new form was compiled.

- Attempts are 7, not 6. The first form had the blend branch first (`hadCamera && transition >= 0.0f`) but no locals in the snap
  branch (252 instructions, 162 lines). The saved form changed both at once, so "the snap path must be the `if` branch" was never
  tested alone. The first form already had retail's block layout.
- Reload hands out r0, r2 and r3 in rotation over the blocks in source order. With the blend branch first, the last pick before the
  0.0f of the snap branch is r2, so 0.0f gets r3 and the duration r0, as in retail. All other picks stay the same.
- A model of sched2, checked against the dump of the saved form, then gives retail's order for the whole first `begin`.
- Next form: blend branch first, with the locals kept. It was compiled once with the user's permission and matched.
