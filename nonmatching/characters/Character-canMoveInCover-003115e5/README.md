# Character::canMoveInCover(bool) const (`_ZNK9Character14canMoveInCoverEb`, 0x3115e4, 336 B)

Status: nonmatching after 6 attempts. Source: `canMoveInCover` in
`../CharacterTuNearMisses/CharacterTuNearMisses.cpp` with `declarations-6.patch`.
Size is 336 / 336 with 38 differing bytes.

Findings:
- The cover direction at 0x3f4 is the `vector3d<float>` member `coverNormal`. The function converts it to a
  `b2Vec2` and later reads X and Y again for the side vector.
- Retail loads Y twice. The negation reads it as an integer, so the RTL pass that removes the second load of
  X cannot merge the Y loads. This needs a store between the two reads at the tree level.
- The offset factor is 1.001f. The earlier source had 1.0025f.

The only difference left is the order at the start: retail stores `segment.p1` before it loads the
normal, ours loads the normal first (instructions +0x16 to +0x3a).

Attempts:
- Four earlier forms with a separate `b2Vec2` member: 148 differing bytes, or 344 B.
- The normal copied to a local before `segment.p1 = position` (current source): 38 differing bytes.
- `segment.p1` first, then the normal stored in `segment.p2` and subtracted from there: 340 B. The order at the
  start is then right and the only extra instructions are the two stores to `segment.p2` with a register move.
  The original therefore has something between the reads that leaves no store behind.

Data: 0x3d4 bool cover side; 0x42c b2Shape* cover shape; 0x550 b2Body* (position at +4).
getCoverPoint is static: (b2Shape*, float&, b2Vec2&, b2Segment&, bool, bool), returning -1 on failure.

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

Read again against the listing, without a compile. Two ideas were rejected by reasoning: passing the normal to `getCoverPoint` as its output argument would leave
the two stores, and assigning `behind` to `segment.p2` first should leave stores as the third form did. No new form.

Free recheck 2026-12-25 (not counted): `CharacterTuNearMisses.cpp` in today's `tu-character`: 336/336, 38 differing bytes.
