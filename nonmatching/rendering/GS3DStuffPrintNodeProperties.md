# GS3DStuff::PrintNodeProperties research

Inactive source for
`_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi`
(0x29697d, 400 bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md
flags plus `-fstack-protector`; the kept form also needs `-fno-tree-ch`. No
credit. Adapted from WCH GS3DStuff.cpp.

## Miami facts
- The printf calls are compiled out, but the four getType() calls of each
  printf (vtable +188) are still made.
- The leaf test uses the out-of-line `getChildren()` twice. The recursion loop
  uses the inline child list at node+244 and the null-checked hook-to-node cast.
- The indent string is an STLport std::string, 24 bytes at sp+12. Its calls
  are `_M_allocate_block(16)` at construction,
  `_M_append(first, first + 2)` with the 2-space string at 0x5b8518, and
  `_M_deallocate_block()` at the end.

## The loop puzzle
Retail **copies** the header of the depth loop (`cmp depth,#0; ble` before the
body) but does **not** copy the header of the child-list loop (entry `b test`).
This is the same uncopied list-loop shape as in CleanNode and FindAMesh.
- With `-fno-tree-ch` the list loop matches but the depth loop loses its header copy.
- Without the flag both loops are copied.
So `-fno-tree-ch` alone does not explain this function. Something in the
original list-loop source makes `do_while_loop_p` true (a non-empty header with
an empty latch) or otherwise stops tree-ch from copying that loop alone.

## Attempts (5)
1. WCH form plus `-fno-tree-ch`: 396 bytes, non_reloc_diff 199. List loop OK;
   depth loop not copied, so `count` and the indent registers shift.
2. Header-load form `while ((child = child->next) != end)` without the flag:
   404 bytes, list loop still copied.
3. `ChildLink` derived-hook iteration (a pointer conversion in the condition):
   388 bytes. Depth loop matches; list loop still copied and loses the null check.
4. **Kept:** guarded do-while depth loop plus `-fno-tree-ch`: 400 = 400,
   non_reloc_diff 108. `count` is allocated early (r7 instead of sl), and the
   list-loop registers differ.
5. `count` uninitialized: unchanged.
