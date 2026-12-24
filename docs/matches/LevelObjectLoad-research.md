# LevelObject::Load

Update 2026-12-25 (round 29, r29-w3): matched, 624 of 624 bytes, in `src/game/world/LevelObject.cpp` (unit
`tu-level-object`). Eight attempts in total, two in this round.

- Attempt 7 (624 bytes, 18 differing): the loop as a pointer over the table. The back edge keeps 83.3 percent and the
  block order is retail's, but the end address is computed before the pointer's start value, which shifts registers.
- Attempt 8 (exact): `for (int i = 0; i < sizeof(prefixes) / sizeof(prefixes[0]); ++i)`, a signed index against the
  unsigned `sizeof` bound. The saved form had an unsigned index.

Cause, confirmed in the dumps: both index forms are predicted with 83.3 percent (one exit in six tests). With an
unsigned index the condition `i <= 4` reads the PHI directly, so vrp1 threads the first test past the loop header and
corrects the back edge to 80 percent. That is not more than the 4/5 that block reordering needs to rotate the loop.
With a signed index the condition reads a conversion of `i`. VRP's jump threading evaluates only conditions, not the
conversion, so the first test stays until the loop header is copied, and the back edge keeps 83.3 percent.

The round 21 lead (a count that is not constant at prediction) is not needed.

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE` | 0x2a1ec8 | 624 | [LevelObjectLoad.cpp](LevelObjectLoad.cpp) |

Compiled inside `src/game/world/LevelObject.cpp` with the flags of unit `tu-level-object`
(`-fstack-protector -fsigned-char` included; without `-fsigned-char` the name tests use `ldrb`).
Best: 620 of 624 bytes. Everything up to +0x216 and the stack frame agree. Zero match credit.

The only difference is the block order of the loop over the five name prefixes. Retail puts the
increment and exit test before the loop body, enters the loop with `b` past them, and lets the
`dynamicObject = true` block fall out of the slash test and jump back:

```text
retail: b head; inc: adds/cmp/bne head; b out; head: ...; bne inc; body; b inc
here:   head: ...; beq body; inc: adds/cmp/bne head; b out; body; b inc
```

Forms tried (6): `if (match && (match == name || ...))`; the same with `-fsigned-char`; operands
swapped with an unsigned `sizeof` bound (this fixes `cmp sl, r0`); `if (!match) continue`; both
tests as early `continue`. The last four give the same bytes. `__builtin_expect(match[-1] == '/', 1)`
moves the body into the loop but keeps the increment at the end (620 bytes too).

The prefix table is the function-local `C.1897` in .data.rel.ro (0x63d2e8, 20 bytes): `car_`,
`boat_`, `bike_`, `heli_`, `char_main_`.

## Round 21 diagnosis

The cause of the loop order is known. Block reordering rotates a loop only if the edge back to its head is taken
more than 4/5 of the time. GCC knows that this loop runs five times, so after the header copy the edge gets
exactly 80 percent and the loop stays as written. In the bbro simulator, 83.3 percent or more gives retail's
order with every other probability unchanged. Retail's count was therefore not a constant when branches were
predicted; the plain loop exit heuristic gives 91 percent. A lead is a helper that takes the table and its
count and is inlined only after prediction. This was not compiled: 6 of 6 attempts are used. The swapped
`cmp sl, r0` also needs the unsigned `sizeof` bound form listed above.

Free recheck 2026-12-25 (not counted): `LevelObjectLoad.cpp` in today's `LevelObject.cpp`: 620/624, 62 differing bytes.
