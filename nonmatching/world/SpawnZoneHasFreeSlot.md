# SpawnZone::HasFreeSlot const (0x32cb28, 396 B), nonmatching

Candidate: `SpawnZoneHasFreeSlot.cpp`. It compiles to 404 B against
retail's 396 B, with `non_reloc_diff=303`. The logic is fully decoded:

1. The metatype constants come from `s_metatypesSpawnCst[+0x2c]`. The
   GOM type counts [3], [17], [16] and [8] are loaded up front.
2. The zone limit is the night limit (+0x8c) when
   `DayTime::s_dayTime.period == 3`, otherwise +0x88. A negative limit
   falls back to the metatype default.
3. Zone kinds 3, 17 and 8 default to 4 and are capped by `gPhonePerf`
   +0x1c, +0x24 and +0x20 respectively.
4. Type 16 compares directly. Otherwise the code counts list-0 objects
   with `s_type == 8`, the `flags & 0x400` mask, and `vf 0x10c() != 0`.
5. It returns `current < max && sum - counted < 8`.

Two retail forms are reproduced:

- The non-folded `ands/cmp` mask test, through an inline
  `hasFlags(mask)`.
- The non-bool virtual return, `subs/sbcs`, by declaring it `int`.

Block placement and register allocation do not match:

- In retail, the kind-3 test and the night test are out of line (cold),
  and kind 8 falls through inline while kind 17 goes after the
  epilogue.
- `__builtin_expect` on kind 3 and on the night test gives the cold
  placement, but GCC moves kind 8 out of line as well.
- Retail keeps `current` in fp and spills `counted`; the candidate does
  the reverse.

Variants tried: a switch (it compares 8 first), an if-chain, an expect
on 3, and an expect on 3 and 17.

## Round 21 (r21-d23)

The saved form was recompiled unchanged with the flags of `tu-spawn-point`: 404 of 396 bytes, as recorded. No changed form was
compiled. The comparison confirms the block order described above; its cause was not found, and there is no proposal.
Attempts used: 6 of 6.

Free recheck 2026-12-25 (not counted): `SpawnZoneHasFreeSlot.cpp` in today's `SpawnPoint.cpp`: 404/396, 303 differing bytes.
