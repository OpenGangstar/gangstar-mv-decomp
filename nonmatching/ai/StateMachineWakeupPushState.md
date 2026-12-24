# StateMachine::_pushState (near match)

Source: `StateMachineWakeupPushState.cpp` (full StateMachine translation unit;
every other function in it verifies EXACT through unit `state-machine`,
`src/game/ai/StateMachine.cpp`).

Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing` (GCC 4.4.0).

`StateMachine::wakeup` has since been matched in that file. Its loop end is read through an inline
`end()` accessor: the inlined value gets a later SSA version than the iterator, which gives retail's
operand order in the loop compare.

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

## TU merge attempts (2026-12-23, misc-2)

The StateMachine.cpp TU unit (`tu-state-machine`) now verifies every other
function of the file, including the Miami `update` (main-menu path), the
constructors, destructors and the IUpdatable/IDrawable/ISleepable COMDATs.
`_pushState` is not defined there, because its CustomAlloc/memmove imports
would be extra-only bindings, which miami_tu_v1 rejects.

`_pushState` growth clamp, further forms (none removes the clamp difference):
4. `count < one ? one : count` with a local `one`: 9-line diff.
5. `count != 0 ? count : 1`: same as attempt 1.
6. `grow = 1; if (count) grow = count;`: same as attempt 1.
7. `maxOf(count, 1u)`: 9-line diff.
8. STLport-style `_M_compute_next_size(size, 1)` helper: 9-line diff.
9. `(count ? count : 1) + count`: same as attempt 1.

## Round 21 (r21-d20)

`_pushState` (0x28e450): the saved form was compiled again without a change: 140 bytes, and only the growth clamp differs. Retail's
`movs r2,#1; cmp; beq; adds` comes from the out-of-class STLport `_M_insert_overflow` template as written in Metro.cpp. The object match
of StoryManager::addHitTarget has the same clamp from the same template. A complete proposal exists
(rollout/r21/proposals/0x28e450.md). It has not been compiled. Attempts: 9, unchanged.
