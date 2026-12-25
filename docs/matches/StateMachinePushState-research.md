# StateMachine::_pushState (0x28e450, 142 B)

## Update 2026-12-25: matched

The function is in `src/game/ai/StateMachine.cpp` (unit `tu-state-machine`) and is byte-exact. Round 30 (r30-w3) used one new
attempt, twelve in total. The rest of this file is the older research; the sources and patches it names have been removed.

The exact form is attempt 11 with one change: the growth function has no position argument and reads the end of the vector itself
(`T* const position = last;` as its first statement). At that point `fillLength`, whose address `max` takes, has already been
stored. The load of `last` is therefore not merged with the one of the full test by FRE, only later by RTL cse. So `last` and not
`limit` lives across `CustomAlloc`, while the test keeps the operand order `limit`, `last`. This confirms the diagnosis of round 29.

`growAtEnd` is a descriptive name. Retail has it inlined; the arguments of the original STLport member are not known from the code.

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

## Round 22 (r22-x4): approved form compiled, miss

The user allowed one further compile, of the text in rollout/r21/ask-2/0x28e450.md. The form is saved as
`StateMachinePushState-attempt10.patch` (against src/game/ai/StateMachine.cpp). It was compiled once in `tu-state-machine` with the
unit's flags: 144 bytes, retail has 142. The clamp now materialises the 1 first, as in retail. What remains:

- 0x18: retail `cmp r3, r5`, ours `cmp r5, r3` (`states.size()`); the same swap at 0x46 (the size in the growth path).
- 0x54: retail `beq.n 0x58; adds r2, r3, #0` in line. Ours `bne.n 0x82`, with `adds r2, r3, #0; b.n 0x56` out of line behind the
  copy block. This costs the two extra bytes and shifts the branch targets after it.

The other functions before the static initializer in the unit kept their object bytes; the rest of the unit was not compared.

Attempts so far: 10.

## Round 24 (r24-d3): diagnosis, no new form compiled

`_pushState` 0x28e450: the attempt 10 form was compiled again unchanged and gives the 144 bytes described above. Attempts stay at 10.

- A non-inline growth function with a single caller is still inlined early. `inline` plus an `extern template` declaration of that member keeps it a
  call until the branch probabilities are set. The matched `AllInOneInfo::Construct` (0x3149f0) works the same way. This gives the clamp retail's place.
- The operand order of the full test follows SSA versions: a `limit` read directly in `_pushState` is older than the name that PRE makes for `finish`.
  With `push_back` written out in the body, retail's order results.

Full text and configuration: `rollout/r21/proposals-4/0x28e450.md` in the pool folder, confidence high.

## Round 25 (r25-x3): approved form compiled, miss

The user allowed one further compile, of the text in rollout/r21/ask-4/0x28e450.md: `_M_insert_overflow` as `inline` with an `extern template`
declaration, and `push_back` written out in `_pushState`. The form is saved as `StateMachinePushState-attempt11.patch` (against
src/game/ai/StateMachine.cpp). It was compiled once in `tu-state-machine` with the unit's flags: 142 bytes, as in retail; 20 bytes differ outside
relocation fields, between 0x6 and 0x51. The other 33 selections verified before the comparison stopped at `_pushState`.

The block layout now agrees with retail in full, including the clamp at 0x54 and the copy block behind the last branch. What remains:

- `last` and `limit` have each other's registers. Retail loads `last` (+16) into r5 and `limit` (+20) into r3; ours has `last` in r3 and `limit` in r5
  (0x6, 0x16, 0x1c, 0x36, 0x38, 0x42, 0x44). The size at 0x8 to 0x12 is therefore computed in r2, in retail in r3.
- 0x18 and 0x46: retail `cmp r3, r5`, ours `cmp r5, r3`. In both the operands are `limit, last`, so the order of the values is right now and only the
  registers differ.
- 0x4a to 0x51: retail `ldr r3, [r4, #12]; movs r2, #1; subs r3, r5, r3; asrs r3, r3, #2`. Ours
  `ldr r2, [r4, #12]; subs r3, r3, r2; asrs r3, r3, #2; movs r2, #1`.

From 0x52 to the end the code equals retail, except for call fields.

Attempts so far: 11.

## Visit of 2026-12-25 (r29-w8): diagnosis, no new form compiled (11 attempts in total)

Dumps of the unchanged attempt 11 form. Its register differences have one cause:

- `position` is read before `fillLength = 1`, so FRE merges it with the `last` of the full test. On the edge where
  `last == limit`, vrp2 then replaces it by `limit`, and dom2 keeps that because `limit` is the first operand of the
  test. So `limit` lives across CustomAlloc and gets r5. In retail `last` does (`subs r5, r5, r1` at 0x68).
- `size()` reads `last` after the store to `fillLength`, which is in memory because `max` takes its address. FRE does
  not merge that load, and RTL cse turns it into the register of `last`. If `position` were also read after the store,
  both would share that register, which is retail's code, and the operand order (limit, last) could stay.
- With `last` as the older name (attempt 10) dom2 keeps `last`, but the test is then `cmp last, limit`. Both
  properties of retail together need the late read of `position`.

To look for next: a way in which the growth path reads `position` after `fillLength` is stored. Passing `last` or
`end()` as an argument always reads it before.
