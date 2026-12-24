# Trail::BuildPoint(int, bool) — 0x2e1ed0, 776 bytes (nonmatching)

Source: `TrailBuildPoint.cpp` (adapted from WCH src/game/world/Trail.cpp:358).
Mode: `miami_got_generic_v1`. Flags: the standard Thumb flags plus `-fno-rtti`.
Externals: soft-float PLT calls (`__aeabi_fsub/fmul/fadd/fdiv/f2d/d2f`, `sqrt`),
`vector3d<float>::normalize`, `IBuffer::map`, `SMapBufferWrite::~SMapBufferWrite`.
The local rodata is `g_trailTexOffsetY` (24 bytes: 0, 1, .25, .5, .5, .75).

## What the retail code shows
- `direction` and `normal` are zero-initialised (default ctor), and both escape to `normalize`.
- The normal is right x direction, folded as `(-d.Y)*R.Z + d.Z*R.Y`, etc. (fadd of a
  negated product). Writing the products explicitly with a unary minus reproduces
  the fold, while glitch `crossProduct`, `-(d x R)` and `(-d) x R` do not.
- The normal components are stored as they are computed (component assignment).
  The `right` components are loaded before the first store, so they come from a local copy.
- The length is `0 + (float)sqrt(double(len2)) / 1000`. The map, the vertex writes and the
  transparent branch follow WCH.

## Attempts (6, measure only)
1. WCH form: size 760, wrong cross-product shape.
2. `-direction.crossProduct(right)`: 780, fsub plus sign flip, no fold.
3. `(-direction).crossProduct(right)`: 784, negations precomputed, no fold.
4. Explicit `Vector3(...)` temp: 796, fold present but X is spilled before the stores.
5. Component assignment, `right` by reference: 740, `right` reloaded after each store.
6. Component assignment, `right` local copy: **size 776 = retail**, 182 differing
   op lines.

## Remaining diff
Register and stack-slot choice, plus the operand order of commutative soft-float
calls in the cross product (for example retail `fmul(R.Z, d.X)`, ours `fmul(d.X, R.Z)`).
Retail also keeps d.Y and d.Z in [sp+0]/r6 loaded up front. The later p1/p2 stores use
swapped slots (sp+0 vs sp+4).

## Next hypothesis
Order the component expressions so that d.Y and d.Z are read before `right` is copied,
or copy `direction` components into locals. Then permute the product operand order
per component until the canonicalised order matches.

## Diagnosis, round 21 (r21-d13, no new attempt)

The saved form was compiled unchanged: 776 of 776 bytes. The round 21 proposal 0x2e1ed0 has a full body. It gives
`crossProduct` a named result, which GCC inlines late, with the operand order of retail's listing. Not compiled,
because the limit of 6 attempts is reached.

## Attempt 7 (round 22, r22-x2): `TrailBuildPoint.patch`

One extra compile allowed by the user: `normal = points[index].right.crossProduct(direction)` with a named result in
`crossProduct`, compiled in the real unit `tu-trail`. Attempts so far: 7.

Result: miss, but close. 776 bytes against 776; 28 bytes differ outside the relocation fields (461 before), the first at
+0x216. The cross product, the load order, the frame and all stack slots agree with retail.

The only difference left is in the block that writes the two vertices (+0x216 to +0x247): r2 and r3 take turns differently
as scratch registers. Retail loads p1.X from sp+24 into r2 before `lsls r3, r3, #3`; ours loads it into r3 after both
vertex addresses are computed, and the exchange continues to the store of `leftVertex.u`.

The patch also gives the color its own struct (`TrailColor`) in `TrailVertex` and `Trail`. The other selections of the
unit keep their exact object bytes with it.

## Round 24 (r24-d2, diagnosis, no attempt used)

Attempt 7 was rebuilt unchanged; the differences are only in +0x216 to +0x247. Retail loads p1.X, p1.Y, p1.Z and the first color all into r2, so
r3 is taken during the whole write of the left vertex. It holds `index * 72`, which is needed again for the right vertex. The address of the
right vertex is therefore computed after the left one is written. The next form (rollout/r21/proposals-4/0x2e1ed0.md, not compiled) declares
`rightVertex` after `leftVertex.color = color;`. Attempts so far: 7.
