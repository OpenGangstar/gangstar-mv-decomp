# Character::rotate(float, float) (0x3139d4, 204 B) - nonmatching

Non-GOT unit. The .clone callees are bound with asm labels: CMatrix4 copy .clone.2 (0x3139c1) and
quaternion::set .clone.1 (0x313269). Other externals: quaternion::operator=(const CMatrix4&),
quaternion::operator*, __aeabi_fmul.
Same size and the same instruction sequence. Only stack-slot assignment differs. Retail places the
first zRotation temporary at sp+136 and `rotation` at sp+120; ours swaps them. The member-wise
quaternion operator= was required (without it GCC emits ldmia/stmia copies).
Attempts (4): base form (block copies); member-wise operator= (closest, current); `rotation`
declared after the matrix (same bytes); named block-scoped `turn` temporaries (larger).
