# Character::canMoveInCover(bool) const (`_ZNK9Character14canMoveInCoverEb`, 0x3115e4, 336 B)

Status: nonmatching after 4 attempts (round 6, worker audio). Unit `character-can-move-in-cover`, GOT generic mode (got-tools-v2).

Best result: sizes equal at 336 B, 148 non-reloc diffs. All of them come from register allocation and the order of the
coverDirection loads. The control flow, calls, constants and colour handling match.

Retail details:
- Retail keeps the GOT base in r8 and materialises 0x3f8 in r7.
- It loads coverDirection.x into sl and coverDirection.y into sb, computes position - direction, then **reloads**
  coverDirection.y (`ldr r6, [r5, r7]`) before negating it for the side vector. coverDirection.x is not reloaded.
- Our build loads each component once.

Tried:
- The plain form.
- Storing `segment.p2 = position - coverDirection` first. Both components are then reloaded: 344 B.
- A local copy of x plus the p2 store: the reload disappears again, 336 B.
- `-fno-tree-fre`: no change, so the difference arises in RTL or IRA rather than in tree FRE.

Possible lead: the retail side vector might read y through a different field or type view (for example a union or
a second b2Vec2 member at 0x3f4) that value numbering does not unify.

Data: 0x3d4 bool cover side; 0x3f4 b2Vec2 cover direction; 0x42c b2Shape* cover shape;
0x550 b2Body* (position at +4). gDebugNPCCover is reached through the GOT (slot 0x3014).
getCoverPoint is static: (b2Shape*, float&, b2Vec2&, b2Segment&, bool, bool), returning -1 on failure.
