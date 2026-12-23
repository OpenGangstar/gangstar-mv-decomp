# AnimatorTreeSelector::setBlend2_5Weights (0x333094, 156 B) - nonmatching

Source: `AnimatorTreeSelectorBlend25.cpp`. Externals: setAnimatorClip, setBlenderWeight,
__aeabi_fcmpgt/fcmplt/fdiv/fsub PLT entries.
Same size, same block layout. Only the register allocation differs: retail keeps `clip` in r6
and `direction` in r5, and ours swaps them. Attempts (3): in-place `clip +=`, a separate
`selected` variable (worse, changes layout), and a nested else plus an inline clip-setter helper
(same bytes as the first).

## Update in the merged AnimatorTree.cpp unit

The former source added 2 for a positive and 1 for a negative direction. Retail adds 1 for a
positive (+0x94) and 2 for a negative direction (+0x90). Four more forms, one measured each:

| Form | Code bytes (retail 152) | Normalized diff lines |
| --- | --- | --- |
| separate `selected` variable | 160 | 21 |
| `clip +=`, weight stored in `direction` | 152 | 19 |
| nested conditional expression | 152 | 19 |
| inline `sideIndex(direction)` returning 0, 1 or 2 (kept) | 152 | 11 |

The `sideIndex` form gives retail's registers for `clip` and `direction` and the out-of-line
`+1` block. What is left is that GCC computes the 0 or 2 without a branch, where retail has a
second out-of-line block, and one scheduling swap that follows from it. The attempt budget is
used up.
