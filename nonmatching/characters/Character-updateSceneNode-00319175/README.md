# Character::updateSceneNode() — nonmatching

- Target: `_ZN9Character15updateSceneNodeEv`, Miami Thumb 0x319175, 356 bytes.
- Source: `CharacterUpdateSceneNode.cpp`, reconstructed from Miami retail assembly (no WCH counterpart).
- Flags: the standard Miami GCC 4.4.0 set. Externals: `Character::isInAVehicle`, `LevelObject::SetPosition` (qualified direct call), `ISceneNode::getAbsolutePosition`, `quaternion::rotationFromTo`, `quaternion::fromAngleAxis`, and the fmul/fadd/fcmple PLT helpers.

## Status

The compiled output is 332 bytes against 356. The logic and call order match. Two differences remain:

1. Retail calls `getAbsolutePosition` from two separate blocks, each with its own stack temporary (sp+44 and sp+56), and copies X and Y in each block. GCC 4.4 gives both calls one temporary and cross-jumps them into a single call site. This accounts for the smaller frame (0x64 against 0x68) and most of the size difference.
2. In the shadow-rotation block, retail keeps `physics` in r8 and `physics->info` in r6. It does not reload `info` after the quaternion constructor stores, but does reload it for `rotationFromTo`. The compiled output does the opposite, so retail saves r9 in its prologue and the compiled output does not.

## Attempts (pool round 2026-12-15, worker audio)

1. Named `const Vector3 position` in each branch: the temporary is shared and the calls merge.
2. `shadowPosition = node->getAbsolutePosition()` in each branch (the Z store is dead): same merge. This is the kept source.
3. Ternary over both calls: same object as attempt 2.

## Next hypothesis

Find a construct that gives each branch its own temporary, such as a function-scope `Vector3` per node or a helper that returns through a reference. For the rotation block, cache `physics` and `info` in locals, and pass `rotationFromTo` a freshly loaded `physics->info->normal`.
