# CustomSkyBoxSceneNode::setSkyColor (0x2de2d4, 592 B), nonmatching

Source: `CustomSkyBoxSkyColor.cpp`. This would be a GOT unit with a jump
table for rows 0 to 6. The harness was not run.

Local opcode diff: 286 against 286 instructions, 44 lines. The only
differences are spill-slot assignments:
- the vertex streams pointer is at sp+96 in ours, sp+88 in retail;
- the two hoisted, truncated brightened channels are at 88/92 in ours,
  92/96 in retail;
- the third color's channels 2 and 3 are at 16/12 in ours, 12/16 in
  retail.
Every instruction and register otherwise matches, including the jump
table cases and the block order.

Things that mattered:
- the clamp as an if/else store into the copied color: the else arm
  truncates, and the 0 and 1 sums are hoisted;
- the case order 6,4,5,3,2,1,0 in the source;
- `__builtin_expect(flags & 0x20, 1)` in the inline `IBuffer::unmap`, so
  the commit call stays inline;
- `__builtin_expect` on the vertex streams release, so the delete is
  cold.

Variants tried:
- other case orders: 50 to 142 lines;
- `boost + c2` operand order: 108;
- the clamp read from the source color: 92;
- an aggregate white initializer: 128;
- `__builtin_expect` on the clamp: 102 or 138.
