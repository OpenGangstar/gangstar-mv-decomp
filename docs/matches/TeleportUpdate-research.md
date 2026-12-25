# Teleport::Update (0x32f300, 600 B)

## Update 2026-12-25: matched

The function is in `src/game/world/Teleport.cpp` (unit `tu-teleport`) and is byte-exact. Round 30 (r30-w3) used one new
attempt, nine in total. The rest of this file is the older research; the patch it names has been removed.

The gate test is a function of its own, `if (!open) return false; return elapsed < time;`, which GCC inlines only after the branch
estimates are made. In its own body the early return and the call heuristics together give the open gate 39% (29% when the
test stands in Update). The timer block is then more frequent than the block that sets `enabled = true`, which gives retail's order. To keep it
a call for that long, the source declares it as a static member of a class template with an `extern template` declaration, as the matched
`StateMachine::_pushState` does. `TeleportGate::isOpen` is a descriptive name.

The two `__builtin_expect` calls on the camera distance come from the earlier research below.

`Update` is the key function of Teleport, so the file now emits `_ZTV8Teleport`. The class view declares the virtual functions
of the retail vtable by name and in order; the vtable is compared with retail through `comdat_referrers`. The three gate variables are
external here. Their names come from the retail symbol table.

- Symbol: `_ZN8Teleport6UpdateEi`, retail 0x32f300, 600 bytes. There is no WCH counterpart.
- Source: `TeleportUpdate.patch`, which applies to `src/game/world/Teleport.cpp` (unit
  `tu-teleport`, unchanged flags). The 14 selected functions of the unit stay the same at
  object level.
- Attempts: 6 of 6 (one draft by an earlier worker, two by the unit's worker, three by
  r8-weapon). At the limit.
- Best result: 600 bytes against 600, 38 differing bytes outside relocations. The whole
  difference is the position of one block.

## What is established

- Flag bit 1 (+4) tells whether the scene node is attached. The camera threshold is
  25000000.0 (5000 units), tested with `<=` to attach and `>` to detach.
- Both distance tests are expected to be true (`__builtin_expect`), as in the matched
  `Item::Update`. Retail falls through into both blocks and repeats the flag test.
- The player distance is computed as an `int` before the second flag test, through an inline
  helper that returns `int`. That form gives retail's early loads and its compare order.
- The radius is read into a local before the `distance > 0` test.
- The Player state test (+0x588, bit 16) is a shift into the sign bit, as in the matched
  Character code. A mask makes GCC reuse the masked zero for `enabled = false`.
- The gate globals are `s_teleportGateOpen`, `s_teleportTimer` and `s_teleportTime`.

## Remaining difference

Retail places the block `enabled = true` (0x32f4c8) after the gate-timer block (0x32f4a2).
The compiled code places it before. GCC's block reordering starts traces in order of
frequency: the `enabled = true` block has 1238 and the timer block 1130. Retail's source must
give the first block a frequency below that of the second.

Holding the range test in a `bool` was the last attempt. It gave 596 bytes and left the block
in the same place.

Defining this function also makes the file emit `_ZTV8Teleport`, because Update is the key
function. The placeholder virtual names must be replaced before it can be selected.

## Diagnosis, worker r21-d24 (no attempt used)

The saved patch was rebuilt unchanged (600 of 600 bytes). Only two cold blocks are exchanged: the 8-byte block that sets
`enabled = true` (frequency 1238) and the block of the gate timer (1130). In the simulator the order depends on which of the
two is more frequent. The timer block needs a probability of about 39% instead of 29%, or the enabling block must fall to
1130 or less. No source form that does this was found, so there is no proposal. The gate globals
`s_teleportGateOpen`, `s_teleportGateTimer` and `s_teleportGateTime` are used only by this function.

## Round 29 (r29-w8): two attempts, eight in total

| Form | Result |
| --- | --- |
| `if (!gate) gate = false; else if (elapsed >= time) gate = false;` | block order as retail; the store of 0 differs (596 bytes) |
| the gate test in a static function `if (!gate) return false; return elapsed < time;` | same bytes as the saved patch (600) |

The saved patch stays the best form. What the prediction dumps showed:

- The 39% for the timer block comes from two heuristics together. The call heuristic gives the open gate 29%. If the closed gate leads to a
  block that goes straight to the return block and does not stand directly before it, the early return heuristic (39%) lowers that
  edge as well, and the open gate gets exactly 39%. The first form shows that this alone moves the two blocks to retail's places.
- In the first form there are two stores of 0. On the path with the closed gate cse knows that the loaded value is 0 and stores that register, and the
  other path keeps the address in r4. Retail loads the address again and sets a new 0, so its source has one store reached from both tests.
- The static function gets 39% in its own body, but the early inliner puts it into Update before the profile pass, because it is called once
  and is small enough. The prediction is then made again in Update with 29%.

Next step: one shared store of 0 that is followed by other code before the end of the function at the time of the profile pass, or a larger
static function (above the automatic inline limit), which is inlined only after the profile pass.
