# CLowResCitySceneManager::drawAllWater and CCustomSceneManager::drawAll: nonmatching

| Function | Address | Retail | Ours (form 11) | Differing bytes |
| --- | --- | ---: | ---: | --- |
| `drawAllWater` | 0x2d941c | 1,260 B | 1,260 B | 125 |
| `drawAll` | 0x2d9908 | 2,364 B | 2,368 B (literal pool padding included) | 10 |

Attempts: 12 for each function (both were compiled together; 6 before round 29). All results are
unlinked object comparisons from `tryunit --measure`. Neither function is credited.

`CustomSceneManagerDrawAll.patch` holds form 11, see "Round 29". It applies to
`src/game/rendering/CCustomSceneManager.cpp` and to the unit's flags and symbols in
`config/android-arm.json`, as they stand at b2bdab58. The patch
changes `-finline-limit` from 72 to 80, `-fdata-sections` to `-fno-data-sections`, and
marks the `CLowResCitySceneManager` destructor `noinline`. With form 6 every function that
the unit already selects still measured zero non-relocation differences; with form 11 only `setOcean` was checked. The unit was
not linked in this state.

## What settled the shape

- `CSceneManager::renderList(pass, nodes, clear, cull)` is one inline template, called
  three times with `false, false`. The instance at 0x3dbebc shows the two flags. It must
  not be `always_inline`: only inlining at the "called once" stage keeps the `nodes`
  reference unpropagated in the loop, as in retail.
- `vector<bool>::push_back` calls `_M_insert_aux`, which tests the storage end again.
  GCC folds the second test, but it lowers the frequency of the overflow block and moves
  that block out of the first loop.
- `lightNodes.resize(min_(maxLights, size()), SDistanceNodeEntry())` needs this argument
  order. The other order lets tree PRE merge the whole size computation.
- `vector<STransparentNodeEntry>::push_back` needs a second caller. Retail's local
  `renderListAutoBatching<STransparentNodeEntry>.clone.6` (0x2d9120, 764 B) is that
  caller, so its stand-in contains a `push_back`. This fixes the temporary's stack slot
  and the order of the loop's zero initialisations.
- The visibility index is `unsigned int`; `int` coalesces two registers.

## Remaining differences in form 6

`drawAllWater` differs only in the position of three cold blocks:

1. The two `CMaterial` release blocks (retail +0x48c and +0x49a) come out before the
   `vector<bool>` overflow block. Their frequency is 315. Block reordering starts them in
   round 2 above 286, and retail's place in round 3 before the `registerSceneNodes` block
   needs a value above 261. The target is therefore between 261 and 286.
2. The `waterNodes` overflow call (retail +0x3fe) comes out after the `resize` block. Its
   frequency is 427, and it has to exceed the 559 of the `resize` block.

`drawAll` has the light-list size test copied after the material release block (+16 B),
and the stack slots of the unsorted and sorted overflow temporaries (0x9c and 0x94) are
exchanged. Form 3 had neither difference. It used `__builtin_expect(--count == 0, 0)` in
the release, had the release block last and used the other `min_` order.

## Release forms tried

| Form | `intrusive_ptr_release(CMaterial*)` | Effect |
| --- | --- | --- |
| 1 to 3 | `always_inline`, `__builtin_expect(..., 0)`, `delete` | Release blocks last in both functions. `setOcean` exact. |
| 4 | `always_inline`, no expectation, `delete` | `drawAllWater` release blocks in retail's place (frequency 267). `drawAll` release inline. `setOcean` breaks. |
| 5 | Plain inline, no expectation, `delete`, no inline limit | Release inline everywhere. `setOcean` breaks. |
| 6 | Plain inline, explicit destructor call and `operator delete` | As listed above. `setOcean` exact. |

No single form tried gives all three placements. A new form needs an extended attempt
limit.

## Round 21 (r21-d21): the two functions agree on one release form

Form 6 was compiled again unchanged (the patch applied to its own base revision), and the block reordering simulator was run
on both functions with other probabilities.

