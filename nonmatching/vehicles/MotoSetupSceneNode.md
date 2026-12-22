# Moto::setupSceneNode and setupRenderLayer clone

- Symbols:
  - `_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv`, 0x3440c8, 224 bytes.
  - `_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1`, 0x344098, 46 bytes.
- The UID strings are separate named arrays, as the round-12 source route asks. With them, `Moto::setupSceneNode` matches in a probe compile, except for the literal pool.
- Blocker: the name of the static recursive `setupRenderLayer` clone.
  - GCC 4.4 ipa-cp creates the clone, but names it `.clone.0`. Retail's name is `.clone.1`, and Moto.cpp also has `vector3d::rotateXYBy.clone.3`. So retail's translation unit made clones .0 and .2 and later removed them.
  - Adding a comdat wrapper with constant arguments did not take the .0 slot.
- The clone body also differs by one rotated loop entry: retail branches to the loop test, while GCC 4.4 adds a guard.
- Retry once the extra retail clone is identified, or once v3 can handle clone callees.

## Round 16 update: setupSceneNode is now EXACT

`Moto::setupSceneNode` is now EXACT as unit `vehicles-moto-setup-scene-node`, source `src/game/vehicles/MotoSetupSceneNode.cpp`.

- It calls the clone through an asm-label declaration (`decl __asm__("...clone.1")`), which got-tools v3.1 and later support.
- The clone itself, `setupRenderLayer.clone.1` at 0x344098, is still nonmatching. The reasons are its clone numbering and its rotated loop entry, described above.
