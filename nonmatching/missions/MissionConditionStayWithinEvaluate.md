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
