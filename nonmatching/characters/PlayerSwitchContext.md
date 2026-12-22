# Player::switchContext(eContext, bool) (0x3289c0, 580 B) - nonmatching (register allocation)

miami_got_generic_v1 candidate. The size matches (580 B). The first 0x14c bytes match. There are 75
non-relocation byte differences, all in register choice and the scheduling that follows from it:

- `previous` stays in r9 in both builds. Retail copies the `save` argument from fp into r7 before
  `Map::setMap`; we copy it into r2 after the call.
- In the `setAnimation2(83, ...)` arguments, retail passes the null callback through r6 (copied
  from sl) and loads the vtable first.
- In the cold first-visit block (no scene node cached for the context), retail materializes 236
  (the `contextAnimations` base) in r7 before `bindAnimation`. We materialize it after the call.

Things the form gets right:
- The control flow, call order and virtual slots: ISceneNode +92/+152/+156/+160/+164 and Character
  +392.
- The `Player.cpp` CustomAlloc of `Box2DUserInfo(character(), 0, 0, 0, 0, false, (void*)-1, 0, 0)`
  at line 1418.
- The per-context node and 28-byte AnimationInfo arrays at +0x758 and +0x760.
- `eContext` must be int-sized. This toolchain uses short enums, so the enum gets a
  0x7fffffff enumerator.
- vector3df and quaternion need a user-written `operator=` to get word-by-word copies.
- The physics body is cached in a local before the `new`.

Forms tried:
1. The first form.
2. Int-sized enums.
3. sceneNode at Character+16, plus member-wise `operator=`.
4. The body local. This form, kept here, has 75 differences.
