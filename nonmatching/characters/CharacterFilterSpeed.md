# Character::filterSpeed (0x316460, 132 B) - nonmatching

Source: `CharacterFilterSpeed.cpp`; externals Character::isInAVehicle, __aeabi_fmul/fadd/fdiv
and sqrtf PLT (0x27e6b8, GOT 0x673c88, sha256 59e7d917...).
Float math, constants (0.01 term is 0x3c23d70b, written 0.0100000007f) and the store match.
Retail selects the body with separate vtable loads per arm (main arm from r4, vehicle arm from
the getVehicle result) and shares only the final `blx r3`.
Attempts (6): dispatch-struct ternary (no shared blx, +2 B), merged object pointer ternary
(single load path, -2 B), inherited getBody ternary, real placeholder virtuals, `object = this;
if (...) object = getVehicle();` (size 132, but the branch is laid out forward with r5 = object).
