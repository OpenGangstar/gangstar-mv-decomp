# GS3DStuff::CleanNode research

Inactive source for `_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE`
(0x28fb85, 104 bytes, GOT mode `miami_got_generic_v1`; flags as in RECIPE.md,
with `-fno-rtti`). No credit. Adapted from WCH GS3DStuff.cpp.

Miami facts: the intrusive child list is at node+240, with its root hook at
+244 and the hook of each child at node+4 (`static_cast` from the hook gives
the null-checked `-4`). `getName` is vtable +36 and `remove` is +104. The
removal check calls the out-of-line `ISceneNode::getChildren() const`
twice, comparing begin `[list+4]` against end `list+4`. The marker
string "_PIVOT" is at 0x5b8370. Externals: PLT `strstr`, `getChildren`.

Measure: size 104 = 104, non_reloc_diff 67. Everything matches except the
child loop. Retail has no loop-header copy: it jumps straight to the test
`cmp end, it; bne body`. GCC 4.4 here duplicates the test before the loop
(`cmp it, end; beq`), which also reschedules the body.

## Attempts (3)
1. WCH-style `while (child != &root)`: header copied.
2. Goto into a do-while: identical output.
3. `while (child != Children.end())` with inline begin()/end(): identical output.

## Next hypothesis
Retail's header was probably not a lone condition (GCC's `do_while_loop_p`
skips copying), or loop-header copying judged the loop cold. Try an iterator
class whose `!=`/`end()` leaves a statement in the header.

## Round 6: `-fno-tree-ch` (accepted unit flag)
Adding `-fno-tree-ch` gives 104 = 104 with **non_reloc_diff 1**. The loop
shape, scheduling and literal pool now all match. The only difference is the
operand order of the loop compare: retail has `cmp r5(end), r4(child)`, ours
`cmp r4, r5`. GS3DStuff::FindAMesh has exactly the same residue.

Round-6 attempts:
1. The flag on the kept source: non_reloc_diff 1.
2. `end` hoisted into a local before `child`, with `end != child`:
   non_reloc_diff 7 (the prologue gets rescheduled).
3. `Children.end() != child`: non_reloc_diff 1, compare unchanged.
4. List header modelled as a base-class hook (end() returns `this`): non_reloc_diff 1.

GCC canonicalizes the compare order (probably by SSA version or pseudo order),
so the source order of the operands is ignored. Next idea: an iterator type
whose `operator!=` compares in the other order, or a loop over ISceneNode*
whose hook addresses are compared.

## Round 7
Variant: end loaded from a const member reference
(`const SceneNodeList& children = node->Children; const SceneNodeHook* const end = children.end(); while (child != end)`).
Result: non_reloc_diff 7. The prologue is rescheduled (end computed before the
child load), and the compare is still `cmp r4(child), r5(end)`. Reverted to
the non_reloc_diff 1 form.

## Round-11 lead (not tried here: attempt budget is spent)

setupRenderLayer (0x339a80) had the same one-byte `cmp` operand-order diff. It
matched exactly after two changes: `-fno-tree-ch`, and writing the loop as an
iterator class whose `operator!=` is `!(a == b)`, compared against a
`childrenEnd()` that is recomputed inline in the loop condition. A raw
`hook != &node->children` or `&node->children != hook` keeps the wrong order.
See src/game/rendering/SetupRenderLayer.cpp.
