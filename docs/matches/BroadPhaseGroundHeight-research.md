# ManagedBroadPhasePair::getGroundHeight research

## Update 2026-12-25: matched

Byte-exact (416 bytes, 0x2a3334) in `src/game/world/PhysicAttributes.cpp` without hints; 2 attempts in this visit, 11 in total.

- Attempt 10: the three corners as `vector3df` with their heights. 436 bytes. All heights are loaded early and the pointer to them dies, so they cannot
  be read again from memory. It did show the right order of the final sum, because the first height was not a plain local.
- Attempt 11: the form of attempt 9 with two changes, exact.
  - `base` is read after the third corner. Retail's stack has the vertex address alone at sp+0 while `edge.y` starts a new slot, so
    another long-lived value takes sp+0 after the vertex address is dead. That is the height, which is then read again from memory and never stored.
  - The final sum starts with `heights->first` instead of `base`. The front end moves a plain local variable behind an expression in a commutative
    operation, but not a member read. Both are the same value after redundancy elimination.

The history before the match follows.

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

## Round 21 (r21-d2)

- Products follow SSA versions. Values made in an inlined `operator-` have higher versions than the caller's own temporaries, which gives retail's operand order.
- `heights->first` is read again at every use when it is loaded once, never written and gets no register; GCC then uses the memory itself and no stack slot.

A form is written down as the round 21 proposal; it has not been compiled. Attempts: 8 counted (6 earlier, 2 in round 21). In round 21 two versions of one snippet repeated its vector differences and denominator with other names. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
A form is written down as the round 21 proposal; it has not been compiled. Attempts: 6 of 6.

## Attempt 9: `BroadPhaseGroundHeight.patch`

Round 21, worker r21-x2; one extra compile allowed by the user. Attempts so far: 9 (six above, two compiler snippets that repeated parts of the function,
and this form).

Box2D's `operator+` and `operator-`, and the first height read into a named `base` at the start. Result: 414 bytes
against 416, 82 differ outside relocations. The denominator now has retail's operand order, and the height is
reloaded at each use as in retail. Two differences are left:

- Stack slots: `point`, the vertex address, `edge.y` and `point.X` are at sp+8, sp+4, sp+4 and sp+4; retail has
  sp+4, sp+0, sp+8 and sp+8.
- One product or sum takes the reloaded height as its second operand (`ldr r1, [r5, #12]`). Retail moves the other value
  to r1 and loads the height into r0, which is the missing instruction.

The selected functions of the unit stay the same with this patch.
