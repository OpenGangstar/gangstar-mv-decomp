# Character::applyDamage(int, int, LevelObject*) (0x3168b4, 636 B)

Symbol: `_ZN9Character11applyDamageEiiP11LevelObject`. Status: nonmatching after 3 attempts, measure only (round 15 jump-table repro for infra-got; got-tools-v3.2, standard Miami GOT flags). Census kinds: GOTOFF-bss (in practice the Application offset 0x179bc), GOTOFF-rodata, RELATIVE, jumptable.

The damage-type switch (0..9) is a 10-entry jump table in .rodata at 0x5bcafc. The case map was read from retail: 0 → 0x316aa8, 1 → 0x316a94, 2 → 0x316a86, 3 → 0x316a5c, 4 → 0x316a1c, 5 → 0x3169e8, 6 → 0x3169ba, 7 → 0x31698c, 8 → 0x316936, 9 → 0x316ae6.

Results:
- Attempt 1: 596/636 B. A `static inline` timer helper was not inlined.
- Attempt 2 (kept): 640/636 B, **65 non-relocation diffs**.
- Attempt 3: a bool accessor for the case-9 bit test. Output identical to attempt 2.

What attempt 2 fixed:
- Read the timer inline in each case.
- In case 0, call `slot89` before reading health.
- Write `health -= …` before `damageTime = now` (sched2 interleaves the stores).

Remaining difference, case 9 only (`if (!(stateFlags & 0x100000)) health = 0;`). Retail tests the bit with `lsls r2, r3, #11; bpl` and stores a fresh `movs r2, #0`. GCC uses `ands` and reuses the zero result for the store, which also costs 4 bytes of alignment padding. This is a source-shape question not yet answered; a bitfield is one untested idea.

Full verification was not reached because the measure step is not clean. The jump-table GOTOFF relocation would hit the generic GOT mode gap.
