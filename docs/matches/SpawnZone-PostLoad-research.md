# SpawnZone::PostLoad (0x32ed18, 712 bytes)

## Update 2026-12-25: matched

All 712 bytes match, and the whole unit `tu-spawn-point` is exact. The function is in
`src/game/world/SpawnPoint.cpp`. This visit used one attempt, so there are 8 in total.

The matching form is the one from round 22 (704 bytes, frame 0x5c) with one change: the rotation is
copied with `memcpy(&info.rotation, &point->rotation, sizeof(info.rotation))` in both loops.

Causes, now confirmed by the exact bytes:

- Retail copies the rotation as a block (`ldmia`/`stmia`). Since `SpawnPoint::Load` was matched, `quaternion`
  has an `operator=` of its own that copies member by member. That replaced the block copy, and the
  frame fell from 0x64 to 0x5c. The memcpy restores the block copy without changing `quaternion`.
- The constructor of the record sets its first two fields before the members that are left alone.
  These two stores form a block of their own in front of the `memset`, so the call heuristic does not
  apply to the test of the box and the GOT base stays in sl, as round 21 predicted.
- The record's construction leaves no floating-point constant behind, so loop-invariant motion spends
  its places on the stack addresses that retail keeps.

Whether retail used memcpy or a type with an implicit copy is not known. `vector3d(NoInit)` and
`quaternion(NoInit)` are inferred.

## History before the match

Source: `SpawnZonePostLoad.cpp`, measured in `tu-spawn-point`.

Best result: 684 code bytes against 708, 157 normalized lines. The block order, the calls and
the kind tests match.

What it does: zones of kind 6, 17 or 5 collect the placed spawn points of these kinds inside
their box, zones of kind 16 collect all placed points of kind 16, and all other zones take their
points from the height map (`FillPointsFromZone`). Then `points` gets a pointer to each entry.

What is left: retail keeps two more stack addresses in registers or spill slots, those of
`info.rotation.X` and `info.rotation.Y` (sp+0x44 and sp+0x48), and uses them for the zero stores
and the rotation copy. Its frame is 0x64 against 0x5c, and the spill slots follow from that.

| Form | Code bytes | Normalized diff lines |
| --- | --- | --- |
| inline predicate and inline add helper | 668 | 399 |
| the same with the position copied before the box test | 680 | 400 |
| the same with the predicate inverted | 680 | 395 |
| conditions and point record written in place (kept) | 684 | 157 |
| kept form with an inline rotation setter through a pointer | 684 | 157 |

- The kind tests are written 17, 6, 5: GCC swaps the first pair, and retail tests 6 first.
- `inside &= a && b;` per axis gives retail's `ands` and `tst` in the box test.
- The zeroed record comes from a constructor that clears the whole object.

## Round 21 (r21-d23)

The kept form was rebuilt unchanged and reproduces 684 of 708 code bytes. One changed form was
compiled (attempt 6 of 6): the record constructor leaves `position` and `rotation` alone and only clears
the object (`explicit vector3d(NoInit) {}`, `explicit quaternion(NoInit) {}`). It gives 708 of 712
bytes including the literal pool, and retail's frame of 0x64. It is not exact.

Cause of the missing addresses: loop-invariant motion moves eight values in this loop. The kept
form spends two of the eight places on the constants 0.0f and 1.0f of the member constructors. Without
them info+20 and info+24 are moved as well, as in retail. So retail very probably has no
floating-point constant in the record's construction.

Cause of what is left in attempt 6: the `memset` is now in the first block after the box test. The
call heuristic predicts that block at 29% instead of 50% (13.7% instead of 28% in the kind 16 loop).
The block frequencies fall, the record base and the zero lose priority in the allocator, and the
GOT base takes r7 instead of retail's sl. The other register and slot changes are consistent with that. The
kept form has a separate block (the `position` constructor) before the `memset` and no call heuristic.

Open: a first block without a call that leaves no floating-point constant behind. A complete proposal is
in `rollout/r21/proposals/0x32ed18.md` of the pool. Attempts used: 6 of 6.

## Round 22: approved form compiled in the unit (one compile that the user approved)

Attempts so far: 7. No attempt is left.

`SpawnZonePostLoad.patch` (against `src/game/world/SpawnPoint.cpp`) holds the compiled form: the approved body and
constructors, with the views the saved form asks for. The unit's `SpawnPoint` members are renamed to the names in the
body (`kind`, `physicsType`, `physicsFlags`).

Result: 704/712 bytes with the literal pool, 445 differing bytes outside relocations in the common length, the
first at +0xc (a literal pool offset). The frame is 0x5c, where retail has 0x64. The GOT base is in sl, as in
retail and as predicted. Attempt 6 had 708 bytes and retail's frame, but the GOT base in r7.

One thing differs from the basis of the prediction: attempt 6 was built on an older copy of the unit, where `quaternion`
had no assignment operator of its own. `SpawnPoint::Load` has since added one. Its effect on this function was not measured.

With the patch, every other selected function of the unit has retail's bytes at object level. The
declarations alone, without the function, passed `tryunit` for the whole unit.
