# Predicate::evaluate (0x2c9b10, 844 bytes): matched

Symbol: `_ZN9Predicate8evaluateERPiPK11LevelObjectb`, Thumb 0x2c9b11. Status: matched with attempt 7, which the user
allowed beyond the limit of six. The source is in `src/game/ai/Predicate.cpp`, unit `tu-predicate`.

## What decided the match

GCC turns the tail calls of the add and multiply cases into a loop with two accumulators. Attempt 6 had every byte
right except the order in which the prologue sets them: retail sets the add accumulator (0, r8) first and the
multiply accumulator (1, sl) second.

The accumulators are created in the order in which the tail-recursion pass handles the two calls, and their initial
constants are emitted in reverse. In attempt 7 only the multiply case stores its product in `value` and leaves the
switch by `break`, to a `return value` directly after the switch. Its return edge then comes last, the multiply
accumulator is created first, and the constants appear in retail's order.

The match proves that this source gives retail's bytes. It does not prove that the original was written this way:
any form in which the return edge of Multiply comes after the one of Add might do the same.

The cases must be written in descending order for retail's block order.

## Attempts

1. Early returns for both literal ranges: 848 bytes.
2. `value -= 23` before the return: same bytes as 1.
3. `__builtin_expect` on the literal test.
4. One result variable with `break` in every case: 844 bytes, another tail is shared.
5. One shared `return value` for the literals at the end of the function: 844 bytes, 4 differ.
6. The operands as direct subexpressions instead of locals: same bytes as 5.
7. As 5, with `break` in the multiply case only and a second `return value` right after the switch: exact.
