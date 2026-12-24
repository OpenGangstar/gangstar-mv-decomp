# UpdateSkyEntity (0x320091, 312 B)

## Update 2026-12-25: matched (r29-w5, attempts 20 and 21)

`UpdateSkyEntity` (0x320090, 312 bytes) is in `src/game/world/DayTime.cpp`, unit `tu-day-time`, and the whole unit is EXACT.
The two open differences had separate causes:

- r2 for r3 at +0x76: the guard `if (!anchor || !anchor->getParent()) return;` goes through a temporary. Jump threading keeps the block
  after the test for its first incoming edge, the return, and moves the body to the end, so reload reaches the `node` block first.
  With `if (anchor && anchor->getParent()) { body }` the body is the first incoming edge. It stays in place and keeps the low
  frequencies that the high registers need. Nested `if`s (attempt 20) give r3 too, but raise the frequency to .61 and exchange r8 and sl.
- Operands of the Width product: written in the caller, `scale * size.Width` is folded to `Width * scale`, because GCC puts the variable
  last. Inside an inlined `dimension2d::operator*` the factor is a parameter; after inlining the operands follow the SSA versions, and
  `scale` is the older one. So the call is `setSize(billboard->baseSize * scale)`.

The source and the patch of the earlier near misses are removed. Everything below is history.

Source: `UpdateSkyEntity.cpp`. Externals:
- ISceneNode::getParent and ISceneNode::getAbsolutePosition
- vector3d<float>::normalize
- __aeabi_fmul and __aeabi_fadd (PLT)

Status: nonmatching after 6 attempts. The kept attempt (1) is the same
size, 312 B.

Matches: everything else. That covers the anchor and parent checks, the
parent position and getScale().X (slot 36), and normalize then `*= 1000`.
It also covers the reparent (remove slot 26, addChild slot 23) and
setPosition (slot 41) of the billboard node, the +0xe4 reload, the offset
store, the add, MyBillboard::setPosition, and setSize (primary slot 2)
with scale times the base size at +0x1e8.

Remaining differences, register and scheduling only:
- At +0x76, `billboardNode + 4` is built in r2 (retail: r3).
- The `billboard->offset = position` copy in ours stores X, Y and Z through
  computed addresses and reloads them for the fadds. Retail loads all three
  into registers, stores them with indexed `str`, and reuses them as fadd
  operands, adding Y, then Z, then X.

Tried:
- no `node` local, and the comparison operands swapped (no change)
- reading the +0xe4 node inside the if (size change)
- `node` declared before the if (no change)
- an explicit Irrlicht-style vector3d::operator= (size change)

## Attempt count: 6 (limit 6)

The status above gives six attempts.

## Round 21 (worker r21-d11)

Proposal: rollout/r21/proposals/0x320090.md, not compiled, medium confidence. It uses an explicit memberwise
`vector3d::operator=` and `position = position + origin`, which should give the retail order Y, Z, X of the sums. The
operand order of the Width product and the register at +0x76 are not explained by it. Attempts so far: 18. Twelve
snippet forms that repeat the addition and the following call are counted, so this is far over the limit of 6.

## Approved form (worker r21-x3, 2026-12-24; attempts so far: 19)

The count is the one of the proposal: 6 earlier forms, 12 snippets that repeat statements of this function, and this
form. The user approved the text of `rollout/r21/ask-1/0x320090.md`: a memberwise `vector3d::operator=` and copy
constructor, and `position = position + origin`. It was compiled once in unit `tu-day-time`:
`UpdateSkyEntity-attempt19.patch`. This is now the best form.

It misses: 312 bytes against 312, and 5 instructions differ. The offset copy and the three sums now match retail.

| Offset | Retail | Ours |
| ---: | --- | --- |
| +0x76 | `adds r3, r7, #4` | `adds r2, r7, #4` |
| +0x78 | `adds r0, r3, #0` | `adds r0, r2, #0` |
| +0x7a | `mov sl, r3` | `mov sl, r2` |
| +0x116 | `ldr r1, [r5, r3]` | `mov r1, r9` |
| +0x118 | `mov r0, r9` | `ldr r0, [r5, r3]` |

The last two are the Width product: retail passes (scale, Width), ours (Width, scale). The Height product matches.
The 22 other functions of the unit were unchanged at object level, and the declarations of the patch alone keep the
whole unit exact.

## Diagnosis, round 24 (r24-d4, no new attempt; attempts so far: 19)

`UpdateSkyEntity-attempt19.patch` no longer applies to `DayTime.cpp` (changed by a68af2f4). It was rebuilt unchanged on the source of
bc77a580: 7 bytes in 5 instructions differ, as noted above. A new form has to be based on the current class view.

- +0x116 and +0x118 (operand order of the width product): in ours the product is expanded directly into the stack slot, and GCC then
  keeps the operand order. Retail computes it into a register first. A second temporary `dimension2d` would do that, for example
  `baseSize * scale` with an `operator*` that returns a new `dimension2d`.
- +0x76 to +0x7a (r3, retail r2): reload hands out its scratch registers in turn, in block order. In retail the block with `getScale` and
  `normalize` comes before the `node` block. In ours the `||` condition goes through a temporary, jump threading resolves it, and the
  block moves to the end. Separate `return` statements would restore the order, but they raise the frequency of the code behind them
  (from about .39 to .61 of the entry), and by estimate that exchanges r8 and sl.

The second point has no solution yet. No proposal.

Free recheck 2026-12-25 (not counted): `UpdateSkyEntity-attempt19.patch` in today's `tu-day-time`: 312/312 bytes, 7 differing bytes.
