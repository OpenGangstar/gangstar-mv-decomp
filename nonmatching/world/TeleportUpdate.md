# Teleport::Update (nonmatching)

- Symbol: `_ZN8Teleport6UpdateEi`, retail 0x32f300, 600 bytes. There is no WCH counterpart.
- Source: `TeleportUpdate.patch`, which applies to `src/game/world/Teleport.cpp` (unit
  `tu-teleport`, unchanged flags). The 13 selected functions of the unit stay the same at
  object level.
- Attempts: 3 of 6 (one draft by an earlier worker, two here).
- Best result: 604 bytes against 600, 352 differing bytes outside relocations.

## What is established

- Flag bit 1 (+4) tells whether the scene node is attached. The camera threshold is
  25000000.0 (5000 units), tested with `<=` to attach and `>` to detach.
- The player distance is computed as an `int` before the second flag test, through an inline
  helper that returns `int`. That form gives retail's early loads and its compare order.
- The gate globals are `s_teleportGateOpen`, `s_teleportTimer` and `s_teleportTime`.

## Remaining differences

1. The attach and detach blocks. Retail falls through into both and repeats the flag test
   after each. GCC's call heuristic makes them unlikely in the compiled code, so they move to
   the end and share one flag test. No source form is known that removes the prediction.
2. The Player state test (+0x588, bit 16). Retail tests the bit with a shift and stores
   `enabled = false` from the zero returned by `isInAVehicle`. The compiled code masks the bit
   and reuses that zero. A one-bit bitfield is an untested idea.

Defining this function also makes the file emit `_ZTV8Teleport`, because Update is the key
function. The placeholder virtual names must be replaced before it can be selected.
