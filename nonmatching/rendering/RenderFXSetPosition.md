# RenderFX::SetPosition(gameswf::character*, int, int): near match

Retail `_ZN8RenderFX11SetPositionEPN7gameswf9characterEii`, Thumb 0x3b245d,
344 bytes, 29 calls (soft-float PLT helpers, sqrtf, matrix::get_rotation,
matrix::set_scale_rotation, character::set_matrix). Zero credit. Source:
`RenderFXSetPosition.cpp` (WCH menufx.cpp:990-1003 plus tu-testbed gameswf
matrix helpers). 4 attempts used, so 2 remain in the budget.

Miami behaviour (verified): placement matrix pointer at character+92;
identity matrix, then concatenate_translation(20*x, 20*y) where each new
translation is `infinite_to_fzero(m[r][0]*tx + m[r][1]*ty + m[r][2])`
(-FLT_MAX/FLT_MAX clamp); then set_scale_rotation(x_scale, y_scale, rotation)
using x_scale = sqrt(m00^2 + m01^2) negated when the determinant
`m00*m11 - m10*m01` is negative, y_scale = sqrt(m11^2 + m10^2); then
character::set_matrix(placement). External PLT bindings incl. sqrtf
(0x27e6b8, plt_got 0x673c88).

Attempts: 1 explicit six-store identity ctor (all constants folded; 140 vs
140 insns but no m10/m12 reloads); 2 memset identity (memset not expanded,
141 insns); 3 `m_()` value-init plus diagonal (344/344 bytes);
4 `m_()` plus explicit row-0 stores (same as 3).

Remaining difference for attempts 3/4: the instruction stream is identical
except register allocation. Ours keeps the stored zero in callee-saved r6
and reuses it (`adds r1, r6`), so the character goes to r7 and y to sl.
Retail stores zeros from r3, materialises each use as `movs r1, #0`, and
keeps the character in r6 and y in r7.
Retail knows m00, m01, m02 and m11 at tree level, but reloads m10 and m12
after the m02 store.

Next hypotheses: identity coming from a copy of a global const identity
matrix, or a different ctor/store order that keeps the row-1 zeros out of
tree-level constant propagation.
