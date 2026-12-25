# Player::Update(int) (0x32acd8, 1740 B) - research history

## Update 2026-12-25: matched

Round 35 (r35-w4), one form, 15 attempts in total. `tu-player` is exact with all 137 selections, and
`Player::Update` is now a credited selection instead of an open extra. The sprint hint is

```cpp
// not const: retail compares unknown6f4 directly, while isFree() is const and gives the `eors` tests
bool canSprint() { return isFree() && !unknown6f4 && !isCovered(); }
...
if (!unknown669 && canSprint() && isSprinting())
    CHudManager::s_hudManager->showSprint();
else
    CHudManager::s_hudManager->hideSprint(false);
```

The name `canSprint` is inferred. The change to form 14 is only which tests the helper holds. After the first VRP pass the
`hideSprint` block has frequency 1519 and `showSprint` 157 (form 14: 1367 and 91). That lifts the allocation priority of the
GOT offset of `s_hudManager` above `application`, so the offset gets sl and `application` r9 as in retail. The prediction in
the section on round 34 (1517 and 157) was right.

`SetSpeed` no longer needs its `kept_weak` row, because the matched function calls it.

The history of the 14 earlier forms follows.

Unit `tu-player`, its flags unchanged, measured with `tryunit --measure`. Six forms were compiled, which is
the limit. The last form has retail's size (1740 B), stack frame, calls, literals and block order. Only
the choice of high registers and the one spill slot differs:

| Value | Retail | Form 6 |
| --- | --- | --- |
| GOT offset of `CHudManager::s_hudManager` | sl | [sp] |
| `application` | sb | sl |
| `now` | [sp] | fp |
| `step` | fp | sb |
| `hud` in the shop block | sl | r6 |
| `stealVehicle` in the shop block | r7 | sl |
| offset of `closestShop` | r6 | r7 |

So retail gives `now` the lowest allocation priority, and form 6 gives it to the reused GOT offset.

| Form | Size | Result |
| --- | --- | --- |
| 1 | 1704 | getters per flag, early return for other characters |
| 2 | 1708 | plain `!flag` tests, `const float&` range |
| 3 | 1724 | `isFree()` and the `const float` range and distance; frame correct |
| 4 | 1720 | flag tests through `hasMovementFlag` (`== flag`), `isSprinting()` |
| 5 | 1720 | `if (isCurrentPlayer()) ... else ...`, tweak copy corrected |
| 6 | 1740 | `!hasMovementFlag(0x800)`; block order equal to retail |

Findings that hold in the last form:
- `bool isFree() const { return !a && !b; }` as one const member gives retail's `eors` tests. Separate
  getters or tests written in place give a plain compare.
- `if (g_tweakPlayerHealth) health = g_tweakedPlayerHealth; g_tweakedPlayerHealth = health;` gives retail's shared
  store. An if/else does not.
- `const float range` from two `getRadius()` calls plus `const float distance` from `getDistanceFromSQ`
  converts the range before the two `GetPosition` calls.
- The early-return form changes GCC's prediction of the last `notNearShop` block; the if/else form is right.

Not tried: a different scope or type for `now` and `step`, reading `hud` through another expression, and
naming `stealVehicle` in a local. Any of these can change the allocation priorities.

The thunk 0x32acc4 (20 B) depends on this function.

(The diff of form 6 was removed when the function matched. It is in the Git history of `nonmatching/characters/PlayerUpdate.md`.)

## The thunk (20 bytes, matched)

`_ZThn4_N6Player6UpdateEi` (0x32acc4) is selected in `tu-player`. Player::Update itself is still
nonmatching. Form 6 is now compiled in `src/game/characters/Player.cpp` as an uncredited open extra,
because its size equals retail's 1740 bytes. That is the same form in the current class views, not a new
attempt, with these adjustments:

- `Player::SetSpeed` is `noinline`. Its definition did not exist when form 6 was measured, and without
  the attribute GCC inlines it here (1784 bytes). Retail calls it.
- The byte tested before the health tweak is `g_tweakPlayerHealth` (GOT slot 0x6764e0, literal
  0x2958 in the listing). The diff above names `g_saveBatch`, which is wrong.
- `shadowNode`, `unknown744` and `hasMovementFlag` are now `animationInfo.node`, `speed` and `hasFlag`.

Free recheck 2026-12-25 (not counted): form 6 (the body in Player.cpp) in today's tu-player: 1740/1740, 91 differing bytes.

## Round 29 (2026-12-25): one form, 7 attempts in total, parked

