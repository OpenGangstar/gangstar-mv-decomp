# GS3DStuff::FindAMesh research

Inactive source for `_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE`
(0x29075d, 248 bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md
flags. No credit. Adapted from WCH GS3DStuff.cpp.

## Retail behaviour
Miami adds three things to WCH:
- the lower-case "plane" and "jump" markers;
- a `getSceneNodeFromUID("shadow-mesh")` test in the mesh condition;
- in the child loop, a returned mesh is rejected when it equals the node's
  "shadow-mesh" child.

Vtable: +184 updateAbsolutePosition(false), +188 getType ('daem' 0x6d656164,
'daes' 0x73656164), +84 getUID. The child list root is at node+244 and each
child's hook is at node+4.

Strings: 0x5b83cc Plane, 0x5b83d4 Jump, 0x5d0920 plane, 0x5b83dc jump,
0x5b83e4 shadow-mesh.

## Key finding
Retail's child loop has **no loop-header copy**. It is top-tested with an
unconditional back edge, and the "shadow-mesh" address is hoisted above the
first test. Plain `-O2` always rotates the loop: 252 bytes, non_reloc_diff 54.
Adding `-fno-tree-ch` to the unit gives 248 = 248 with **non_reloc_diff 1**.
The only remaining difference is the operand order of the loop compare:
retail has `cmp r7(end), r6(child)`, ours `cmp r6, r7`. GS3DStuff::CleanNode
(nonmatching/rendering/GS3DStuffCleanNode.*) shows the same uncopied-loop
shape, so GS3DStuff.cpp may have been built without tree-ch, or with a loop
form that defeats it. That is unverified.

## Attempts (6)
1. WCH form plus the Miami additions: 252 bytes.
2. `__attribute__((cold))`: 248 bytes but non_reloc_diff 182 (size-optimized).
3. `__builtin_expect` in the loop condition: still copied.
4. `-fno-tree-ch`: non_reloc_diff 1.
5. `&root != child` operand order: unchanged.
6. Hoisted `end` variable: unchanged.
The kept source is variant 6. It needs `-fno-tree-ch` to reproduce the near match.

## Next hypothesis
Find a source loop form that stops tree-ch without the flag; GCC's
`do_while_loop_p` needs an empty latch and a header that is more than its
condition. The operand order may follow from that form.

## Round 6
The coordinator accepted `-fno-tree-ch` as a unit flag. The residue is still
the compare operand order (non_reloc_diff 1), the same as GS3DStuff::CleanNode
under the same flag (see GS3DStuffCleanNode.md, round-6 section: source operand
order, a hoisted end local and a base-class root hook all leave it unchanged).
There is no new attempt this round because the same canonicalization blocks
both functions.

## Round-11 lead (not tried here: attempt budget is spent)

setupRenderLayer (0x339a80) had the same one-byte `cmp` operand-order diff. It
matched exactly after two changes: `-fno-tree-ch`, and writing the loop as an
iterator class whose `operator!=` is `!(a == b)`, compared against a
`childrenEnd()` that is recomputed inline in the loop condition. A raw
`hook != &node->children` or `&node->children != hook` keeps the wrong order.
See src/game/rendering/SetupRenderLayer.cpp.
