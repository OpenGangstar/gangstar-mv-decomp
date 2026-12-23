# Character::moveOutOfVehicle(bool) (0x316670, 184 B with literals) - nonmatching

Source: `moveOutOfVehicle` in `CharacterTuNearMisses/CharacterTuNearMisses.cpp`, compiled in the
merged unit. Size is 184 / 184 with 38 differing bytes.

Every instruction is present; only the block order differs. Retail places the `doorIndex == 2` arm
before the block that checks the vehicle and calls `removePassenger`. Ours places it last.

Attempts (6): a ternary in the call argument, an if/else on a local, two passenger-branch forms
(188 B), one form in the merged unit (204 B), and the current form. Calling
`reparentNodeAndInheritOrientation` in both arms gives the shared tail that retail has.