Form 7: the present body in `src/game/characters/Player.cpp` with both manager pointers declared const
(`static CHudManager* const s_hudManager`, `static AchievementManager* const s_achievementManager`). 1740/1740 bytes.
`hud` in the shop block is now in sl, with `stealVehicle` in r7 and the `closestShop` offset in r6, as in retail.
All 133 other functions of the unit stay exact. Both declarations are proven by Mission::end and Mission::start.

What is left is one value in the wrong place of the allocation order. IRA dump (178r), potential spill priorities:

| Value | Priority | Ours | Retail |
| --- | --- | --- | --- |
| GOT offset of `s_hudManager` (r555) | 162 (cost 3240) | spilled | sl, so first |
| `now` (r160) | 187 (cost 3000) | fp | spilled, so last |
| `step` (r159) | 209 (cost 2728) | sb | fp, third |
| `application` (r162) | 250 (cost 3000) | sl | sb, second |

`application`, `step` and `now` already have retail's relative order. Only the GOT offset must rise above 250. Its live range
covers the whole function, so its cost must grow by about 55 percent, or the second half of the function must have a lower block
frequency than the first half (half the frequency gives exactly retail's order). A local change of `now` or `step` cannot do this.
Next: look for a source form that lowers the frequency of everything after `Application::GetInstance()`, for example a
condition around the unused `isCovered()` result that later passes remove.

## Round 31 (r31-w5): no form compiled, 7 in total

The needed ratio can be stated more exactly. The GOT offset has two references at the frequency f of the first half (one arm of the sprint hint each) and one
at the frequency g of the shop block. `application` has three references, one of them the call to `Application::GetInstance()` itself. With the
divisors of the round 29 table (20 and 12) the offset comes first only if g is at most about half of f, and `application` must be loaded in the
colder part. So whatever lowers the frequency must stand before the first `Application::GetInstance()` call. A condition around the
unused `isCovered()` result, as proposed in round 29, stands behind that call and is too late for `application`.

Every condition in the listing before that call joins again and keeps the frequency. It would have to be a test that leaves the function and that a later
pass removes. No such test is known. The West Coast Hustle version of the function has none either.

## Round 32 (2026-12-25, r32-w7): one form, 8 attempts in total, parked

Form 7 was rebuilt unchanged first: 1740 bytes and the same register differences as before.

The round 31 finding about conditions that contain a call does apply to the sprint hint. Its condition is first evaluated into a
temporary, and the first VRP pass merges the `hideSprint` block with the copy made for the threaded paths. The block goes from
625 to 1385, more than the 1250 of its surroundings. That is part of today's cost of the GOT offset and is not enough. With `application`
at three references of 1250, the `hideSprint` and `showSprint` blocks together need about 2480. The most this condition can give
is about 1385 + 625.

A test that a later pass removes, as round 31 asked for, does exist: a named bool for the player test that is tested twice.

| Form | Change | Size | Listing lines that differ |
| --- | --- | ---: | ---: |
| 7 (saved) | one `if (isCurrentPlayer())` | 1740 | 44 |
| 8 | `const bool current = isCurrentPlayer(); if (current) { first half } else { other characters } if (current) { from Application::GetInstance() on }` | 1716 | 383 |

In form 8 the second test disappears, the first half gets 2277 and the later blocks keep 1250, so the ratio is 1.8. Two things are wrong:

- The first block of the second half is merged with the copied test and gets 2277 too. It holds the definition of `application`, which therefore
  still comes before the GOT offset (offset in sb, `application` in sl). A split one call earlier, at `isCovered()`, would avoid that.
- The entry block is now 3207, and blocks of 625 (the `vehicle->boatFlag` test, the `getSpeed` arm) are 19.5% of it. That is below the 20%
  limit of the second round of block reordering, so they move to the end. Retail has them in line.

The second point also rules out the split at `isCovered()`, `GetPosition()` or any other block that starts with a call, because all give the second
test the same 39%. Retail needs a second half of at least 40% of the entry block and, at the same time, a `hideSprint` block of at least 80%
of it. No form with both is known. The restriction to 40% comes from the reordering thresholds and is an inference, not proved by a match.

The later round 32 finding (`const int x = boolCall(); if (x > 0)` gives 86.9% instead of 71%) was checked as well, on paper only. With one
`if (current > 0)` both halves change together, so the order of the GOT offset and `application` stays. With the split of form 8 and `> 0` in both tests,
the second half gets about 63% and `application` stays in front. With `> 0` in the first test only, the second half stays at 39%, below the 40% limit.


## Round 33 (2026-12-25, r33-w6): no form compiled, 8 attempts in total, parked

The current body was rebuilt unchanged with dumps: 1740 bytes, 67 differing. All 68 call targets agree with retail.

The blocks of the sprint hint were added up once more. `showSprint` has 23 and `hideSprint` 1385 of the surrounding 1250: 625 from its own estimate and 760 from
the paths that VRP threads to it. If every failing test were threaded, the paths would bring about 1230, so the two blocks can reach about 1880 at most.
The GOT offset needs about 2480. No spelling of this one condition can therefore put the offset first, whatever the estimates of its parts are.
The remaining explanation is the one of round 31, a colder second half, for which no form is known that keeps the block order.

## Round 34 (2026-12-25, r34-w5): six forms, 14 attempts in total, parked

`src/game/characters/Player.cpp` now holds form 14: 1740 of 1740 bytes, 248 differing bytes with relocations unmasked (299 with form 7), 22 listing lines (49 with form 7). `now` is spilled and `step` is in fp, as in retail.
The only difference left is that the GOT offset of `s_hudManager` and `application` have each other's register (offset r9 and `application` sl; retail sl and r9). The other functions of the unit stay exact.

| Form | Change to form 7 | Size | Lines |
| --- | --- | ---: | ---: |
| 9 | player test as `const int current = isCurrentPlayer(); if (current > 0)`; everything from the health tweak on under a test of a never written static | 1728 | 188 |
| 10 | sprint hint with one negated getter for each of 0x455 and 0x456 | 1728 | 63 |
| 11 | `bool canMove() const { if (unknown669) return false; return isFree(); }` in both conditions | 1720 | 250 |
| 12 | `bool canMove() const { if (!unknown669 && isFree()) return true; return false; }` in the sprint hint | 1744 | 70 |
| 13 | `bool canSprint() { return !unknown669 && isFree() && !unknown6f4 && !isCovered(); }` and `isSprinting()` | 1740 | 49 |
| 14 | `bool canMove() { return !unknown669 && isFree() && !unknown6f4; }`, then `!isCovered() && isSprinting()` | 1740 | 22 |

### Corrections of the earlier analysis

- **The second half is not colder.** Form 9 made it colder and got all four registers right, but blocks moved. A simulation of block reordering with the frequencies of both halves as free
  values gives retail's order only when both are at 71% of the entry block, which is what a plain `if (isCurrentPlayer())` gives.
- **The needed weight is much smaller than rounds 31 to 33 say.** The priority in the dump is the cost divided by (conflicts with values not yet removed + 1). It is computed again after each removal. The order was
  repeated with a script from the conflict lists of the dump, and it gives the real order of form 7. The GOT offset needs a cost of 3440, form 7 has 3240 and form 14 has 3320. With the shop block at 1250 the frequencies of the
  `hideSprint` and `showSprint` blocks must add up to about 1525. They were 1408 in form 7 and are 1458 in form 14.
- So the spelling of the sprint condition can do it after all.

### How the condition sets the two frequencies (dumps of forms 7 and 9 to 14)

- Each inline helper that returns a condition adds a test of its result, which GCC estimates at 50% whatever the real chance is. The first VRP pass threads the failing paths and adds their
  frequencies to the `hideSprint` block. A helper whose true chance is far below 50% therefore adds the most.
- The sum counts the copies made for each helper only when the empty "false" block in front of the outer test has been removed before. The second merge-phi pass
  does this for some blocks and not for others. With two predecessors, one of them the other result, it stayed in this function (form 13: 938 in place of 1518).
- If all paths into a test are threaded, the original block is used for the result of its first predecessor. When that is the false result (form 11), its frequency is lost.
- `!flag` in a const member stays `eors` and a test, because the member has the type `const bool`. In a member that is not const it becomes a plain compare with 0. Retail has `eors` for 0x455 and 0x456 and
  plain compares for 0x669 and 0x6f4, so `isFree()` is const and a helper that holds the other two is not.
- Block order also needs a suitable rounding: with the 0x71c test at 91 (its successors at 45 and 46) the 0x71c successor moves to the end. This excludes a helper of only 0x669 and `isFree()`.

### Next step

Try `if (!unknown669 && canSprint() && isSprinting())` with `bool canSprint() { return isFree() && !unknown6f4 && !isCovered(); }`, not const. By the rules above the two blocks get 1517 and 157 if both empty
blocks are removed, which is enough, and the simulated block order is retail's. If the merge-phi pass keeps one of them, the sum is about 1518 (just too little after rounding) or 1251, and the form fails.
Checked and not useful here: never written statics and `> 0` on the player test (form 9, wrong block order), early return in the helper (form 11), constructor labels and arguments by value (no such object).
