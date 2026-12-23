# AnimatorTreeSelector::enableInterpolation (0x332c58, 160 B) - nonmatching

Source: `AnimatorTreeSelectorInterpolation.cpp` (unit flags as the characters units; no externals).
Size 160 matches; all stores and the null-checked node blocks match. Only diff: retail's
early-out compare is `cmp r2, r1` (loaded field vs. value); every variant gives `cmp r1, r2`.
Attempts (6): direct compare with `!enable` (constant scheduled after first load), `enable ^ 1`,
inline root setter with `==`, operand-swapped `==`, `!=` with store inside, bool-typed setter
parameter. Next ideas: unsigned/char field type, or a setter returning the old value.

## Update in the merged AnimatorTree.cpp unit

A seventh form, an `isDisabled()` getter compared with the bool, still gives `cmp r1, r2`,
and it moves the constant 1 behind the first load (7 normalized lines).
