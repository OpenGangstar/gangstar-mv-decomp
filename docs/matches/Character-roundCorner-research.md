# Character::roundCorner

Update 2026-12-25: matched in `tu-character`, 0x30c770, 224 bytes, round 34 (r34-w2), 1 attempt in that visit (6 in total).

- The three tests against zero are in an inline helper `isZero(vector)` with a separate `return false` for X, then `Y == 0` and `Z == 0` nested, and `return true`. The helper is inferred. The common test of its result is removed
  by jump threading. The block of the main path then starts with a frequency of 5000 and has 3898 after `getPosition()`, instead of 8615 with the direct tests. That is enough for the order of the registers that the analysis of r13-regs asks for:
  the first load of `cornerOffset.X` is coloured before the offset 0x540.
- The X test stays at 50% for both sides. Block reordering takes the Y test next, because the main path block keeps 5000 (the limit found in round 21 was 4500). The two conditions that the earlier notes called
  contradictory both hold, because the main path consists of two blocks with different frequencies.
- The first compiled form had `const int zeroX = X == 0.0f; if (zeroX > 0)` for the X test. GCC folds it before the branch estimates, so the source uses the plain test. It gives the same bytes.
- `getPosition` has to be the virtual call `GetPosition()`. Through `dispatch__f43()` the load of the virtual table pointer waits for the store of `cornerOffset.Z`, which exchanges two instructions at 0x30c7ca.
- The field at +0x540 of `Character` was `unknown1344` and is now `cornerOffset`.

## Earlier notes (from the near-miss file)

Source: `CharacterRoundCorner.cpp`. Externals: setDestination, __aeabi_fcmpeq (PLT 0x27e580),
__aeabi_fadd, __aeabi_fmul.
Same size and instruction stream apart from register allocation. Retail keeps cornerOffset.X
in r7 and the 0x544 offset in r8 or sl. Ours keeps X in r8 and 0x544 in r7.
Attempts (4): explicit member adds plus implicit copy (also wrong copy code), member-wise
operator= and operator+= (current file), and a nested zero test.

Fifth attempt, in the merged unit: an inline `operator==` against `vector3df()` plus the shared vector
operators. The bytes are the same as for the current file (224 / 224, 116 differing).

Allocation, read from the IRA dump of the current file (no new form): the offsets 0x540 and 0x544 of the
main path are coloured in order of memory cost divided by remaining conflicts. Ours gives 0x540 34440 / 9
and 0x544 27552 / 11, so 0x540 takes r7 and 0x544 takes r8. Retail needs the opposite order. Then
cornerOffset.X and the Y sum fall into r7 and the first 0x544 into r8, as in retail. One attempt is left.

### Analysis by worker r13-regs (still 5 of 6; nothing new compiled)

The code before register allocation can be the same as retail's. One change of order explains every
difference: the first load of `cornerOffset.X` must be coloured before the main path's 0x540 offset.
X then takes r7, 0x540 takes r8, 0x544 takes r7 once X is dead, the Y sum takes r7, and the offsets
in the assignment path (0x544, 0x548) take r8 and sl. All of these are retail's registers. The swap
of 0x540 and 0x544 described above follows from this and is not the cause.

With f the frequency of the main path (entry = 10,000), X costs 0.8 * (20,000 + f) over 10 conflicts and
0x540 costs 0.8 * 5f over 9. X comes first when f is below about 4,400. Our f is 8,615, the sum of the edges
into the block, and with the direct tests it cannot go below about 6,450.

GCC does leave a lower frequency behind when the comparison is an inline operator whose bool result is
tested once: jump threading removes the test, but the block keeps the frequency from before.
`CreateCollisions` in `CCustomBatchGridSceneNode.cpp`, with `d != vector3d(0, 0, 0)`, shows this. It does not
give a full prediction here, for two reasons:

- The X test then becomes 50/50, and block reordering prefers the successor with the lower frequency. That is the main
  path, while retail has the Y test directly after the X test (71% in our build).
- Attempt 5 was such a form with `==` and gave the same bytes as the direct tests.

A form is needed that keeps the X test in favour of the Y test and also lowers the main path below 4,400. None
was found, so the last attempt is unused.

### Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

The bb-reorder simulator reproduces the block order. The value that retail colours early needs a main path frequency below about 4,440.
A bool temporary for the first test would give 3900, but then the X test is 50/50 and bb-reorder needs at least 4500 on the main path to keep the
Y test next. Both conditions cannot hold in that form. No form is proposed, and the sixth attempt is unused.

Free recheck 2026-12-25 (not counted): `CharacterRoundCorner.cpp` in today's `tu-character`: 224/224, 120 differing bytes.

### Round 29 (no attempt used, 5 in total)

The simulator reproduces the current file: X test 71%, Y test 50%, main path 8615. In `tu-metro` the dump shows that an
`operator==` with `&&` is inlined early and gets 50% for X and Y, which explains why attempt 5 did not change anything useful. An
`operator==` with one `return false` for each member would favour Z after the Y test, and retail has the main path there. No form is proposed.

### Round 31 (r31-w2; no attempt used, 5 in total)

A redundant test in front of the main path (folded later, so the block keeps its lower frequency) was considered, as in the exact `throwOutDriver`. One pointer test with the call estimate gives 69.8% of 8615 = 6013
and two give about 5100, both above the 4390 needed. In front of the test the X comparison also falls back to 50%, because the call is no longer directly behind it. No form is proposed.

### Round 32 (r32-w2, 0 attempts, total 5)

Analysis only, nothing was compiled. The main path has to be below about 4,390 while the X test still prefers the Y test. By the simulator, a late-inlined zero test (outer estimate 29%, main path 2,900) would work only with 61% from X to Y and 50% at Y. A plain `&&` and a helper with one return per member give neither. No form was justified.

### Round 33 (r33-w2, 0 attempts, total 5)

The saved form was rebuilt with dumps (224 / 224, 116 differing by address). Its 13 calls have the same targets as retail's. Checked against this round's tools:

- **Static level that is never written** in front of the main path: the main path falls to 47.5% of 8750, about 4160, which is low enough for the registers. But the call is then no longer directly behind the X test, the test is 50/50, and
  block reordering takes the main path (the lower frequency) and not the Y test. Placed after `getPosition()`, the test keeps the X estimate, but the first uses of 0x540 keep 8615, and the offset still ranks first.
- **Joined condition, also negated**: the first incoming edge gives the main path 5000 with a 50/50 X test. The registers need less than about 4390 and the order needs at least 4500.
- **Zero test inlined late**, `if (X != 0) return false; return Y == 0 && Z == 0;`: by the estimates it gives 61% from X to Y, 50% at Y and about 2900 for the main path, so both conditions hold. It stays out of reach because a helper with one
  caller is inlined early. In retail only `roundCorner` and the constructors use the offset 0x540, and no other matched function of the unit has a zero test on three members.

If a second user of such a zero test turns up in the unit, compile that form first.
