# StateMachine::wakeup and StateMachine::_pushState (near matches)

Source: `StateMachineWakeupPushState.cpp` (full StateMachine translation unit;
every other function in it verifies EXACT through unit `state-machine`,
`src/game/ai/StateMachine.cpp`).

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing` (GCC 4.4.0).

## `_ZN12StateMachine6wakeupEv` @ 0x28e239, 30 bytes

Same size. One byte differs at +0x18: the loop-back compare is emitted as
`cmp r3, r4` (0x42a3); retail has `cmp r4, r3` (0x429c).

Attempts:
1. `for (StateBase** it = first; it != last; ++it)` (WCH form): 1 byte diff.
2. Operands swapped (`last != it`): identical output to attempt 1.
3. Forward iterator wrapper with inline `operator!=`: worse (26 bytes,
   loop rotated differently).

Next hypothesis: a `while` loop with the increment inside the body, or an
STLport `vector::iterator`/`for_each`-style helper taking iterators by value.

## `_ZN12StateMachine10_pushStateEP9StateBase` @ 0x28e451, 142 bytes

STLport `vector<StateBase*>::push_back` with `_M_insert_overflow` inlined
(CustomAlloc(len*4), memmove PLT 0x27e538 / GOT 0x673c08, CustomFree(p, 0)).
Attempt 1 is the same size; the only difference is the growth clamp: retail
materialises `movs r2,#1` before testing `size != 0` and then copies `size`,
whereas GCC emits `subs r2,r3,#0; bne; movs r2,#1`. Register allocation and
everything else line up.

Attempts:
1. `count + (count > 1 ? count : 1)`: same size, clamp sequence differs.
2. Templated `max(one, count)` by reference: different schedule (r7 used).
3. `max(count, one)`: 144 bytes.

Next hypothesis: the clamp computed in a separate non-inlined-looking helper
mirroring STLport `_M_compute_next_size(size_type __n)` with `__n` as an
argument (value 1 propagated), or keeping `__n` in a local that the
compiler cannot fold before the comparison.

## ARM thunks

`_ZThn4_NK12StateMachine4drawEv`, `_ZThn4_NK12StateMachine6draw2dEv`,
`_ZThn4_NK12StateMachine15getDrawingLayerEv`, `_ZThn8_N12StateMachine5sleepEv`
and `_ZThn8_N12StateMachine6wakeupEv` are emitted by this source with bytes
equal to retail except the PC-relative literal. The default linked-code
verifier rejects them ("linked-code mode requires an in-bounds Thumb
function"); they need a dedicated verification mode such as the one used by
`hit-warning-destructors`.
