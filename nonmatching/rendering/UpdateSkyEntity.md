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
