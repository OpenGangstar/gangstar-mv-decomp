# CollisionHelpers::Segment2D::classify (0x29c8c8, 82 bytes)

Status: nonmatching after 5 attempts (round 8, worker `world`).

Semantics are certain: `(a.y - p.y) * (b.x - a.x) - (a.x - p.x) * (b.y - a.y)`
with endpoints a at +4 and b at +12, soft-float PLT calls `__aeabi_fsub`
(0x27e8a4) and `__aeabi_fmul`. Retail evaluates `a.x - p.x` first and keeps it
in r8 until the final multiply, loading each field just before its use.
Every tried spelling (temporaries, one expression, b2Vec2 operator-,
explicit ordering, `-(dx * ey) + dy * ex`) compiles to the same order:
`dy * ex` first, then `dx`. Size matches only for some spellings.
