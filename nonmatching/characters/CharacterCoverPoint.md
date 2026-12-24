# Character::getCoverPoint (0x311474, 366 B): nonmatching

Source: `CharacterCoverPoint.cpp` (unit `character-cover-point`, removed from config).
It is a static function: r0 is the b2Shape*. Circle shapes (type 0) call the
shape virtual at +4 (TestSegment) and return -1 on a miss or -2 on a hit.
Polygon shapes (type 1) tail-call GS3DStuff::TestSegment. maxLambda is 1.0f.

Structure, branch layout, prologue, register use and the fmul sequence
match. The remaining difference is libcall order:

- Circle end point: retail computes both rotated components
  (u.x is spilled to [sp,#12]) and then adds position.x and position.y.
  GCC adds position.x right after u.x, before computing u.y.
- Extension (p1 = p1 + 2*(p2 - p1)): retail computes 2dx and 2dy, then
  fadd(2dy, p1.y) and fadd(2dx, p1.x). GCC emits fadd(p1.x, 2dx) early,
  so the operand order is swapped.

These forms gave identical bytes: explicit scalar statements, Box2D-style
POD operators, constructor-based b2Vec2 operators, and a temp plus
`operator+=`. Also tried: `T.position + R*v` vs `R*v + T.position`, and
`p1 + 2*d` vs `2*d + p1`. Further work could test whether the retail TU
used non-inlined (out-of-line COMDAT) b2Vec2 helpers, or a different
-fno-tree-* behaviour.

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

- Circle end: retail computes both components of the scaled vector first and stores y before x. The exact function `CollisionHelpers::canGoToPoint` has
  this shape. Its operators declare `b2Vec2 v;`, assign the components and return it. The inlined empty constructor splits the block, so
  the products are not merged into the sums.
- Extension: the same operators explain the order y, x. They do not explain the operand order. Retail adds `2d + p1`, ours `p1 + 2d`, because
  GCC puts the older SSA name first and the reused load of p1 is older.
- The test of the circle result is a branch in retail (`cmp; beq` to a shared -1) and arithmetic in ours. The cause is open.
- No form explains all three, so there is no proposal.

Free recheck 2026-12-25 (not counted): `CharacterCoverPoint.cpp` in today's `tu-character`: 364/366, 173 differing bytes.
