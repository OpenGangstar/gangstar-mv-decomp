# Mission::start (0x2e544c, 384 B): research record

## Update 2026-12-25: matched (round 29, attempt 6)

The statements are those of the earlier body. Two declarations changed:

- `static CHudManager* const s_hudManager`. As in `Mission::end`, the const memory lowers the memory cost of the pseudo that holds the pointer, so
  it ranks after `resume` and `duration` and takes r9. The body frequency named below was not the cause.
- The partial `SaveGame` view has two `int` members instead of an array of eight characters. The array made
  `-fstack-protector` add a stack check, which accounts for the 32 extra bytes in the unit.

# Earlier notes (the source files and patches they name were removed)

Status: nonmatching (register allocation only). Source is in MissionStart.cpp.

Best result: right size, every relocation matches, 11 non-relocation bytes
different. With an 8-byte SaveGame the frame matches (`sub sp,#36`, the
object at `sp+24`). A 12-byte SaveGame gives a 44-byte frame.

The only difference is a rotation of three high registers:

| Value | Retail | Ours |
|---|---|---|
| `duration` | sl | r9 |
| `resume` | r8 | sl |
| `CHudManager::s_hudManager` | r9 | r8 |

Retail also stores the known-zero `resume` register into `retrying`.

These gave identical bytes:

- splitting the `hud` declaration from its load
- copying `duration` into a local
- `retrying = resume` instead of `false`

## Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 5; the stop rule applies.

Thumb hands out the high registers in the order r8, sl, r9, fp. Retail therefore ranks `resume` before `duration` before the HUD pointer. This needs the body at less than about 0.2516 of the entry frequency; the saved form has 0.3155. No source form is known. The saved form gives 384 bytes only with `-fno-stack-protector`.

Free recheck 2026-12-25 (not counted): `MissionStart.cpp` in today's `Mission.cpp`: 416/384, 274 differing bytes.
