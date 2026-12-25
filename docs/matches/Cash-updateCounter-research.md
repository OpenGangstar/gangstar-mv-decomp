# Cash::updateCounter (0x2b98f8, 436 bytes): research history

## Update 2026-12-25: matched (attempt 9, r31-w3)

`CHudManager::s_hudManager` is declared `static CHudManager* const`, and both `getColor` calls name it directly; the local `hud` of
form 8 is gone. Everything else is form 8. The exact source is in `src/game/ui/Cash.cpp`, unit `tu-cash`.

The rounds 24 to 30 excluded a constant pointer because retail loads the manager four times. That does not follow. The tree passes and
gcse leave the loads alone, and only cse1 merges loads from read-only memory across a call, and only inside one extended
basic block. The two `getColor` calls are in one such block; the other loads each follow a join. The load of the GOT slot, which is
read-only in every form, is repeated at the same four places. The read-only load also costs the manager's register less, which
settles the tie with the constant 184 the way retail has it.

The older text below is kept as it was. The patch and the early-return source it names were removed; they are in Git history.

- Symbol: `_ZN4Cash13updateCounterEd`, 0x2b98f8 (Thumb 0x2b98f9), 436 bytes. Uses the usual Thumb GOT flags (`gs-menu-state-dtors`).
- Literal 0x74c is the `Player::money` offset. 0xbb8, 0x1194 and 0x5dc are the times 3000, 4500 and 1500, not GOT slots.
- Sources:
  - `CashUpdateCounter.patch`, form 8: a patch for `src/game/ui/Cash.cpp` with the unit's flags.
    436 of 436 bytes, 4 different outside relocation fields. To compile it, select the symbol in
    `tu-cash`, drop it from the unit's external functions, and add `__aeabi_d2iz`, `__aeabi_ddiv`,
    `__aeabi_i2d`, `__aeabi_ui2d` and `CHudManager::s_hudManager` (GOT slot 0x67702c).
  - `CashUpdateCounter.early-return.cpp`, an earlier form: 432 bytes, 300 different.

## What form 7 settled

- The two copies of the `start = now + 3000; end = now + 4500; duration = 1500` block need no
  helper. GCC merges them only when reload gives both the same registers. Retail's registers
  (r2, r0, r1 against r0, r1, r2) show that the `counting` branch comes first in the source and
  the `!counting` branch last.
- `counting && now >= endTime`, followed by a separate `!counting` test, puts the SetCash(0) block
  on the fallthrough path.
- `duration = endTime + 3000 - now; endTime += 3000;` puts the subtraction before the store.
- `delta + player->money` loads the money first, as retail does.

## What form 8 settled

- The manager in a local pointer (`hud`) for the two `getColor` calls removes the second load of
  the global.
- An if/else chain with the SetCash(0) block as the last `else` gives retail's block order and
  retail's r8 (player), r9 (128 and `duration`) and sl (136).

## What is left

Two registers are exchanged from the first `getColor` call on. Every other instruction agrees.

| Offset | Retail | Form 8 |
| --- | --- | --- |
| +0x92 | `movs r5, #184` | `movs r7, #184` |
| +0x94 | `ldr r7, [r3, #0]` | `ldr r5, [r3, #0]` |
| +0x96, +0x16e | `ldr r0, [r7, r5]` | `ldr r0, [r5, r7]` |

Retail holds the manager in r7 and the offset 184 in r5; the compiled code has them the other way
round.

## Attempts so far: 8 (limit 6, plus two forms allowed by the user)

The six earlier forms: early-return, if/else, if/else with the sum operands swapped,
`__builtin_expect` on `!counting`, color-2 operands swapped, and nested now-range tests.

## Round 21 diagnosis (r21-d9)

Form 7 was recompiled unchanged in `tu-cash`'s flags (436 bytes, 246 different). The block order (difference 3) is a matter of 725 against 778: the
block that extends a running count must be more frequent than the `color == 2` test. If the SetCash part is the last `else` and does not return
early, it is predicted at 29% instead of 20.7%, the `color == 2` test falls to 697, and the block reordering simulator gives
retail's complete order. Together with a local manager pointer for the two `getColor` calls this is the proposal in
rollout/r21/proposals/0x2b98f8.md of the worker pool. Whether the registers (difference 2) follow is not proved. Not compiled; attempts: 7.
Form 7 split the end into early returns and read the manager twice (246 bytes different). Form 8 is
the text the user allowed on 2026-12-24.

## Diagnosis, round 24 (r24-d4, no new attempt; attempts so far: 8)

The saved patch was rebuilt unchanged: 436 bytes, 4 differ (+0x93, +0x94, +0x96, +0x16e).

Cause: `hud` and the constant 184 exchange r5 and r7. In the ira dump both have cost 3792 and the same number of conflicts. The tie goes
to the lower allocno number, which is pushed first and coloured last. That is the constant here (a26, `hud` is a27). Retail needs `hud`
pushed first: a lower allocno number, a lower cost or one more conflict.

A constant `s_hudManager` pointer would lower the cost of `hud`, but retail loads the pointer again each time, so it is not constant.
No source form was found that breaks the tie the other way. No proposal.

## Round 29 (r29-w3, 2026-12-25): no new attempt; attempts so far: 8

Form 8 was rebuilt in the present unit (with draw2d in it, class fields adjusted): 436/436, the same 4 bytes differ, and the ira dump has the same tie:
`hud` (r133, a27) and the constant 184 (r218, a26), both cost 3792 and 12 conflicts. The constant always gets the lower number, because the scan runs
backwards and meets the index of the address before its base. So the numbers cannot change while retail's `[hud, 184]` address stays; only a
lower cost or one more conflict for `hud` can. No form for that was found.

## Round 30 (r30-w8, 2026-12-25): no new attempt; attempts so far: 8, parked

Form 8 was rebuilt again in today's unit: 436/436, the same 4 bytes. Checked from the ira dump and ruled out as tie breakers, because they
change both registers alike or leave this RTL as it is: a reference to the `cash` member (it folds back to `hud->cash`), an inline accessor
on the manager (it would load the manager twice), a pure `getColor` (it would merge the two `cash` loads as well), and a third use of
the address. What would do it: a value that dies between the load of `hud` and the first use of 184, or a register preference of
`hud` for r7.
