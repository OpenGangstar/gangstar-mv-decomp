# CLowResCitySceneManager::drawAllWater and CCustomSceneManager::drawAll: nonmatching

| Function | Address | Retail | Ours (form 6) | Aligned instructions |
| --- | --- | ---: | ---: | --- |
| `drawAllWater` | 0x2d941c | 1,260 B | 1,260 B | 575 of 594 |
| `drawAll` | 0x2d9908 | 2,364 B | 2,380 B | 1,067 of 1,071 |

Attempts: 8 for each function (both were compiled together; 6 before round 29). All results are
unlinked object comparisons from `tryunit --measure`. Neither function is credited.

`CustomSceneManagerDrawAll.patch` holds form 6. It applies to
`src/game/rendering/CCustomSceneManager.cpp` and to the unit's flags and symbols in
`config/android-arm.json`, as they stand in the commit that adds this note. The patch
changes `-finline-limit` from 72 to 80, `-fdata-sections` to `-fno-data-sections`, and
marks the `CLowResCitySceneManager` destructor `noinline`. With them every function that
the unit already selects still measures zero non-relocation differences. The unit was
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

## Round 29 (r29-w7): the release with `delete`, 8 attempts in total

Both forms are form 6 (patch applied to its own base source, limit 80) with another release. They gave identical bytes in these
two functions, and neither is better than form 6, so the patch is unchanged.

| Attempt | `intrusive_ptr_release(CMaterial*)` | `drawAllWater` | `drawAll` | `setOcean` |
| --- | --- | --- | --- | --- |
| 7 | plain inline, no expectation, `delete material` | 1,252/1,260, 694 bytes differ | 2,360/2,364, 1,202 bytes differ | not measured |
| 8 | as 7, with the `delete` in an inline helper `destroyMaterial(material)` | the same | the same | 176/180, 21 bytes differ |

- The release block becomes the fallthrough in both functions. The null check of `delete` hides the calls from the test
  `count == 0`, so that test keeps only the early return heuristic (61%). With the explicit destructor call it has the call
  heuristic too (39%).
- GCC inlines the helper of attempt 8 before the prediction, so it changes nothing. Even when kept apart until later, its null check would
  have 78.3% (pointer, early return and call together) and not 85%. That gives a block frequency of about 246, below the
  261 to 286 that `drawAllWater` needs. The product 0.39 x 0.85 needs a null check without other heuristics.
- With `delete`, the exchanged stack slots (0x9c and 0x94) in `drawAll` stay, and so does the late `waterNodes` overflow block in
  `drawAllWater`. Their cause is elsewhere.
- Retail has its own `glitch::intrusive_ptr_release(const ISharedMemoryBlockHeader<CMaterial>*)` at 0x3db42c (26 bytes). It
  calls the `CMaterial` destructor and `operator delete` directly, without a null check. The real release therefore takes
  the header class, not `CMaterial*`. A form with that template has not been compiled.
