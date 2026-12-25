# MissionConditionStayWithin::evaluate(int) (0x2e6c9c, 560 B) - nonmatching (register allocation)

miami_got_generic_v1 candidate, with `-fstack-protector`. The size matches (560 B). There are 21
non-relocation byte differences, and every one is a high-register `mov` in a different rotation:

- retail keeps `elapsed` in r8, the second position pointer in sl, and dx/dy in r9/fp;
- we put `elapsed` in fp, the position pointer in r8, and dx/dy in sl/r9.

The control flow, calls, stack layout and constants all match. The Miami changes from the WCH
version are all reproduced:
- a guard on `s_type == 9` or a scene node, otherwise distance = -1;
- `Character::isInAVehicle` on the Character subobject at Player+4;
- the `s_isInMenu` test;
- the 12-byte timer text.

Five forms were tried:
1. Plain separate branches.
2. Inline `character()` accessor plus an undefined key destructor. This fixed the size.
3. `distance = -1` as the default value.
4. A POD vector3d with no user copy constructor.
5. if/else in place of the ternary.

Forms 2 to 5 give identical bytes.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Allocation order in the ira dump: the position pointers (priorities 1546 and 1392) come first and take r8, then
dx (870) sl and dy (803) r9, and `elapsed` (500, cost 12000) comes near the end and gets fp. In retail `elapsed` has
r8, so it was allocated before all of them. Its priority would have to be about three times as high. The five forms
in this note do not change it. There is no proposal.

## Round 29 (r29-w3, 2026-12-25): attempt 6 of 6

The saved form needs `-fstack-protector`, which `tu-mission-condition-stay-within` does not have (492 bytes without it, 560 with it).

6. One `vector3df offset` set in both arms, with one shared `getLengthSQ()`: 584 bytes. The z difference then needs a high register,
   and retail has it in r6. So retail has the whole calculation in both arms, and only the jump pass after reload joins the ends.

Numbers for the next idea: `elapsed` costs 12000 and conflicts with 23 other values that are left when spill candidates are chosen, priority 500. It is pushed
before the values at 574 (seconds) and 626 (minutes). To pass them and the first distance values (632) it needs a conflict count of 18 or less, or a
cost of about 15200. Attempts: 6 in total, 1 in this round.
