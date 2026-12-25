# ScriptCommands::ActorDriveBad::update(int) (0x2fd3b8, 884 bytes): research

Matched 2026-12-26 (r37-w3) with attempt 9. The function is in `src/game/scripting/ScriptCommands.cpp`, unit `tu-script-commands`, with the unit's flags.
The eight earlier attempts are described in `nonmatching/scripting/ScriptCommandsOpen.md`.

## The last step

The saved form had 880 bytes. Two register copies were missing: `adds r3, r0, #0` at 0x22 and `adds r0, r3, #0` at 0x148. The earlier rounds showed that both belong to a
value that is loaded from `target` and merged with a later reload, and that `copyrename4` joined the load and the PHI, because the PHI was a temporary made by PRE.
Separate locals for each load did not help for that reason (attempt 7).

The pass does not join two variables that are both declared by the user in the function itself. So the PHI must come from a local that is assigned on the different paths:

- `current` starts as `vehicle` and takes `target` when there is no vehicle or after the setup of a new one. On the path where the vehicle has not changed it stays `vehicle`. That is
  the copy r3 = r0 at 0x22.
- `moving` starts as the pointer of the crash test (`crashed`) and takes `target` again after the flag was cleared. That is the copy r0 = r3 at 0x148.

The `copyrename4` dump of attempt 9 shows both pairs as "2 different USER vars. No coalesce." The result has 884 of 884 bytes with no difference.

This was predicted from the pass's rules before the compile. The same rule may help wherever retail has one more register copy in front of a branch than our build, and the dumps show a PRE
temporary as the PHI.

## What is inferred

The locals `current`, `crashed` and `moving` follow from the register copies only. The names are ours, and so are the names of the fields `crashFlags`, `slide` and `spyGauge`, the
class `Gauge` as seen here, and the inline getter `getLevel()`.