- A release block frequency of 0.85 times the present one (315 becomes 267) removes the copied light-list test in `drawAll`
  and gives retail's block order there. In `drawAllWater` it puts the two release blocks after the `resize` block and before
  `registerSceneNodes`, as in retail. The factor 0.85 is the null check of `delete material`. Both functions therefore ask
  for `delete`, not for the explicit destructor call of form 6. The combination of form 6 (plain `inline`, no expectation,
  limit 80) with `delete material` is not in the table above. Whether `setOcean` stays exact with it is not known.
- The simulator puts the two release blocks of `drawAllWater` in the reverse of retail's order. Their frequencies are equal,
  so this is a tie that may depend on the other blocks.
- The `waterNodes` overflow block needs a frequency between 559 and 612, which is a probability of 8.8% to 9.6% at the present
  frequency of its test (6355; ours 6.72%). At 15% it moves into the loop. With 6.72% the test itself would need a frequency
  of 8,320 to 9,100. No source form for this is known.
- The exchanged stack slots in `drawAll` (0x9c and 0x94) are not explained.

Two differences are open, so there is no proposal. No new form was compiled (6 of 6 used).

## Round 29 (r29-w7): the release needs a second caller, 12 attempts in total

All forms start from form 6 (the patch applied to its own base source, limit 80). Differing bytes are for the object comparison.

| Attempt | Change | `drawAllWater` | `drawAll` | `setOcean` |
| --- | --- | --- | --- | --- |
| (6) | rebuilt unchanged, not counted | 1,260/1,260, 467 | 2,384/2,364, 64 | exact |
| 7 | plain inline release with `delete material` | 1,252/1,260, 694 | 2,360/2,364, 1,202 | not measured |
| 8 | as 7, with the `delete` in an inline helper | the same | the same | 176/180, 21 |
| 9 | retail's release: an inline template on `ISharedMemoryBlockHeader<T>`, destructor call and `operator delete` | 467 | 64 | exact |
| 10 | as 9, the template not declared inline | 467 | 64 | exact |
| 11 | as 9, with `intrusive_ptr::operator=` that calls the release itself, used in the stand-in `renderTransparentNodeBatch` | 1,260/1,260, 125 | 2,368/2,364, 10 | exact |
| 12 | as 11, with a fuller loop in the stand-in (three material pointers, `setNextNode`) | 125 | 10 | exact |

Form 11 is saved.

- Retail's release is `glitch::intrusive_ptr_release(const ISharedMemoryBlockHeader<CMaterial>*)` (0x3db42c, 26 bytes). It has no null
  check, so `delete` (7, 8) is ruled out: the null check hides the calls from the test `count == 0`.
- GCC inlines a function early when that shrinks the unit, and this includes the offline copy. A release with a single caller, the
  destructor of the pointer, therefore disappears into it before the branches are predicted. With a second caller it stays a call
  until later. The pointer test then has the call heuristic (78.3% in the destructor and 69.8% where the destructor is inlined early, instead of 89.9%).
  This removes the copied light-list test in `drawAll` and gives retail's block order there except for one pair.
- `drawAll` now differs only in the order of the two `_M_insert_overflow` calls of the first and the last `renderList`. The earlier
  note called this exchanged stack slots. The two blocks have the same frequency (60), so the order is a tie that depends on the
  other cold blocks. In the simulator one changed probability is enough, for example 37 to 39% instead of 73% for the
  `heapsort` call of `defaultNodes`, or 50% or less for the one of `transparentNodes`.
- `drawAllWater` has two differences left. The two release blocks have 245 and need more than the 261 of the
  `registerSceneNodes` block. 78.3% x 39% of 900 is 274, so there the pointer destructor itself must stay a call until late, which means more
  callers of it. The `waterNodes` overflow block still has 427 and needs more than the 559 of the `resize` block.

Next visit: these numbers depend on how often the inline functions are used in the unit, so the stand-ins matter. Reconstruct
`renderListAutoBatching<STransparentNodeEntry>.clone.6` (0x2d9120, 764 bytes) and the `SDefaultNodeEntry` instance first. Retail's
`pop_back` destroys the last entry there (0x2d93a4); the `pop_back` in the patch only moves the end pointer.
