# CStreamTextureManager::Uninit (0x2e1b88, 92 B), near match

- Unit shape: plain (non-GOT). Externals: `_ZN14CStreamTextureD1Ev`, `_ZdlPv`, and
  `std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >::_M_fill_insert`.
- Best result: 92 = 92 bytes, non_reloc_diff 2 at +0x36. That is the loop compare:
  retail has `cmp r0, r4; bhi`, compiled has `cmp r4, r0; bcc`.
- The index variable must be `int`, compared against the unsigned `size()`.
  An `unsigned` index loses the `adds r2, r4, #0` copy (88 B).
- Writing the condition as `size() > i` does not change the operand order.
  `-fno-ivopts` has no effect.
- This is the same compare-operand-order problem as GS3DStuff::CleanNode.
- Status: 6/6 attempts used (round 11). Parked.

## Round-11 lead (not tried here: attempt budget is spent)

setupRenderLayer (0x339a80) had the same one-byte `cmp` operand-order diff. It
matched exactly after two changes: `-fno-tree-ch`, and writing the loop as an
iterator class whose `operator!=` is `!(a == b)`, compared against a
`childrenEnd()` that is recomputed inline in the loop condition. A raw
`hook != &node->children` or `&node->children != hook` keeps the wrong order.
See src/game/rendering/SetupRenderLayer.cpp.
