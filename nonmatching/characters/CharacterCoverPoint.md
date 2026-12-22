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
