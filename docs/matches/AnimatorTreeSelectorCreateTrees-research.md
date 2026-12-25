# AnimatorTreeSelector::createTrees (0x334328, 1304 bytes) — research

## Update 2026-12-25: matched (r30-w5, attempt 7, one in round 30)

EXACT in `tu-animator-tree` (1304 bytes), with the first form written on the node classes of that unit. The earlier attempts used their own
declarations and their source is lost.

- `createTrees` is six lazily created trees: 0, then 2 and 4 when blending, then 1 when a snapshot is wanted, and then 3 and 5 when blending
  as well. The plain nested form gives retail's block order without anything else.
- `AnimatorTreeNodeBlender` has an ordinary inline constructor. GCC inlines it for the three blenders with a snapshot child and calls it for the
  other three, as in retail, so its `noinline` attribute is gone.
- The classes are instantiated by this function, so the explicit instantiations are gone too. The object no longer has C2 and D2 copies that
  retail lacks, and the unit does not need `discarded_definitions` and `kept_weak` any more.
- `CustomSceneNodeAnimatorSnapShot` derives from `CustomSceneNodeAnimatorSet`, as already proved in `CustomSceneNodeAnimator.cpp`. Its filter base is at +88.

The text below is the history before the match.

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
