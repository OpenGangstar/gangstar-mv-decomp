# Teleport::Update (nonmatching)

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
