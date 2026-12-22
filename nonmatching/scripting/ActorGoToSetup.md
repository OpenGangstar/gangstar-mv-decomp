# ScriptCommands::ActorGoTo::setup (0x2f9ce8, 228 B): nonmatching

Source: `ActorGoToSetup.cpp`. It is the combined file from which
script-commands-combat-f was split; only ActorGoTo::setup is relevant.
The unit mode is `miami_got_generic_v1`.

The best build is 228 B, the same size as retail, and the instructions
are the same. The block layout differs. Retail places the
hasReachedDestination body (stopMoving, the train-attachment check, the
attachTo slot +116) directly after the first return. The stateFlags
bit-10 vehicle check (slot +268) and the non-cinematic block follow it.
GCC emits the vehicle check and the non-cinematic block first and the
body last.

Tried, with the same or worse layout:
- an early `return` for (flag && vehicle);
- a nested `if (flag) { if (vehicle) return; }` (224 B);
- a wrapping `if (!flag || !vehicle) { ... }`;
- the same wrapper with `if (!hasReached) return;`;
- a bitfield form of stateFlags (byte accesses, worse).
