# ScriptManager::loadScriptFile (0x30a2d8, 528 B): nonmatching

Source: `ScriptManagerLoadScriptFile.cpp`, an excerpt for
`src/game/scripting/ScriptManager.cpp` (unit `tu-script-manager` flags). The object is 528 B,
as in retail. Only the numbers of four spill slots differ (nine instructions):

| Value | Retail | GCC |
| --- | --- | --- |
| GOT offset of `s_fileSystemBase` | sp+0x18 | sp+0x24 |
| source file string | sp+0x1c | sp+0x18 |
| `&commandCount` | sp+0x20 | sp+0x1c |
| `&commandCount + 3` | sp+0x24 | sp+0x20 |

GCC seems to order the slots by estimated use frequency, so retail would rate the script loop
lower than GCC does here. Same bytes from: an `if (stream)` body, `new[]`, `valid` declared at
the top or set at the start of each iteration, `valid == true`, a local file system pointer,
and the inverted creator test. Worse: `valid` tested first (532 B), a separate `break` after
`addScript` (532 B), and `valid` in the inner loop condition (540 B).

## Diagnosis r20-regs1: cause measured, no proposal

The saved form was compiled unchanged inside `ScriptManager.cpp` with allocator dumps: 528 bytes and only the four
slots differ. The slots are sorted by reference frequency:

| Value | Frequency |
| --- | --- |
| id mask | 150 |
| `&id + 3` | 91 |
| inner index | 40 |
| type | 34 |
| type + 188 | 21 |
| GOT | 18 |
| source file string | 14 |
| `&commandCount` | 12 |
| `&commandCount + 3` | 9 |
| GOT offset of `s_fileSystemBase` | 8 |

The GOT offset is used once before the script loop; the other three depend on the loop body. Retail needs the
offset to be at least as frequent as the string while the first six keep their order. That requires a loop body about
2.5 times as frequent as the block before it (4.2 times here), and also higher absolute values. A 29% estimate for
the `count > 0` branch would give the ratio, but not the scale: the inner loop would have to run about 7.8 times
instead of 11. No natural form that gives both was found. IRA itself spills all ten values, so a second spill
round is not the explanation.
