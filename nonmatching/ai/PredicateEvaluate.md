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

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Cause: the accumulator PHIs of the tail-recursion pass are created in the order in which it handles the tail calls,
and the constant copies are emitted in the reverse order. In the saved form the add accumulator is created first,
because the return edge of Add is visited after the one of Multiply. Retail needs the opposite.

A snippet (an unrelated list fold) shows the lever. With `return` in every case the add accumulator comes first.
When only the multiply case leaves by `break` to a `return total` after the switch, its edge is appended last, the
multiply accumulator is created first, and `movs #0` precedes `movs #1`. The block layout did not change. The
operands of the final add were swapped, which cannot show here because it is `add r0, r8`. The allocation
priorities of the two accumulators (1464 and 1320) are not close, so r8 and sl should stay.

Proposal, not compiled. Two changes to the saved form:

```cpp
            case Multiply: {
                int left = evaluate(program, object, skip);
                int right = evaluate(program, object, skip);
                value = left * right;
                break;
            }
            // ... all other cases unchanged ...
            default:
                return 0;
            }
            return value;       // new, directly after the switch
        }
        value -= FirstLiteral;
```

Prediction: this covers all 4 bytes. Confidence only 55 to 60%: the snippet is much smaller than this function,
form 4 showed that results stored in a variable can change the shared tails, and there is no reason known why only
Multiply would be written this way. The attempt count stays at 6.
