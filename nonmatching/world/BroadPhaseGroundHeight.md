# ManagedBroadPhasePair::getGroundHeight research

Inactive source for `_ZN21ManagedBroadPhasePair15getGroundHeightERKN6glitch4core8vector3dIfEE`
(0x2a3335, 416 bytes). No credit and no WCH counterpart.
Flags: default Miami set. Externals: PLT `__aeabi_fsub/fmul/fadd/fdiv`.

## Layout and behaviour

- this+0 pair.
- pair+12 body. The body has position at +4/+8 and a heights pointer at +144 (floats at +12, +16, +28).
- pair+88 holds three b2Vec2 triangle vertices, read through a `const b2Vec2*`. That pointer form is required for retail's `pair+96` / `pair+104` base registers.
- The function returns a barycentric height interpolation.

## Attempts (6)

1. Plain component access: the vertex address bases were folded.
2. Unrolled loop into a world array: no change.
3. `const b2Vec2* vertices`: the vertex section matches.
4. **Kept source:** `edge = b - a` first, then `-(a.y - c.y) * edge.x + edge.y * (a.x - c.x)`. The denominator order is now close. In the first fmul, retail passes the negation in r0 and edge.x in r1; ours swaps them.
5. Swapping the source operands: identical output (canonicalised).
6. Spelling it `X - Y*Z`: worse.

## Remaining difference

- The first denominator fmul has its operand registers swapped, as above.
- Retail rematerialises `heights->first` (`ldr [r5,#12]`) at every use. Ours keeps it in r7 and spills it, which also moves the stack slots from sp+8/sp+12 to sp+0/sp+8.

## Next hypothesis

The heights may be read through an inline accessor or array indexing, so each use is a separate load expression. The negation may come from a negated inline helper, for example `-b2Cross(...)`.
