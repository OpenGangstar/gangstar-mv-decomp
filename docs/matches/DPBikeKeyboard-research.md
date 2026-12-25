# DP_Bike::onKeyboardInput (0x37221c, 304 B)

## Update 2026-12-25: matched (r31-w8, attempt 7)

`tu-debug-console` selects the function, and the linked bytes equal retail. Attempt 7 was the first form of this visit.

- `'3'` and `'4'` are two cases with the same statements. GCC merges them, and the merged block then has about twice the frequency of the others.
  Two cases alone had been tried before without success.
- In addition an empty case follows them. GCC drops its edge because it equals the default, and the last edge (`'h'`) moves into the gap.
  In the simulator retail's order also needs a slightly lower frequency for case `'e'` (1249 instead of 1250); rounding gives that by itself.

Inferred: the empty case. Its key value (`'5'` in the source) is a guess; retail shows only its effect on the block order.
The earlier diagnoses below looked at changes of single frequencies and at empty cases, but not at both together with the merged block.

The older notes follow.

Source: `DPBikeKeyboard.cpp` (inline + `used`, so the function-local
statics `v`/`h` are WEAK objects reached through the GOT, as in retail).

Status: near match. The instructions match retail; only the placement of two
case blocks differs (23 diff lines, ignoring literal words).

- Retail block order after the jump table: 104, common tail, '3'/'4'
  (spawn 75), 66 (toggle +0x450), 98, '1' (spawn 66), '2' (spawn 137), 101.
- Compiled order: 104, tail, '1', '2', '3'/'4', 66, 98, 101 (case-value order).
- Source case order has no effect: all 7 tried orders give the same object.
  `__builtin_expect` on the '1'/'2' or 66 conditions, an explicit `default`,
  an `int` released flag, separate '3'/'4' labels and `!input.PressedDown`
  per case also did not help (or made it worse).

Decoded behaviour: key 49/50/51-52 spawn spawn points 66/137/75 on key
release; key 66 on key press toggles the bool at +0x450 of the object that the
player's primary vtable slot 17 (+68) returns; keys 104/98 add/subtract 0.05f
to `v`, clamp to +/-1.0f and store it at `Player::s_player`+0x44c; key 101 calls
Character vtable slot 98 (+392) with (156, 1.0f, 0, 6, 125, 0), zeroes `v`
and `h`, then calls `Character::lean(156, 0, 0)`.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Every case edge has the same probability (12.5%) and frequency (1250), so the order of the case blocks is decided by
ties. Lowering the edges of '1' and '2', or giving the inner tests 50%, did not give retail's order in the simulation.
With changed probabilities it also moved the block of case 104, so it says little here. No proposal.

## Diagnosis r21-d18 (no changed form compiled; attempts unchanged: 6)

The saved form was recompiled unchanged; the simulator gives its real block order. Then all 40320 orders of the eight
switch edges were simulated. 48 of them give retail's order, for example 66, 104, 98, '1', '2', 101, '3'/'4', with the
default edge anywhere. In all 48 the last case edge is '3'/'4', 104 or 98, and '1', '2', 101 follow each other. So the
switch edges are in another order than the case values, and no other change is needed.

One way to reorder them is an explicit empty case that equals the default: GCC removes its edge and moves the last edge
into the gap. This was modelled with up to two empty cases in each gap and up to six before '1', at most seven in
total, with every removal order for up to five and a sample above that. None gives retail's order. The solutions found
in a wider model need a case between '2' and '3', which cannot exist. No proposal.

Free recheck 2026-12-25 (not counted): `DPBikeKeyboard.cpp` in today's `tu-debug-console`: 304/304, 74 differing bytes.

## Round 30 (r30-w8): saved form rebuilt unchanged with dumps, no new form compiled

Attempts stay at 6. In the simulator the seven case blocks got every combination of the frequencies 1250, 1249 and 1248. Only one of the 2187 gives retail's
order: 1249 for '1', 1248 for '2' and 101, 1250 for the others. Other estimates for the tests inside the cases (10%, 29%, 39%, 50%, 71%) change
nothing. So retail's order is a tie, or nearly one, and no source form follows from it.
