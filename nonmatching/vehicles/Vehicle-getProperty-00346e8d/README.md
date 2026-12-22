# Vehicle::getProperty (0x346e8c, 260 B)

Symbol: `_ZNK7Vehicle11getPropertyEi`. Status: blocked by tooling. Source byte-match confirmed by measure; not credited.

`VehicleGetProperty.cpp` measures 260/260 B with `non_reloc_diff=0` under got-tools-v3.1 (`tryunit --measure`, standard Miami GOT flags, 2 attempts).

The full generic GOT check stops with `MISMATCH (ValueError): generic GOT: relocation outside selected code or not canonical REL`. The cause is the PC-relative switch table (cases 70..150, 81 entries at 0x5c24cc). This is the census `jumptable` blocker kind, which got-generic does not support yet.

Unit config to reuse: name `vehicle-get-property`, symbol `_ZNK7Vehicle11getPropertyEi` at `0x346e8d`, verification mode `miami_got_generic_v1`, default flags. Then run suggest.

The key source detail: case 150 is written as `!parked && (movementFlags & 1) && getSpeed() > 0.0f`, after a discarded `getSpeed()` call. The explicit-if form gave 192 diffs.
