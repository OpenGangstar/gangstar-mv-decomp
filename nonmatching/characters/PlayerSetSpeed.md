# Player::SetSpeed (0x32a7a0, 56 B) - nonmatching

Source: `PlayerSetSpeed.cpp`; externals __aeabi_fmul, __aeabi_fadd, sqrtf PLT (0x27e6b8).
Size 56 matches and all math matches. Only the prologue order differs: retail copies `this` to r4
before loading the Character-subobject vtable (`adds r4,r0; ldr r3,[r4,#4]`), ours loads first.
Attempts (3): dispatch call through the Character base, local `self` alias, real placeholder
virtual base (rejected: making Character polymorphic moves it to offset 0 and breaks the layout).
