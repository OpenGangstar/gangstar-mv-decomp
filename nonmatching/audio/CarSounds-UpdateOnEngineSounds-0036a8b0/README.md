# CarSounds::UpdateOnEngineSounds (0x36a8b0, 576 bytes) - nonmatching

- Symbol: `_ZN9CarSounds20UpdateOnEngineSoundsEv`, Thumb 0x36a8b1. WCH
  counterpart: CarSounds.cpp.
- Mode: `miami_got_generic_v1`. GOT globals: `CarSounds::s_SoundCallbacks`
  (+0x2e68), `CarSounds::s_onOffCrossFadeDuration` (+0x2c18).
- Flags: usual Thumb set plus `-fno-rtti`.
- Attempts: 6 of 6 (5 legacy-b, 1 r8-weapon). At the limit.
- Best (this file): 572 vs 576 bytes, measured inside
  `src/game/audio/CarSounds.cpp` (unit `tu-car-sounds`). The WCH body verbatim gave
  564 bytes. The instruction diff against retail fell from 282 to 196 lines.

## Layout (confirmed by the matching StopAllSounds/UpdateTurboSounds units)

| Offset | Field |
|---|---|
| +16 | rpmMargin |
| +20 | masterVolume |
| +24 | maximumRpm |
| +28 | rpm |
| +72 | onEngineCount |
| +76 | ids[8] |
| +108 | channels[8] |
| +140 | onEngineGain |
| +144 | referenceRpm[8] |
| +176 | lowerRpm[8] |
| +208 | upperRpm[8] |
| +240 | onFade |
| +244 | onEngineActive |

## Remaining difference

Control flow is equivalent. The difference is in loop-variable stack-slot
and register allocation: retail keeps `rpm` in sl and spills
id/channel/lower/upper to sp+8..+44.

The conditional branches retail inverts (`beq; b.n`) only appear because
retail's body is 12 bytes longer, which pushes the return label beyond the
Thumb bcc range.

A natural rewrite with block-scoped const locals came out 588 bytes and was
worse.

## Round 10 (legacy-b, 3 more attempts; 5 of 6 used)

All three were worse than the round-9 source kept here:

| Change | Size | non_reloc_diff |
|---|---|---|
| `-fno-tree-ch` | 576 (same size as retail) | 475 |
| `if (i + 1 < onEngineCount)` | 556 | 450 |
| `for (...; i = next) { next = i + 1; ... lowers[next] }` | 548 | 432 |

The `-fno-tree-ch` build matched the size, but the loop layout changed
completely. Retail keeps header copying.

Observation: retail's loop register r7 holds i+1 (it starts at 1). Retail
spills that i+1 to sp+28 for the exit test `count > i+1`, and computes
`count-1 > r7-1` for the nextLower test. Retail stack slots: margin sp+8,
channel sp+12, upper sp+16, GOT base sp+20, lower sp+24, i+1 sp+28,
previousUpper sp+32, GOT offset sp+36, reference sp+40, nextLower sp+44,
-1 sp+48, gain sp+52.

## Round 8 of the unit work (r8-weapon, 1 attempt; 6 of 6 used)

This file uses the form developed for UpdateOffEngineSounds: the member array is
indexed directly, `rpm` is read without an assignment in a condition, `channel` is
loaded before `id`, and the out-of-range test for a silent sound is held in a
`bool`. `id` is now in r9 as in retail, but `channel` takes fp instead of sp+12 and
`playing` is spilled, and GCC places the pitch computation after the loop body. The
README of the sibling explains the block-frequency difference that both share.
