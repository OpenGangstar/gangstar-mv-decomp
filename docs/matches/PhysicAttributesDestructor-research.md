# PhysicAttributes::~PhysicAttributes research

## Update 2026-12-25: matched

Attempt 7 (round 31, r31-w1) matches both destructors, 296 bytes each at 0x2ac2fc (D1) and 0x2ac424 (D2), in the unit `tu-physic-attributes`.
The only change from attempt 6 is the test of the pool id: `if (m_poolId < 0 || m_poolId >= 50) return;` in front of the body, where
attempt 6 had the body inside the opposite condition.

**Cause.** The members are destroyed in a cleanup region around the body. A `return` in the body leaves this region with a jump,
while the end of the body falls out of it, so there are two ways out. When GCC lowers the region (`012t.eh`) it copies a small cleanup for each way out
instead of sharing it. Both copies of the member destructors reach the register passes; cross jumping then merges their
equal ends and leaves the two different beginnings. This is the second test of `finish` and `start` at 0x2ac402. The notes below ruled out an early `return`,
because it is sent to a label in front of the member destructors. That was an assumption, never compiled, and it is wrong.

The vectors of the two members now use the unit's `GameVectorBase` and `GameVector` in place of `PodVector`, which was removed. `PathNode`, the element
type with an empty destructor, is inferred. GetRandomDestination, which changed by four bytes in attempt 6, stays exact in the present unit.
Attempts: 7.

The text below is the earlier history. The inactive source it mentions was removed.

Inactive source for `_ZN16PhysicAttributesD1Ev` (0x2ac2fc, 296 bytes) and
`_ZN16PhysicAttributesD2Ev` (0x2ac424, 296 bytes). The bodies are identical. No credit.

Status: nonmatching, 6 attempts (limit reached). Ours is 284 bytes, 131 instructions against
137, for both.

## Attempts

1 to 4. By legacy-b in a separate unit, best 284 bytes. The registers of the body loop and the
   order of the `DestroyBody` arguments differed. That source was never committed.
5. In the unit `tu-physic-attributes`, with the unit's own vector classes, a test of the user
   data around both the `delete` and the store, and a two-argument `operator delete[]` in place
   of `~PhysicInfo`. Everything up to the path vector agrees. IntersectSegmentWithHeightMap,
   which has a local PhysicInfo, stops matching.
6. **Kept:** the same with `~PhysicInfo() {}` as the unit has it. The destructors have the same
   code as in attempt 5. IntersectSegmentWithHeightMap matches again, but GetRandomDestination
   then differs in 4 bytes at +0x1b4.

## Remaining difference

Only the start of the path vector's destructor differs (retail 0x2ac3ba and 0x2ac402):

- Retail has a second copy of the block that loads and compares `finish` and `start`, at the end
  of the function, for instances with a pool id of 50 or more. Ours branches to the one copy.
- In the copy on the main path retail loads `start` before `finish`; ours does the reverse.
- The branches `bls` and `bgt` over an unconditional `b` in retail follow from the greater
  distance. With the extra block they account for the 12 bytes.

The extra copy looks like a block duplicated by basic block reordering. That would need other
edge frequencies than ours. This is an inference from the listing; no dump was read.

## Findings

- `if (info) { delete info; body->userData = 0; }` gives retail's body loop, including the
  order in which the body and `s_world` are loaded.
- `delete[]` on PhysicInfo leaves no element loop with the empty destructor either.
- The source follows the retail listing. No decompiler output was used.

## Round 21 (r21-d2, no attempt used)

Retail has a second copy of the test at the head of the loop over the last vector, placed before the `m_infos` block. It addresses `this` through r0, which only happens to a
block that already existed before the register copies are propagated. It is therefore not a copy made by the block reordering, as assumed above. What makes the
copy, source or a tree pass, was not found. An early `return` is ruled out, because GCC sends it to the label before the member destructors. No form to propose. Attempts: 6 of 6.

## Round 29 (r29-w1, no attempt used)

The saved form was rebuilt unchanged in the present unit: 284 bytes against 296 for both destructors.

- The reversed loads on the main path need no other source order. Retail has the store `m_infos = 0`, both loads and the comparison in one basic
  block. The zero and `finish` both use r3, so `finish` has to wait for the store and the scheduler puts `start` first. Ours has the
  loads in a block of their own, because two paths lead to it.
- So the only cause is that the block `finish`, `start`, comparison exists twice before register allocation, once for each path. The copy for
  a pool id of 50 or more still has its comparison, so jump threading did not make it: threading copies a block only when the result is known.
  A `return` in a destructor goes to a label in front of the member cleanups, so it does not copy them either.
- The four bytes in GetRandomDestination (attempt 6) come from the order of a hash table keyed by declaration numbers (127 slots), see
  `docs/matches/PhysicAttributes-SetHeightAttributes-research.md`. Any change in the number of temporaries before that function can move them.

No form to propose. Attempts: 6 of 6.
