# CarSounds::UpdateOffEngineSounds (0x36a650, 608 bytes)

## Update 2026-12-25 (round 32): matched

EXACT and selected in `tu-car-sounds`. Attempts: 2 in this visit, 14 in total. The form was first developed on UpdateOnEngineSounds; see
[its note](CarSounds-UpdateOnEngineSounds-research.md) for the steps. What the match needs:

- The silent range is a separate `if (!playing)` after `if (playing)`, not an `else`. GCC threads the jump, so the code looks the same, but the
  additional test lets `playing` keep fp and `channel` goes to the stack, as in retail.
- `engineRpm` is a local assigned from `rpm` in both branches.
- `id` is loaded before `channel`.
- `i` is declared before `previousUpper`. The declaration order decides the SSA version numbers, and dom1 puts the lower version first in
  `engineRpm < previousUpper`. With the other order the only difference was `cmp r2, sl` instead of `cmp sl, r2` (2 bytes).

The sections below are older.

- Symbol: `_ZN9CarSounds21UpdateOffEngineSoundsEv`, Thumb 0x36a651. WCH
  counterpart: CarSounds.cpp.
- Mode: `miami_got_generic_v1`. GOT globals: `CarSounds::s_SoundCallbacks`,
  `CarSounds::s_onOffCrossFadeDuration`.
- Flags: usual Thumb set plus `-fno-rtti`.
- Attempts: 12 (1 legacy-b, 5 r8-weapon, 6 r29-w5).
- Best (this file, attempt 12): 608 vs 608 bytes, 92 differing bytes outside relocations,
  measured inside `src/game/audio/CarSounds.cpp` (unit `tu-car-sounds`), where all
  54 selected functions stay the same.

## Layout

| Offset | Field |
|---|---|
| +248 | offEngineCount |
| +252 | ids[8] |
| +284 | channels[8] |
| +316 | offEngineGain |
| +320 | referenceRpm[8] |
| +352 | lowerRpm[8] |
| +384 | upperRpm[8] |
| +416 | offFade |
| +420 | offEngineActive |

## Forms measured in the unit

| Form | Size | Differing bytes |
|---|---|---|
| WCH body verbatim (pointer to the lower-rpm table) | 592 | - |
| `offEngineLowerRpm[i + 1]` instead of the table pointer | 600 | - |
| the same, reading `rpm` directly with no assignment in a condition | 608 | - |
| nested range tests that `continue` (this file) | 608 | 185 |
| the range result in a `bool`, the stop in the else branch, `channel` loaded first | 600 | 471 |
| the stop inside the test, then the `bool` | 612 | 491 |

Established: indexing the member array shares `i + 1` with the loop counter, as
retail does. An assignment inside a condition makes GCC store the whole condition
in a temporary, which retail does not show. Loading `channel` before `id` gives
retail's registers for those two values (id in r9, channel at sp+12).

## Remaining difference

1. `id` and `channel` are swapped in this file. The order `channel`, `id` corrected
   it in the fifth form, but was not measured together with this file's tests.
2. Block order at the end of the volume ladder. After `rpm < nextLower` retail falls
   through to `rpm < upper` and joins after `volume = 0`; this file places the join
   first. In GCC's block reordering the last ladder edge has frequency 316 here and
   needs 444. Retail's source therefore gives the volume ladder a higher estimated
   frequency than the nested tests do.

## Round 29 (attempts 7 to 12, parked)

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 7 | WCH conditions with `rpm` read directly, `channel` before `id` | 608 | 404 |
| 8 | nested tests, silent range held in a `bool` | 600 | 469 |
| 9 | nested tests, `offEngineActive` tested with a `switch` | 612 | 484 |
| 10 | nested tests, silent range on a local copy of `rpm`, lower limit first | 604 | 243 |
| 11 | nested tests, playing range on a local copy of `rpm`, upper limit first | 596 | 466 |
| 12 | as 10 with the upper limit first (now this file) | 608 | 92 |

All of them load `channel` before `id`.

What the dumps show:

- Block order. The volume ladder's last test needs an estimated frequency of 444, a fifth of the entry frequency, to
  stay in line. That requires a body frequency of about 2504 in a loop of 5883; two separate silent tests give 1779. When
  both operands are plain locals GCC merges the two silent tests into one with 50 percent, and the body reaches 2515. Attempts
  10 and 12 then have retail's block order in full. Merged tests come out in reverse source order.
- Multiplying every loop frequency of the earlier form by 1.44 to 1.75 gives the same order in the simulator, so a higher
  probability of the `offEngineActive` test is the other possible explanation. The `switch` raises it to 61 percent but moves the return block.
- Registers. Retail has `id` in r9, `playing` in fp and spills `channel` (sp+12) and `upper` (sp+16). In attempt 12 the
  allocator's priorities are id 1070, channel 861, upper 746, playing 705, so `channel` gets fp and `playing` is spilled. All
  stack slot differences follow from this.
- Retail compares the silent limits as `cmp limit, rpm`, as the version that reads the member does. The local copy gives the
  reverse. The merged test is therefore probably not retail's own source, only something with the same frequencies.

Next: a form with these frequencies that reads the member in the silent test and gives `playing` a higher priority than
`channel`. Attempts: 12.

## Round 30 (r30-w3): no new attempt

The register question is the same as in UpdateOnEngineSounds; see the numbers in its README. No form was compiled.
