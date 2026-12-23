# ScriptCommands::StoryWaitEscape::hasEscapedFrom (0x2f9ff8, 264 B): nonmatching

Source: `StoryWaitEscapeHasEscapedFrom.cpp`. It is the combined file from
which script-commands-combat-g was split; only hasEscapedFrom is
relevant. The unit mode is `miami_got_generic_v1`. The best build is
280 B.

Retail flow:
1. Take the player position: vehicle slot +68 then +92 when
   isInAVehicle, otherwise the Character subobject's +92. Each branch has
   its own stack temp, at sp+28 and sp+16.
2. Take the object position (+92, at sp+4).
3. Compute dx, dy and dz with three `__aeabi_fsub` calls before
   GameObjectManager::isVehicle.
4. Check the +0x385 flag, or isDestroyed at +136.
5. Return `(float)(d*d) < dx*dx + dy*dy + dz*dz`.

GCC sinks the three subtractions past the isVehicle branch and spills two
components to the stack.

Tried:
- an irrlicht-style vector with constructors (300 B);
- a POD vector with an explicit static_cast (292 B);
- `operator-` plus getLengthSQ (284 B);
- the ternary with `operator-=` (288 B);
- a POD ternary with explicit floats (280 B).

Attempts: 6 of 6. The five forms above, and the `Vector3` form with `operator-` and `getLengthSQ` in
`ScriptCommandsOpen.patch` (280 B, 197 bytes differ).
