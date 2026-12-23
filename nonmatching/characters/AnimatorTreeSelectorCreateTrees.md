# AnimatorTreeSelector::createTrees (0x334328, 1304 bytes) — near match

Source: not archived here, see the attempt count below. It was built in generic GOT mode with
the standard flags plus `-finline-limit=100`.

Status: NONMATCHING. Six attempts used.

- Instruction multiset is identical to retail once branches and literal
  words are ignored. That covers all inlined Blender<_, SnapShot> constructors,
  addAnimator/addFilter push-backs, the 9 CustomAlloc sites (lines 81, 87, 91,
  98, 104 and 108, plus the header line-78 Blender allocations), and the clone
  callees.
- The difference is basic-block layout only. The object is 1308 bytes against
  retail's 1304. The cold "create" blocks are ordered
  104, 108, 81, 98, 91, 87 here; retail orders them 81, 108, 91, 87, 98, 104
  and splits the literal pool in two.
- Tried without effect on layout:
  - a virtual destructor on the selector (this fixed `trees` at +4);
  - `blend && !trees[3]`;
  - an early return before trees[5];
  - flat `snapShot && blend && ...` conditions.
- `-Os` changed everything (752 bytes).
- Next idea: a different selector shape (for example tree creation through
  inline helpers or a switch), or unit flags that alter bb-reorder.

## Attempt count: 6 (limit 6)

The note says that six attempts were used. The source stays in the old worker worktree `hud`,
because it binds two compiler clones with asm labels, which this archive does not accept.
