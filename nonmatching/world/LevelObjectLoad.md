# LevelObject::Load (nonmatching)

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
