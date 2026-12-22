# ScriptManager::reachRunningCommand (0x307620, 152 B): nonmatching

Source: `ScriptManagerReach.cpp` (unit `script-manager-reach`, mode
`miami_got_generic_v1`, removed from config). The best build is 164 B.

The CustomAlloc call (ScriptManager.cpp path, line 1521, type 2), the
second loop and the delete[] match. The first loop differs: retail has one
latch block, which the store path falls into. GCC duplicates the latch into
the store path and enters the loop through a jump to the header, which adds
12 B.

Tried, with the same or worse result:
- `continue` instead of an if;
- declaring the count before the allocation (168 B);
- `running[i++]` in the second loop;
- an explicit guarded do-while (worse).
