# CarSounds::UpdateOnEngineSounds (0x36a8b0, 576 bytes)

## Update 2026-12-25 (round 32): matched

EXACT and selected in `tu-car-sounds`. Attempts: 6 in this visit, 17 in total.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 12 | the WCH condition shape (`if (playing && ...) stop; else if (playing or ...)`) | 572 | 450 |
| 13 | the saved form, with the silent range in its own `if (!playing)` instead of `else` | 576 | 20 |
| 14 | as 13, and `else` for the two setters at the end | 576 | 16 |
| 15 | as 14, and `id` loaded before `channel` | 576 | 2 |
| 16 | as 15, and `i` declared before `previousUpper` (found on UpdateOffEngineSounds), both functions in the unit | 576 | 0, but `SoundFade::InitFadeGains` changed |
| 17 | as 16, and `InitFadeGains` with a named `source` path | 576 | 0, whole unit EXACT |

What decided it:

- The separate `if (!playing)` is a further test of `playing`. Jump threading removes it, but the block frequencies before that differ, and
  `playing` then has a higher allocator priority (899) than `channel` (831). This is the reason for the extra reference that round 30 looked for.
- The last difference, `cmp r2, sl` against `cmp sl, r2`, came from SSA version numbers. dom1 puts the lower version first in
  `engineRpm < previousUpper`. The loop header copy hands out free names in the order of the old versions, and those follow the PHI order.
- `InitFadeGains` changed when a function was added before it: `angle = -pi/2` and `i = 0` swapped. GCC inserts PHI nodes in the order of its
  table of referenced variables, which is consistent with DECL_UID modulo the table size 31. `angle` had UID 3412 and landed on the slot of
  `s_fadeGains` (2141). One more local in front moves it by one slot. `Init` and `AddTurboSounds` already hold the path in a local
  `source`, so `InitFadeGains` now does the same. That local is inferred, and adding UpdateRumbleSound to the unit can bring the
  swap back. Update 2026-12-26: UpdateRumbleSound is in the unit, and `InitFadeGains` is exact without the local, which was removed.

The sections below are older.

- Symbol: `_ZN9CarSounds20UpdateOnEngineSoundsEv`, Thumb 0x36a8b1. WCH
  counterpart: CarSounds.cpp.
- Mode: `miami_got_generic_v1`. GOT globals: `CarSounds::s_SoundCallbacks`
  (+0x2e68), `CarSounds::s_onOffCrossFadeDuration` (+0x2c18).
- Flags: usual Thumb set plus `-fno-rtti`.
- Attempts: 11 (5 legacy-b, 1 r8-weapon, 5 r29-w5).
- Best (this file, attempt 11): 580 vs 576 bytes, 98 differing bytes outside relocations, measured inside
  `src/game/audio/CarSounds.cpp` (unit `tu-car-sounds`).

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

## Round 29 (attempts 7 to 11, parked)

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 7 | the sibling's attempt 12: nested tests, silent range on a local copy of `rpm`, upper limit first | 580 | 98 |
| 8 | `(engineRpm = rpm) < limit` in both range tests, `engineRpm` used from there on | 580 | 440 |
| 9 | playing range as `engineRpm < lower - margin`, silent range as in 8 | 572 | 450 |
| 10 | playing range reads the member, then `engineRpm = rpm`; silent range as in 8 | 572 | 450 |
| 11 | as 10, silent range `upper < engineRpm || lower > engineRpm`, and a second `if (playing)` instead of `else` (now this file) | 580 | 98 |

What the dumps show:

- Operand order. Retail compares `lower > rpm`, `nextLower > rpm` and `upper > rpm`, but `rpm < previousUpper`. GCC swaps a comparison
  when it folds it after an operand was replaced, and puts the older SSA version first. If the ladder reads the member, copy propagation replaces the
  value early and swaps the test of `previousUpper` too. With `engineRpm` assigned in both branches all operand orders are retail's, so
  retail has a local that is assigned in each branch.
- The limits of the playing range must be named locals computed before the call. Written inside the condition they come out in the other order.
- Block order. An assignment inside a condition makes GCC keep the result in a flag. Then the two inner tests have 50 percent each, and the
  pitch block of the playing path leaves the main trace (8 to 10). Attempts 7 and 11 have retail's block order in full.
- Registers, the only cause left. Retail keeps `playing` in fp and spills `channel`. The allocator's priority is weighted references
  divided by conflicts plus one: `channel` 12920/15 = 861, `playing` 10584/14 = 756. `channel` is used by the stop call and by both setter calls. A second
  `if (playing)` after `if (!playing)` makes the setters more frequent (71 percent) and is worse for this. The reverse order gives them 29 percent,
  but the estimate for `channel` is then still 806. The stop block would have to be about half as frequent as well, and then the block order
  changes. The extra four bytes are the literal pool alignment that follows from the registers.

Not tried because the numbers above rule it out: `if (playing)` first, then `if (!playing)`. The same operand-order finding applies to
UpdateOffEngineSounds.

## Round 30 (r30-w3): no new attempt

The saved form was rebuilt with dumps to see what would let `playing` keep fp. In units of allocator frequency the loop body has 588, the stop
block 189, the two setter calls together about 250 to 356 and the last test of `playing` 147. `channel` therefore weighs 1615 to 1721 and `playing` 1323.
With 15 and 14 as divisors, `channel` would have to fall below about 1417. That leaves 241 for the stop block and both setters
together, while the stop block alone has 189. A changed estimate of these blocks cannot give that and keep
retail's block order. What is still open is a reason for `playing` to have a further reference of at least 184, or two conflicts fewer. No
source form for either was found, so nothing was compiled.
