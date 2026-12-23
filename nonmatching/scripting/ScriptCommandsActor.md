# ScriptCommands::ActorFollowPath::skip / ActorDie::setup research

ActorDie::setup has since been matched in `src/game/scripting/ScriptCommands.cpp`. For the current
state of ActorFollowPath::skip see `ScriptCommandsOpen.md`.

- `_ZN14ScriptCommands15ActorFollowPath4skipEv`: Miami Thumb `0x2f46c5`,
  104 bytes, GOT-free.
- `_ZN14ScriptCommands8ActorDie5setupEv`: Miami Thumb `0x2f472d`, 112 bytes
  of code plus 2 literals (120 bytes in total), GOT-free.

The checkpoint source is `ScriptCommandsActor.cpp`. It holds the
ActorFollowPath A1 form and the ActorDie A4 form, which are the best
attempts. Its unit was removed from config and objdiff.

## Flags

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing
```

Externals:

- `_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE`
- `_ZNK6Script10findObjectEPKc`
- `_ZNK17CharacterAnimator22isCurrentMainAnimationEi`

## ActorFollowPath::skip (6 of 6 used)

| # | Change | Result |
|---|---|---|
| A1 | Early `return` for `pathLocked` and for `!nextWaypoint` | 104 bytes; all instructions match, only the block layout differs (kept) |
| A2 | Body nested in `if (nextWaypoint)` | same as A1 |
| A3 | `if (!pathLocked && nextWaypoint(wp))` | return block now sits where retail has it, but the waypoint zeroing is hoisted above the `pathLocked` test |
| A4 | Waypoint scoped inside `if (!pathLocked)` | same as A1 |
| A5 | `target` local chosen before one `setPosition` call | size differs |
| A6 | A3 with the zeroing done in the call argument | store order differs, A1 layout |

Remaining diff: retail places the epilogue straight after the
`nextWaypoint` test (`bne body; add sp; pop`). Both setPosition paths then
branch back to it. A1 lets the character `setPosition` path fall into the
epilogue instead. Next hypothesis: `nextWaypoint` may be called through an
inline wrapper that returns a pointer or an int, which changes GCC's branch
prediction. Another option is that the body is an inline helper
(`moveTo(waypoint)`) whose own early return changes the layout.

## ActorDie::setup (4 attempts; stopped after 3 forms gave the same diff)

| # | Change | Result |
|---|---|---|
| A1 | Mask tests; `flags = (flags & ~DYING) \| DEAD`; `!(f & DEAD) && !(f & DYING)` | size differs: the two final bit tests merged into `tst 0x6000`, and the mask folded to `~0x6000` |
| A2 | Bitfields `dying`/`dead` | byte loads (`ldrb`), worse |
| A3 | Masks with separate `if (... DEAD) return; if (... DYING) return;` | same merged `tst 0x6000` |
| A4 | Inline `isDying()`/`isDead()`; separate `&=`/`\|=` (kept) | mask now `~0x2000` like retail; the bit tests are still merged |

Remaining diff: retail tests bit 14 then bit 13 separately (`lsls #17; bmi`,
`lsls #18; bmi`) and leaves the redundant bit-13 retest in place on the
not-dying path. GCC 4.4 ifcombine merges both tests in every form tried.
Next hypothesis: the two tests come from different expressions that ifcombine
cannot pair. For example, a state getter returning an enum (`getState() ==
DEAD`) or a test on a signed bitfield in a 32-bit container that is accessed
as a word.
