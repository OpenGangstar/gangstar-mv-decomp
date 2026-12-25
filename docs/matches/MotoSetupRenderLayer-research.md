# Moto::setupSceneNode and setupRenderLayer clone

## Update 2026-12-25 (round 32): the clone is matched

`setupRenderLayer(ISceneNode*, int).clone.1` 0x344098 (46 bytes) is EXACT and selected in `tu-moto`. The uncredited stand-in is gone.
Attempts: 2 in this visit, 8 in total.

1. `ChildIterator::operator!=` written as `!(*this == other)`, as in boost::intrusive. GCC then does not copy the loop header, which gives retail's jump to the
   loop test. In the stand-in one compare still had its operands the other way round (`cmp r5, r4`).
2. The real recursive `setupRenderLayer(node, layer)` in place of the stand-in. GCC's constant propagation makes the clone, and the copied body has
   retail's `cmp r4, r5`. The plain function 0x339a80 of Car.cpp has `cmp r5, r4`.

The clone number is .1 today without further work: `vector3d::rotateXYBy` takes .0, because its callers `stepPhysic` and others are now in the unit. In retail
`rotateXYBy` is .3, so retail's order was different. It stays a verified local extra.

The sections below are older.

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

## TU merge (Moto.cpp#13956, tu-moto)

- `tu-moto` absorbs the other 31 verified Moto.cpp functions. `Moto::setupSceneNode`
  stays in `vehicles-moto-setup-scene-node` for now, because a TU source may not spell
  the clone name and GCC still names the static `setupRenderLayer` clone `.clone.0`.
- `check_repository` rejects that split: "legacy selection
  _ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv lies in Moto.cpp, which
  has TU unit tu-moto".
- TU attempts at the clone name, all `.clone.0`:
  1. A static recursive `setupRenderLayer(node, layer)` with every call passing 151.
  2. The same, plus a static `setupOptionalRenderLayer(root, uid, layer)` helper defined
     after it. The helper was inlined.
  3. The whole body moved into a static `setupMotoNodes(node, data, layer)` helper
     called once with 151. The helper was inlined, and no clone took the .0 slot.
- Retail's removed .0 and .2 clones probably come from the open Moto.cpp functions
  (UpdatePhysic, step, stepPhysic, spinWheels), next to `vector3d::rotateXYBy.clone.3`.

## TU merge: setupSceneNode moved into tu-moto

- `Moto::setupSceneNode` is EXACT in `tu-moto`, and `vehicles-moto-setup-scene-node`
  is removed.
- It calls a stand-in, `static void setupRenderLayer151(ISceneNode*)`, which is
  listed in `local_extras` under retail's `setupRenderLayer...clone.1` name and
  address (0x344099, 46 bytes, padding `c046`). Because GCC never clones it, no
  `.clone.0` appears.
- The stand-in is uncredited. The clone itself stays open: its numbering and its
  rotated loop entry still differ from retail.

## Attempt count: 6 (limit 6)

For the setupRenderLayer clone 0x344098: the first form, the COMDAT wrapper, three forms of the
whole unit and the stand-in. The body is not the problem; GCC numbers the clone .0 where retail
has .1.

## Round 21 (r21-d21)

Read again without a compile. The clone number depends on the open functions of the unit, so there is no proposal (6 of 6).
