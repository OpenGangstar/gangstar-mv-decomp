# PhysicAttributes::~PhysicAttributes research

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
