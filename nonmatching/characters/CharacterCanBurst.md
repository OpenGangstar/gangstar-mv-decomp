# Character::canBurst (0x3164e4, 100 B) - nonmatching

Source: `CharacterCanBurst.cpp`; externals Application::GetInstance, Character::isInAVehicle.
Size 100 matches; control flow and final unsigned compare match. Only diff at +0x26: retail's
first time-window compare uses the timer result still in r0 (`cmp r0, r3; bcs`), ours uses the
saved copy (`cmp r3, r5; bls`).
Attempts (4): single `||` condition, split early returns with a named end time, positive nested
`now >= end` form, signed fields with unsigned casts.
