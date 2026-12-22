# HudScreen::getClickedTarget (nonmatching)

| Field | Value |
|---|---|
| Symbol | `_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb` |
| Address | 0x2bd8fc |
| Size | 728 B |
| Source | `HudScreenClickedTarget.cpp` |
| Basis | Adapted from WCH `CameraManager::getClickedTarget` |
| Best result | 313 lines against retail's 317 (319 differing lines) |

No unit was created.

## Verified Miami deltas

- Primary type is `s_type[] == 8`.
- Characters for which `isInAVehicle()` is true are skipped.
- The scene node visibility test is `node+284 & 1`.
- `getSkinMesh` is vslot +152 and `isDead` is +136.
- `GameObjectManager::isVehicle(obj)` selects the transformed box (vslot +52) over the plain box (+48).
- The padding is doubled when the object is a character and `Player::s_player+1416 & 1` is set.
- The padded box is tested with `aabbox3d<float>::intersectsWithSegment(line, near, far)` at 0x2a4614.
- `minimum = MinEdge + n*padding` and `maximum = n*padding + MaxEdge`.
- `line3d` needs a copy constructor so it is passed by reference.

## Remaining difference: register allocation

The control flow and call sequence line up. The difference is register allocation:

- Retail spills these loop invariants to the stack: the PIC base (sp+24), the s_type GOT offset (sp+28), `primary` (sp+32) and the constant 284 (sp+44).
- Retail keeps the six bounding-box floats in r7, r8, sl, r9, fp and sp+8. Its frame is 124 B.
- GCC keeps the invariants in r5 to r9 and spills the box floats instead, with a 116 B frame.

## Forms tried (3), all 317 to 320 differing lines

| Form | Box setup |
|---|---|
| WCH scalar staging | Box values staged through scalars |
| Assignment | Box assigned from the selected bounding box in an if/else |
| Conditional reference | Box built from a conditional reference |

These materially different box setups produced near-identical output, so I stopped early.
