# CCustomBatchGridSceneNode::buildMaterialList (0x2d4414, 840 B)

## Update 2026-12-25: matched (r33-w1, attempts 23 to 26, 26 in total)

`CCustomBatchGridSceneNode::buildMaterialList` (0x2d4414, 840 bytes) is exact in unit `tu-batch-grid`, and all other functions of the unit stay exact.
The source is `src/game/rendering/CCustomBatchGridSceneNode.cpp`. No unit flag was changed.

**The cause of the long search was a wrong callee.** The call at the name test goes to the import stub 0x27f00c, which is `strstr`. All earlier forms called
`strcmp` (0x27e85c). The object comparison masks call targets, so it did not show this; the linker context check of the unit did. The meaning is
also the opposite of what the notes say: materials whose first texture has "atlas" in its name are listed, all others are left out.

`strstr` returns a pointer, and GCC estimates a pointer that is not null at 85 percent. That is the estimate above 50 percent which rounds 30 to 32 asked for.

| Attempt | Form | Size | Result |
| --- | --- | ---: | --- |
| 23 | `if (texture && strcmp(...) != 0)` and an object with an empty constructor at the start of the body | 836 | multiplication, registers and slots are retail's, the two blocks after the name test are exchanged |
| 24 | attempt 23 with `materials.size() - 1` computed before that object | 840 | all 401 instructions equal, but the wrong callee |
| 25 | nested `if (texture) { if (strstr(...)) {...} }` | 864 | the body has frequency 14, so the append loop is hot |
| 26 | `if (texture && strstr(...))` | 840 | exact |

In attempt 26 the joined condition gives the body 11, and only its first block takes the 14 of the threaded edge. The multiplication is in that block and the append loop
stays cold. The empty object of attempts 23 and 24 was an inferred construct and is no longer needed.

The string "atlas" is a named array, because retail keeps it apart from the other literal of the file.

The rest of this file is the history. Where it says `strcmp`, it describes forms with the wrong callee.

