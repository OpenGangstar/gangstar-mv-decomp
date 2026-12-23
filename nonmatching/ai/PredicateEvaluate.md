# Predicate::evaluate (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN9Predicate8evaluateERPiPK11LevelObjectb` | 0x2c9b10 | 844 | [PredicateEvaluate.cpp](PredicateEvaluate.cpp) |

Flags: the common `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-rtti
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
-fno-strict-aliasing`, unit profile `miami_tu_v1`, TU `Predicate.cpp` #4638. Result: 844 of 844
bytes, `non_reloc_diff=4`. Zero match credit.

GCC turns the tail calls of the add and multiply cases into a loop with two accumulators. The only
difference is the order in which the prologue sets them:

```text
retail: movs r2, #0; add r3, pc; mov r8, r2; movs r2, #1; ...; mov sl, r2
here:   movs r2, #1; add r3, pc; mov sl, r2; movs r2, #0; ...; mov r8, r2
```

Forms tried (6): early returns for both literal ranges (848 bytes); `value -= 23` before the return
(same bytes); `__builtin_expect` on the literal test; one result variable with `break` (844 bytes,
another tail is shared); one shared `return value` after the switch (this file); the operands as
direct subexpressions instead of locals (same bytes as this file).

The cases must be written in descending order for retail's block order. No `Predicate.cpp` source or
unit exists yet, because this is the TU's only function besides the static initializer.
