# NpcUnsetupSceneNode (0x32524c, 48 B) - nonmatching

Source: `NpcUnsetupSceneNode.cpp` (no externals). Ours is 46 B: retail places the early-return
`pop` right after the vtable +200 test and ends with a back-branch, ours places the return at
the end. Attempts (3): early return with explicit null checks, nested block with explicit null
checks, plain `delete` (implicit null checks) both early-return and nested.
