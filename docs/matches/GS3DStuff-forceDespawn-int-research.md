# GS3DStuff::forceDespawn(int) (0x2900bc, 204 B): research record

## Update 2026-12-25: matched (round 29, 6 attempts this visit)

Four things were needed; each was read from the dumps of the form before.

1. The loop has a separate `despawned` flag. The test after the merge gives GCC a PHI for `object` that is not trivial, the range
   pass puts the equal player field into it on the edges of the three player checks, and jump threading then removes the flag.
   That is retail's `adds r3, r1, #0` and the entry at 0x29011c with the field already in r3.
2. The three player checks are a condition of their own, so that their edges reach that PHI directly.
3. The type test and the flag test are one `&&` condition with `object->getType()`. Its joined value gets 50 percent, which
   gives the player checks the frequency retail needs.
4. The member at +0x1c is a **pointer**, not an integer. The pointer heuristic (85 percent) makes the 0x800 test more frequent than
   the 0x890 test, and the allocator then keeps the 0x800 mask in fp and puts the offset of `gom` on the stack.

`GameObjectManager::despawn` returns the next object.

# Earlier notes (the source files and patches they name were removed)

Source: `GS3DStuffForceDespawn.cpp`. This would be a GOT unit: `gom`,
`Player::s_player` and `LevelObject::s_type` are reached through GOT slots,
and it calls `GameObjectManager::GetFirst` and `despawn`.

The harness was not run. The best local opcode diff is the current file: 88
instructions against retail's 90, with a 74-line diff. These parts match:
- the flag tests (0x800 when `link` is set, otherwise 0x890);
- the three player-reference checks and the despawn call;
- the loop shape.

The remaining differences are register allocation and hoisting:
- retail keeps the PIC base in r8 and `Player::s_player` in r7, while
  ours swaps them;
- retail hoists the 0x704 offset (a literal) into r9 and spills 0x710
  to the stack (frame of 20 against our 12);
- retail compares `cmp r4, r3` (category first), and ours emits
  `cmp r3, r4`;
- retail loads `next` lazily after the checks, through a copy in r3.

Variants tried:
- a bool flag test (materialises the bool);
- a ternary inside the if (the same);
- if/else assignments of the bool (fixes the flag tests);
- swapped operands on the player-field comparisons (no change);
- the current `for`/`continue` form with `next` preloaded (closest).

## Round 4 (in GS3DStuff.cpp, unit tu-gs3dstuff flags)

Six more forms with `while (object)` and `object = object->m_next` in the else branch, 192 B
or 200 B against 204 B:

- flag tests as a ternary, player fields on either side of the compare, a copy of `object`: 192 B;
- a `canDespawn()` helper (`if (m_link) return hasFlag(0x800); return hasFlag(0x890);`), alone,
  with a `Player::uses(object)` helper, or as `continue` conditions: 200 B, because GCC then
  materialises the flag bool.

`category == object->getType()` with the inline getter gives the retail `cmp r4, r3`.
All forms lack the retail copy `adds r3, r1, #0` before `ldr r1, [r3, #12]`. In retail the three
player checks jump to that load with the player field in r3, so GCC replaced `object` by the
equal field value on those edges.

Free recheck 2026-12-25 (not counted), `GS3DStuff::forceDespawn` (0x2900bc): `GS3DStuffForceDespawn.cpp` in today's `tu-gs3dstuff`: 200/204, 151 differing bytes.
