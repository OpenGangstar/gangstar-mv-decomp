# ScriptCommands::StoryWaitEscape::hasEscapedFrom research

## Update 2026-12-25: matched (r30-w7, attempts 16 and 17)

`src/game/scripting/ScriptCommands.cpp`, unit `tu-script-commands`: 0x2f9ff8 (264 bytes), linked and exact.

| Attempt | Form | Size | Result |
|---|---|---:|---|
| 16 | both arms return `test \|\| length test` | 272 | the test of +0x385 gets 39%, wrong order |
| 17 | the vehicle arm as in attempt 13, the other arm `return object.isDead() \|\| length test;` | 264 | exact |

Cause: an `if (...) return true;` gets the early return heuristic (39%), except when its edge goes to the last return block of the function.
With the `isDead` test inside the returned expression both tests get 50%, which is the first row of the table in the section of round 29.
The length test is written in both arms, so its three subtractions stay before the `isVehicle` call; GCC merges the two copies at the
end.

The source file and the patch that the older notes name were removed after the match.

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

## Cause of the differences (round 21)

Retail has two position temporaries and loads the components in each branch, and it computes the three differences before
`isVehicle`. The saved form shares one temporary, and GCC moves the differences down to their only use. An assignment in each branch and
the length test in both later branches should give retail's order. Six test functions repeated parts of the saved and
proposed forms and count as attempts: 12 in total, over the limit of 6. The complete body was not compiled; see the
round 21 proposal for `0x2f9ff8`. The unused word at sp+0 is not explained.

## Attempt 13: `StoryWaitEscapeHasEscapedFrom.patch`

Round 21, worker r21-x2; one extra compile allowed by the user. Attempts so far: 13 (six forms, six test functions that repeated parts of it, and this form).
It was compiled in tu-script-commands.

The position is assigned in each branch and the length test is written in both arms. Result: 272 bytes against 264,
198 differ outside relocations. The three subtractions now stand before the isVehicle call and there are two position
temporaries, as in retail. What is left:

- The frame is 40 bytes, retail's 44, and one more register is saved.
- Retail returns from the first `return true` with an epilogue of its own, and the length test jumps back to it.
  Here both paths share the epilogue at the end.
- The three differences and the squared distance are in other registers.

The other selected functions of the unit stay the same.

Free recheck 2026-12-25 (not counted): `nonmatching/scripting/ScriptCommandsOpen.patch` in today's `tu-script-commands`: 280/264, 197 differing bytes.

## Round 29 (r29-w7, 2 attempts, 15 in total)

Attempt 13 was rebuilt unchanged with dumps (272 of 264, 198 different). Its block order differs from retail's in one respect: retail puts the
return directly after the first `return true`. Block reordering does this when that block has at least half of the function's frequency; it has
4681 of 10000. The simulator gives retail's order for these probabilities, among others:

| `isVehicle` | flag at +0x385 | `isDead` | length test |
|---|---|---|---|
| 71% (as now) | 50% (as now) | 50% (now 39%) | 50% or more |
| 50% | 61% to 73% | 29% to 85% | 50% or more |

The 39% of `isDead` is the early return heuristic. GCC skips it for the edge into the last block of the function, so only one of the two arms is
balanced. The unused word at sp+0 is padding: retail saves seven registers and needs 44 bytes for an aligned stack, our form saves eight and
needs 40.

| Attempt | Form | Result |
|---|---|---|
| 14 | the length test in an inline helper that both arms call | the same bytes as attempt 13; the early inliner takes the helper |
| 15 | the vehicle test and both length tests in one inline helper | 272 bytes, 196 different; the helper is inlined late, and the test for the player's vehicle gets 39%, which moves its arm to the end |

What to try next: a form in which neither `return true` edge gets the early return heuristic. In AmbulanceSideMission::dropOff this was a result
variable together with one direct return; here retail shows no other return.
