# Character::moveTo(vector3d) (0x31c45c, 184 B) - nonmatching

Source: `CharacterMoveTo.cpp`. Externals: turnToward, __aeabi_fsub/fmul/fadd/fcmpge/i2f.
Same size. Only the final vehicle-check block differs. Retail emits
`blx getVehicle; cmp r0,#0; beq turn; movs r0,#0; b ret`, and ours copies r0 to r3 and branches
the other way. Attempts (5): the original early-return order, an inverted distance test (fixed
the block order), `!(... && getVehicle())`, and an inline isDriving() helper. The last three gave
identical bytes.
