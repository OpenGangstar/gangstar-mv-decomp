# Character::steerTowardDeepWater (0x30fa00, 264 B) - nonmatching

Source: `CharacterSteerDeepWater.cpp`. Externals: PhysicAttributes::GetHeight, Vehicle::accelerate,
Vehicle::getWheel, __aeabi_fsub/fcmplt/fdiv/fadd.
Same size and the same instructions. Only block placement differs: retail puts the
`accelerate(1.0f)` constant block (`movs r1,#254; lsls; b`) after both steer tails at the end of
the function. Ours puts it between the steer(1) epilogue and the steer(0) block.
Attempts (5): a ternary, if/else with two accelerate calls (larger), an `amount` local, an
inverted ternary, and inverted steer branches.
