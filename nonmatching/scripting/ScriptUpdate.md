# Script::update (0x2e7da8, 208 B): nonmatching

Source: `ScriptUpdate.cpp` (unit `script-update`, mode
`miami_got_generic_v1`, removed from config). The early-return form is
208 B, the same size as retail.

The control flow matches: the getState/ended/advanced loop, the skip path
through areBlockingCommandsSkipped with the +36 flag, update at vtable
+8, end at +12, then nextCommand and EventManager::refresh. Register
allocation differs. Retail keeps the `EventManager::s_eventManager` value
loaded at entry in a stack slot (`sub sp,#8`, `[sp,#4]`) and uses
r4–r8. GCC keeps it in a register and uses sl.

Tried, with the same allocation each time:
- the while-loop with continue (212 B);
- if/else with a single `if (advanced)` tail (212 B);
- an early-return for state != 2 plus a for-loop (208 B).
