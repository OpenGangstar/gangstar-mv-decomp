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
