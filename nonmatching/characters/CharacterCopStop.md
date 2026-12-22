# Character::copStop (0x30fc60, 252 B) - nonmatching

Source: `CharacterCopStop.cpp`. Externals: Vehicle::brake, __aeabi_fcmple/fsub/fmul/fadd.
Same size. Computing `direction = target - vehicle` before the speed test lets GCC sink the fsubs,
which reproduces retail's early component loads. The only remaining difference is the order of
the loads for target.Z and vehicle.Y before the getSpeed call.
Attempts (5): `||` inline, nested ifs with forward fetched late, inline getPosition helpers,
assignment-based copies (SRA, wrong load order), and the direction-first form (current, closest).
