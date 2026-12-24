# TU rollout batch 24

The twenty-fourth batch after [batch 23](tu-batch-23.md). It adds 2 functions (278 bytes) to 2 existing translation
units. The scope, the headers and the tools are unchanged.

## Functions

| Address | Function | File | Bytes |
|---|---|---|---|
| `0x3b4ca4` | `MenuFX::GetStateHandler(gameswf::character*)` | menufx.cpp | 202 |
| `0x364824` | `ASprite::PaintAFrame(int, int, int, int, int) const` | ASprite.cpp | 76 |

## Free recheck of saved near misses

Many saved forms were last compiled before their file was merged and completed. `MenuFX::GetStateHandler` matched with its
saved code unchanged in today's file, and the project owner kept the match. The owner then allowed one such recompile of each
saved near miss without counting it as an attempt. The code had to stay unchanged; names and declarations could follow today's
version of the file.

The recheck covered 268 functions. `ASprite::PaintAFrame` matched, 202 missed, and 63 were skipped: their saved form had
already been compiled in today's file, needed a flag or a shared declaration changed, had no saved source, or belongs to
another function's code. The two `ServiceWeaponShop` constructors have equal bytes, but their id array is not at retail's
address, so the verifier refuses them. Some rechecks ran without a compiler flag that the saved form used, or needed small
adaptations beyond names. Each miss is recorded in its note under `nonmatching/`.

## Totals

The 2 changed units were compiled, linked and compared with retail again. The others are unchanged since batch 23.
`record` verified 7,747/8,016 game functions, 682,438/915,850 code bytes (74.51%) and 256/67,204 data bytes, with no mismatches.
