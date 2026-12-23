# tu-script-commands: ScriptCommands.cpp

TU unit for `ScriptCommands.cpp` (file symbol 6609, Game/Scripts), source
`src/game/scripting/ScriptCommands.cpp`.

2,593 of 2,616 functions, 117,460 bytes:

- 1,595 functions already verified on main, from 82 legacy units that this unit absorbs whole.
- 996 functions that were exact in worker branches but not yet landed: 861 by the misc-1
  worker, 95 by legacy-b, 39 by legacy-a and 1 by combat.
- 2 newly matched functions: `Data::ActorSetAnim::read` and `Data::ActorMove::read`.

Notes:

- Function definitions follow the line numbers that the `create` functions pass to
  `CustomAlloc`. GCC emits code in call-graph order, so retail addresses do not follow
  definition order. Command classes are declared in the order of their retail vtables.
- Nine classes have an unmatched `setup`, which is the key function for the vtable. Their
  `setup` is an empty, uncredited stand-in, marked in the source.
- The retail linker merged some string literals with copies from other TUs. Each of those
  strings has its own section, so it can be placed at its own retail address.
- Flags: the TU flag set with `-fno-strict-aliasing -finline-limit=72`.

Verification: `tryunit tu-script-commands` prints EXACT for all 2,593 symbols, rc=0
(got-tools v3.7.12, 550 s).
