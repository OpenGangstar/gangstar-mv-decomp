# Explosion::updateShakeFx (0x2c3618, 228 bytes)

Status: nonmatching (scheduling). Source is in ExplosionUpdateShakeFx.cpp.

Best result: right size, every relocation matches, 60 non-relocation bytes
different. The prologue, the timer update and the clamp all match.

Retail evaluates each random component completely before the next
`lrand48()` call: `lrand48`, `__aeabi_idivmod`, `__aeabi_i2f`, then `fmul 0.01`.
GCC calls `lrand48()` three times first, then does the arithmetic at each use.
This is probably temporary-expression replacement of the single-use SSA
values.

Forms tried, all with the same or worse result:

1. separate float locals
2. direct writes to the returned vector, then `*=`
3. a 3-element array loop (the loop is kept: 196 bytes)
4. a vector3d temporary with `operator*` (61 bytes different)

Something in the original keeps each value from being sunk, such as a use
in another block or a memory temporary.