Source: `BatchGridBuildMaterialList.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 23 functions stay equal at measure with these types.

Status: nonmatching, 9 attempts. The source is attempt 8 (836 of 840 bytes). One place differs: the multiplication by 12 at 0x2d45c8, and the
literal pool behind it shifts by four bytes. See the last section. The three items below are the state after attempt 6; items 1 and 2 are solved.

Remaining differences:

1. `allocate` (retail 0x2d46d0): retail passes `list + 8`, ours `list`. The allocator is the
   base of STLport's `_M_end_of_storage` proxy, not of the vector. Next form: call
   `list._M_end_of_storage.allocate(...)`, with the `_STLP_alloc_proxy` this file already
   uses for vector<bool>.
2. The end of the append (0x2d4736): retail loads the new length before it stores the
   three pointers. Next form: an inline `_M_set(start, finish, end)`, whose arguments are
   computed first.
3. `materials.size() - 1` times 12 (0x2d45c8): retail uses shift and add, ours `muls`.
   GCC takes this block as cold (frequency below 10), retail does not, while the append
   loop is cold in both. A frequency between the two is needed.

## Findings

- `if (a && b)` where a is a class converted to bool first computes a merged 0/1 value,
  and the test on it is predicted at 50 percent. That discards the lower probability of
  the conditions and kept the append loop hot (rotated and rewritten by ivopts). Nested
  `if`s keep the real probabilities.
- `extern template` on an inline template raises its estimated growth, so GCC 4.4 inlines
  it late instead of early. This changed the stack slot order (append helper) and the
  branch prediction of the caller (`c_str`).
- Boost's `unspecified_bool_type` conversion gives different predictions from a plain
  `operator bool`.
- A by-value begin/end pair gives `cmp it, end`; a separate `end` variable gives
  `cmp end, it`.
- The map header stores need the order parent, color, left, right, count.
- A map iterator struct keeps retail's separate `find() == end()` test.

## Diagnosis, round 21 (r21-d13, no new attempt)

The saved form was compiled unchanged: 832 of 840 bytes. A full body that accounts for each remaining difference is in the
round 21 proposal 0x2d4414: `get()` on the material pointer, which raises the block frequency from 8 to 10.9 and
so past the limit for shift and add, and an allocation through the proxy at `_M_end_of_storage`. Not compiled,
because the limit of 6 attempts is reached.

## Attempt 7 (r22-x4, 2026-12-24)

The user allowed one further compile, of the text in rollout/r21/ask-2/0x2d4414.md (`get()`, `_M_set`, the allocation through the proxy at
the storage end, and `material.get()` as the test). 836 bytes, retail has 840; 667 bytes differ outside relocations, most of
them shifted.

- Settled: difference 1 (`allocate` gets `list + 8`), difference 2 (the end pointer is computed before the three stores) and difference 3
  (shift and add in place of `muls`) no longer appear in the aligned comparison.
- New: the register allocation turns, as the proposal named as a risk. Retail keeps `x` in fp and spills the address of the list at sp+112 to sp+16.
  Ours keeps that address in fp and spills `x` to sp+12. The slots sp+8 to sp+20 rotate with it.
- New: the block at retail 0x2a4 (`ldr r2, [sp, #24]; ldr r0, [r2, #0]; b.n 0x236`) is missing; ours branches straight to 0x236.
- New: the material pointer is kept in a stack slot over the parameter test, where retail reads it again.

Edits 1 and 2 of the proposal should be kept. The higher frequency after `material.get()` is the probable cause of the new differences; this was
not tested. The form of attempt 6 is in the Git history of this file (commit cde794de).

Attempts so far: 7.

## Round 29 (r29-w5, attempts 8 and 9, parked)

- Attempt 8 (now the source): attempt 6 with the allocation through the proxy at the storage end and with `_M_set`, and `if (material)` as before.
  836 bytes, 354 differing bytes, all from one place. Retail computes the index times 12 with shift, add, shift; ours loads 12 and uses `muls`.
  Registers and stack slots are retail's, so the new differences of attempt 7 did come from `material.get()`.
- Attempt 9: `if (texture && strcmp(...) != 0)` as one condition. Identical bytes. The profile gives the body 11, but jump threading makes a copy of the
  flag block with 8, the frequency of the edge from strcmp, and merges the body's first block into it.

The block with the multiplication has frequency 900 x 0.067 x 0.512 x 0.72 x 0.72 x 0.5 = 8. From 10 on GCC prefers speed and emits shift and add. The loop of the
reallocating append must stay below 10, so the wanted range is about 10 to 13. Changes that reach it on paper: 0.72 instead of 0.512 for `if (material)`
(the guarded block must then not begin with a call), or more than 0.62 for the strcmp test. `texture.get()` alone gives 9.4 and is not enough.

Attempts so far: 9.

## Round 30 (r30-w3, attempts 10 to 14, parked)

The source stays attempt 8. All forms start from it; sizes are of 840, the second number is the count of differing bytes outside relocations.

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 10 | All four tests as guards with `continue` | 840 | 275 |
| 11 | `intrusive_ptr<ITexture>` as `extern template`, `continue` only for the name test | 872 | 538 |
| 12 | The same `extern template`, `continue` for the material, parameter and texture tests, nested name test | 840 | 278 |
| 13 | `if (texture.get() && strcmp(...) != 0)` | 840 | 278 |
| 14 | `if (material && material->renderer->getParameterID(...) != 0xffff)` as one condition | 840 | 278 |

- Attempts 12, 13 and 14 solve the multiplication: the block then has frequency 10 or 11 and GCC emits shift, add, shift.
- They all bring one new difference, and the slots sp+8 to sp+20 rotate because of it. PRE now keeps the texture pointer over the name test
  ("Found partial redundancy for {component_ref px,texture}"), where retail loads it again at 0x2a4. In attempts 8 and 9 the edge for equal names
  has frequency 8 and PRE inserts nothing. In 12 to 14 that edge has frequency 10 or 11. This fits PRE leaving cold edges alone, but only these forms support it.
- `continue` is predicted at 50 percent and does not raise the guarded code. Its empty block hides a destructor call from the call heuristic. A single
  `continue` in a scope merges with the cleanup and the call heuristic does apply (attempt 11: 71 percent for the name test).

If the PRE explanation holds, retail has at least 10 on the edge for different names and less than 10 on the other. The name test is then predicted above 60 percent, with the
frequencies before it as in attempt 8 (60, 31, 22, 16). A joined test as in attempt 9 would also do, if the block with the multiplication were not merged with the
threaded edge (8) and kept the 11 of the rest of the body; an inlined constructor before it would cause that. No source for either was found.

Attempts so far: 14.

## Round 31 (r31-w4, attempts 15 to 19, parked)

The source stays attempt 8. "Extern" means `extern template class boost::intrusive_ptr<ITexture>`; the helper is an inline function
`addMaterial(index, material, materials, found)` with everything behind `if (material)`.

| Attempt | Change | Size | Differing | Name block, body, equal edge |
| --- | --- | ---: | ---: | --- |
| 15 | Extern, `if (!texture) continue;` | 860 | 681 | 27, 14, 14 |
| 16 | Extern, helper with `if (!texture) return;`, inlined late | 852 | 651 | 21, 13, 8 |
| 17 | Helper with nested `if`s, inlined late | 824 | 627 | 18, 9, 9 |
| 18 | Extern, helper forced inline, `return` for the atlas name | 848 | 646 | 19, 14, 5 |
| 19 | Extern, helper forced inline, `if (!texture) return;` | 820 | 630 | 19, 10, 9 |

- With an external destructor an early exit from the texture's scope gets its own copy of the destructor call. The call heuristic then
  agrees with the 72 percent of the test, which gives 86 percent. In a plain `continue` the same happens to the test of the material, because the copy also skips
  the material's cleanup. In the helper it does not.
- A late-inlined helper brings the early return heuristic (61 percent) into its tests: attempt 16 has 80 percent for the parameter and 61 for the name.
- Attempts 16 and 18 have the frequencies that the last section asks for (the equal edge below 10, the body above it), and PRE does not keep the texture
  pointer. The slots and registers still rotate from 0x5a on. So the PRE of the texture pointer is not the cause of the rotation, or not the only one.
  In both the body has 13 or 14, which makes the append loop hot.

Next step: find in the allocator dump why the address of the list and `x` change places when the body goes from 8 to 10 or more. Until that is known, more
probability forms are not worth compiling.

Attempts so far: 19.

## Round 32 (r32-w3, attempts 20 to 22, parked)

The source stays attempt 8. It was rebuilt unchanged for its dumps: 836 bytes, 354 differing.

| Attempt | Change against attempt 8 | Size | Differing | Name block, body |
| --- | --- | ---: | ---: | --- |
| 20 | `if (parameter == 0xffff) continue;`, the rest nested | 864 | 497 | 27, 14 |
| 21 | extern `intrusive_ptr<ITexture>`; everything behind `if (material)` in a helper with `__attribute__((always_inline))`, used as an experiment only: nested `if`s, but `if (!texture) return;` | 840 | 278 | 19, 10 |
| 22 | extern `intrusive_ptr<ITexture>`; parameter test in the caller, the rest in an inline template declared `extern`, both tests with `return` | 432 | - | not inlined |

The estimates of attempt 8, from the profile dump: found 6.7% (pointer 15% and call 29%), material 51.2% (72% and call 29%), parameter 72%, texture 72%, name 50%. From
900 for the lookup this gives 60, 31, 22, 16 and 8.

- Attempt 20: the parameter test rises to 86.3% as predicted. But every early exit gives the scope of `material` a second copy of its destructor call. The block for a null
  material then contains a call too, does not end every path any more, and the call predictions of both arms cancel. The material test falls back to 72%. So an
  early exit from that scope is no way to raise the numbers a little.
- Attempt 21 gives 72% * 86.3% for parameter and texture and so the body frequency 10 that the shift and add need. The edge for equal names also counts as 10, because GCC rounds
  19 * 0.5 up. PRE then keeps the texture pointer, which is also what the note on attempts 12 to 14 describes. The size and the count of 278 are the same as there; the objects were not compared with each other. In the
  listing of attempt 21 the differences are the kept pointer, the exchanged stack slots and the branch offsets that follow from them.
- This closes the window that round 30 left open: with a name test of 50% the body and the edge for equal names round to the same number. No chain of tests in
  front can separate them. **The name test itself must be above 50%** (body 10 to 13, equal names 9 or less; above 13 the append loop becomes hot).
- A name test that is compared through an `int` (see WeaponManager::getKeepWeaponsWhenBustedCost) does not help by calculation: jump threading merges the copied block,
  which has the frequency of the edge from `strcmp`, with the block of the multiplication.
- In attempt 22 the parameter test falls to 51.2% because its block then starts with a call. The helper stays a call. Why GCC did not inline it was not looked up (size limit or the `extern template` declaration).

What to look for next: a reason for more than 50% on the `strcmp` test, with 72% for the texture test as in attempt 8. 71% would give 16, 11 and 5. That is the call prediction
on the path of the equal name, which needs a destructor call or `drop()` directly in that block while the path of the null texture still starts with a test.

Attempts so far: 22.
