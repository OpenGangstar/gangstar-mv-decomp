# CollisionHelpers::intersect(Circle2D, Segment2D, float&, b2Vec2&) (0x29cbdc, 108 bytes)

Status: nonmatching after 5 attempts (round 8, worker `world`).

Semantics: `closest = segment.getClosestPoint(circle.center, t);` then
`return radius * radius > dx * dx + dy * dy` with dx/dy from `closest - center`
(Circle2D centre +4, radius +12). PLT helpers: `__aeabi_fmul`, `__aeabi_fsub`
(0x27e8a4), `__aeabi_fadd` (0x27efdc), `__aeabi_fcmpgt` (0x27e838).

The archived source (`radiusSq` local, b2Vec2 difference) gives the same
registers and calls; only the `radius * radius` multiply is placed after
the distance sum instead of right after the closest-point copy. Variants
tried: radiusSq first with scalar dx/dy; `<` form; b2DistanceSquared helper;
inline `radius * radius` with dx/dy temporaries (right size, worse
registers).
