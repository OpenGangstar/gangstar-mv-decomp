# ManagedBroadPhasePair::isIntersecting2D (0x2a32d4, 94 bytes)

Status: nonmatching after 5 attempts (round 8, worker `world`).

Semantics: boxes at +8 and +32 (aabbox3d<float>); returns
`A.min.X <= B.max.X && A.min.Y <= B.max.Y && A.max.X >= B.min.X && A.max.Y >= B.min.Y`
via `__aeabi_fcmple` (0x27edcc) and `__aeabi_fcmpge` (0x27e97c). Eight scalar
locals (any declaration order) or an inline helper taking eight floats give
the right size, control flow and call sequence. Only the prologue differs:
retail copies `this` to r3 before the eight loads (`ldr r2,[r3,#24]; ldr r0,[r0,#8]`)
while ours loads `[r0,#24]` first. Whole-box copies are not scalarised and an
inline helper taking box references sinks the loads past the calls.
