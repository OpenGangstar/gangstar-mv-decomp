# AnimatorTreeSelector::setBlend2_5Weights (0x333094, 156 B) - nonmatching

Source: `AnimatorTreeSelectorBlend25.cpp`. Externals: setAnimatorClip, setBlenderWeight,
__aeabi_fcmpgt/fcmplt/fdiv/fsub PLT entries.
Same size, same block layout. Only the register allocation differs: retail keeps `clip` in r6
and `direction` in r5, and ours swaps them. Attempts (3): in-place `clip +=`, a separate
`selected` variable (worse, changes layout), and a nested else plus an inline clip-setter helper
(same bytes as the first).
