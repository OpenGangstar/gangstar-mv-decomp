# NPC::die

**Update 2026-12-25 (r29-w8): matched.** `NPC::die` (0x3260a0, 252 bytes) is exact in `tu-npc`, after 2 more attempts (27 in total,
18 of them reduced snippets).

The weapon test is computed into a local `const bool` before the `if`, and there is no `__builtin_expect`:

- With the hint, the block that drops the weapon was too hot. The address of the position temporary then had a higher allocation priority than the
  result of `isProtected` and took r7 (1381 against 878 in the allocator dump).
- Without the hint (attempt 26) the registers are right, but the call heuristic gives the block 29%, and it moves to the end of the function.
- With a local `bool` (attempt 27) the short-circuit result is a PHI when the branches are predicted. The flag test then has no call behind it and
  gets 50%. That gives both the order and the registers (621 against 745).

The rest of this file is the earlier research.

## NPC::die (0x3260a0, 252 B): nonmatching

Source: [NPCDie.cpp](NPCDie.cpp), the best form at 23 diff lines, 106 vs
109 instructions. Use the base GOT flags.

Behaviour, verified from retail:
1. Call `Character::die`.
2. If bit 21 of +0x6fc is set, clear the kill tag and call
   `ScriptManager::taggedKilled()`.
3. If the NPC is not a critter, call `equipWeapon()`.
4. Stop here unless drops are allowed and the NPC is not protected.
5. If weapon (+0x6b0) flag 8 is set: `Item::drop(metatype, position, 0, true)`,
   then RemoveAndDestroy the weapon and clear it.
6. If cash (+0x700) > 0: `Item::drop(32, ...)`, or `Item::drop(33, ...)`
   when the body is under a vehicle.

`__builtin_expect(weapon->flags & 8, 1)` together with the
`isUnderVehicle()`-first branch fixes the drop chain.

Remaining difference: retail places the kill-tag block, followed by a tail
copy of the isCritter test and the equipWeapon call, directly after the
epilogue (bb-reorder duplication: 3 extra instructions). GCC 4.4 here puts
them after the drop chain.

Tried, with no improvement: `__builtin_expect` on the critter test, on the
tag bit, and on `!drop`.

## Attempt count: 6 (limit 6)

The plain form, the hint on the weapon flag, the isUnderVehicle-first branch and the three hints
listed last.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Remaining difference: the kill-tag block and the copied tail come after the drop chain instead of after the epilogue.

Cause: the `!drop` test. The simulation gives retail's order, including the copy of the isCritter test and the
equipWeapon call, when the exit edge has 71%, and not at 70% or below. The saved form has 61%: the call predictor
gives 71% and the early return predictor lowers it. So retail had the call predictor alone. With 71% the hint on the
weapon flag is no longer needed for the order; 39% or more is enough there.

Not explained: which source form removes the early return predictor from this test. In the snippets it applied to
every test that branches directly to the return. No proposal.

## Diagnosis r21-d5 (saved form recompiled unchanged; the proposed form is not compiled)

One condition, `if (drop && !StoryManager::getInstance()->isProtected(this)) { ... }`, gives the 71 % that the `drop` test needs, because the early-return predictor does not apply to it. The simulation gives retail's order with both copied tests. The body ported onto the class view of NPC.cpp has the same 244 bytes.

Attempts: 6 compared with retail, plus 18 counted for reduced snippets that repeat part of this function (the two tests before the drops). The limit is reached.

## Approved extra compile, round 21: miss

Attempts so far: 25 (6 compared with retail, 18 snippets in round 21, and this form, the one extra compile that the
user approved). No attempt is left.

[NPCDie.patch](NPCDie.patch) is the compiled form: one condition,
`if (drop && !StoryManager::getInstance()->isProtected(this)) { ... }`, in the unit `tu-npc` with its flags unchanged.
It is closer than `NPCDie.cpp`: 256 bytes against 252, and the block order now equals retail, including the copies of
the isCritter test and of the `drop` test. This confirms the diagnosis above.

What is left is one register exchange inside the weapon drop:

| Value | Retail | This form |
| --- | --- | --- |
| result of `isProtected` (the zero stored in `weapon`) | r7 | r8 |
| address of the position temporary (`sp + 28`) | r8 | r7 |

With the result in r7, retail uses `subs r7, r0, #0` and `str r7, [r4, r6]`, where ours needs `mov r8, r0; cmp r0, #0`
and `mov r3, r8; str r3, [r4, r6]`. That accounts for the size. In the same block, retail schedules the address of the
temporary and `adds r1, r4, #0` earlier. All other instructions are equal.

Free recheck 2026-12-25 (not counted): `nonmatching/ai/NPCDie.patch` in today's `tu-npc`: 256/252, 104 differing bytes.
