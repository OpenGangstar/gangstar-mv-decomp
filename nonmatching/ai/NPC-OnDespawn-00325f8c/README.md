# NPC::OnDespawn (0x325f8c, 276 B)

Symbol `_ZN3NPC9OnDespawnEv`. Status: nonmatching, parked after 6 source
attempts (legacy-b, round 11). Flags: base GOT flags.

Best (this source): 280/276, non_reloc_diff 71.

Miami body:
- Weapon at +0x6b0 is destroyed via `s_gom` vslot +0xc, then cleared
  unconditionally.
- `Character::OnDespawn()` is called.
- Loop over `GetFirst(0)`, following `next` at LevelObject +0xc:
  - Type 8: if the target at LevelObject +0x64c is this NPC, clear it.
  - Type 11 (player): clear target +0x650 and call `_SetTarget(0, true)`.
- Then `Player::s_player` gets the same check.
- Stop the loop sound: `stop(+0x70c, +0x710, 1000.0f)` when `+0x70c >= 0`.
  Both fields are then reset to -1.

Remaining difference: global regalloc.
- `this` lands in r5 and the `s_type` base in r6; retail has them the
  other way round.
- With r5 taken, the tail cannot keep 0x710 in a register, so it rematerialises it. That costs +4 B.

Tried:
- A Character static_cast for type 8 (subs/0x650 form).
- A raw-offset reference (literal 0x64c).
- A TargetingObject view (best).
- A local SoundManager pointer (identical bytes).
- A hoisted `types` local (worse, 284).

## Diagnosis r21-d5 (saved form recompiled unchanged; the proposed form is not compiled)

Two errors in the saved source: the two `-1` stores belong inside `if (soundId >= 0)`, and the fade time is 2000.0f (retail 0x44fa0000), not 1000.0f. Moving the stores lowers the frequency sum of `this` below that of `s_type`, which gives retail's registers.

Attempts: 6 compared with retail, plus 2 counted for reduced snippets that repeat part of this function (the sound test with the stores). The limit is reached.
