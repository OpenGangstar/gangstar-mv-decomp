# ScriptCommands::UpdateCheckpoint(Checkpoint*, bool) (0x2fcf58, 648 bytes): research

Matched 2026-12-26 (r37-w3) with attempt 29. The function is in `src/game/scripting/ScriptCommands.cpp`, unit `tu-script-commands`, with the unit's flags.
The 27 earlier attempts are described in `nonmatching/scripting/ScriptCommandsOpen.md`; their patches are in the history of that folder.

## The last step

Form 27 had two differences: the second `movs r5, #0` after the message call was missing, and the rotation of r2 and r3 was one step off from the `text != -1` test on.
Both have one cause. Until register allocation, retail has the minimap call and the test of `text` twice, and both copies jump to one message block.

- Each copy needs one scratch register for its test. The copy that comes first in the instruction chain takes r3, so the second one takes r2, and the shop arm goes on with r3 and r2.
- The message block has two predecessors, so its label is still there in `postreload`. That pass then does not know that `result` is already 0 and keeps the second clear.
- The jump pass after reload joins the two copies ("Cross jumping from bb 37 to bb 39; 5 common insns" in the `csa` dump). Cross jumping does not compare the scratch register of a
  conditional jump, so r3 and r2 do not prevent it.

| Attempt | Change to form 27 | Size | Bytes |
|---:|---|---:|---:|
| 28 | separate display and message code for a failed wanted-level check and for the other refusals | 676 | 231 |
| 29 | 28 with one message block for both | 648 | 0 |

In attempt 28 the two copies have `text` in different registers (r4 and r7), so they cannot be joined. With one message block the two values meet in a PHI and get one register.

## What is inferred

The following comes from code generation only. No name or string in the binary proves it:

- the helper `canReachCheckpoint`, its three constants, its reference parameters and the flag `levelChecked`;
- the empty constructors `CheckpointNotice` and `CheckpointMarker`, and the helper `isSet`;
- the two copies of the display call with the `goto done`. Retail had two copies of this code before cross jumping, but their form in the original source is not known;
- the field names of `Checkpoint`, and `climbing` in `Character`.
