# Character::getCoverPoint research

Update 2026-12-25: matched in `tu-character`, 366 bytes, round 29, 4 attempts in that visit.

What made it match:

- The operators follow Box2D: `operator+` and `b2Mul()` declare `b2Vec2 v;`, call `v.Set(...)` and return it. The inlined empty constructor
  leaves a label that ends the basic block, so both products are computed before the sums. The rest of the unit stays exact with this `operator+`.
- The extension is a local `direction` whose two members are multiplied in place. The products then belong to the function itself and have
  older SSA names than the inlined loads of `p1`. GCC puts the older name first in a sum, which gives retail's operand order.
- There is one `int result = -1;` and one `return`. The three paths that give -1 then share one block. That keeps the circle test a branch
  (separate `return` statements become arithmetic on the condition), and the negative return heuristic makes the null shape the likely path.

Attempts of round 29: `return` statements with Box2D operators in every place (386 / 366); in-place operators for the difference and the
product, `bool TestSegment` (368 / 366, 75 differing); the local `direction` and a result variable after the null test (364 / 366); the matched form.

The older history follows.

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
