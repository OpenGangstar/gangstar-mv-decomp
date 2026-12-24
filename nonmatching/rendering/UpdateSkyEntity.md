# UpdateSkyEntity (0x320091, 312 B)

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
