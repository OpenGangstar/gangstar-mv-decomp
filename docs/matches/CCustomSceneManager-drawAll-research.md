# CCustomSceneManager::drawAll (0x2d9908, 2,364 bytes)

## Update 2026-12-25: matched (r35-w5, form 36, 36 attempts in total, 1 in this visit)

`tu-ccustom-scene-manager` is EXACT with `drawAll` selected; all 2,364 linked bytes agree with retail. The function no longer stands in the unit as an open extra.

Form 36 is form 35 without its light helper: the light part is back in the function, and only the sort of the light list goes through a helper.

```cpp
template <class Entry>
inline void sortNodes(std::vector<Entry, ...>& nodes, unsigned int sortedCount)
{
    if (nodes.size() > sortedCount)
        glitch::core::heapsort(&nodes[0], nodes.size());
}
extern template void sortNodes(glitch::scene::CSceneManager::DistanceNodeArray& nodes, unsigned int sortedCount);
...
sortNodes(lightNodes, 1);
```

Why this gives retail's order:

- The sort block needs a probability of 34 to 40 percent. The call (29) and the early return (61 for the sort) give 39 together. The third estimate, 73 for "greater than 1", has to be absent.
- `extern template` keeps the helper a call until the branches have been predicted. At that time the count is a parameter and not the constant 1, so the 73 percent do not apply. The constant is
  filled in when the helper is inlined later, so the code is a plain comparison with 1.
- `renderList` has its loop without the `count > 0` test, and `intrusive_ptr(T*)` has no second parameter. Both were in form 35.
- The empty light entry and `white` have retail's stack slots again, because the helper holds no temporaries.

The helper and its parameter are inferred. Nothing in retail's code shows them; the evidence is only the block order. The other sorts of the unit are written out and stay exact that way.
The two `renderListAutoBatching` clones remain uncredited local extras. The `resize` clone of the transparent list now gets retail's own number (`.clone.3`) from GCC.

The patches named below were removed after the match. Everything below is the history of the unmatched forms.

`CLowResCitySceneManager::drawAllWater` (0x2d941c, 1,260 bytes) is matched since round 34 with form 33, see
`docs/matches/CLowResCitySceneManager-drawAllWater-research.md`. Both functions were compiled together, so this note keeps the history of both.

| Form | `drawAll` | Differing bytes | Where |
| --- | ---: | ---: | --- |
| 11 (best) | 2,364 B (2,368 with the padding of the literal pool) | 10 | `CustomSceneManagerDrawAll.patch` |
| 33 | 2,364 B | 964 | in the unit, as an uncredited `open_extras` entry |
| 35 | 2,380 B | 68 | `CustomSceneManagerRenderLightNodes.patch`, applies to today's source |

Attempts for `drawAll`: 35 in total. Neither form is credited.

`CustomSceneManagerDrawAll.patch` holds form 11, see "Round 29". It applies to
`src/game/rendering/CCustomSceneManager.cpp` and to the unit's flags and symbols in
`config/android-arm.json`, as they stand at b2bdab58, not to today's source. A match of `drawAll` has to keep `drawAllWater` and the
library functions of the unit exact, so a new form should start from today's source.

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

## Round 30 (r30-w4): the real templates instead of the stand-ins, 18 attempts in total

`renderListAutoBatching` is now a real template in the unit. GCC specialises it by itself into one `.clone` for each entry type (the
render pass and the clear flag are constants), and `resize(0, Entry())` becomes a clone with the size folded, as in retail. The bodies of
the vector functions, `heapsort`, `heapsink` and the entry comparisons are real too. All forms start from form 11.

| Attempt | Change | `drawAllWater` | `drawAll` | `setOcean` |
| --- | --- | --- | --- | --- |
| 13 | template instead of the stand-ins | 1,264, 1,007 | 2,380, 74 | 176/180, 101 |
| 14 | as 13, real library bodies, `operator=` with a temporary and `swap` | the same | the same | the same |
| 15 | as 14, `operator=` that calls the release itself | 1,264, 1,000 | 2,380, 74 | the same |
| (14) | rebuilt with the declaration of the batch interface corrected (three virtual slots were missing) | 1,260, 467 | 2,380, 64 | exact |
| 16 | as the corrected 14 with `-finline-limit=72` | 1,536 | 3,216 | not listed |
| 17 | as the corrected 14, entry comparisons copy `other.material` before the layer test, conversion constructor | 1,260, 85 | 2,380, 64 | exact |
| 18 | as 17, vector functions split into the helpers of STLport | 1,260, 85 | 2,380, 64 | exact |

The results of 13 to 15 include the declaration error, so they say nothing about the release. The corrected build of 14 is the same form
and is not counted. Form 18 is saved as `CustomSceneManagerBatching.patch`; it applies to the source file at b2bdab58 and needs the
flags and symbols of `CustomSceneManagerDrawAll.patch`. Form 11 stays the best one for `drawAll`.

- `drawAllWater` has one difference left in form 18: the block that calls the `waterNodes` overflow stands at 0x448, retail has it at
  0x3fe, in front of the `resize` block. The two release blocks are right now.
- `drawAll` keeps the second test of the light list (16 bytes) and the exchanged order of the two overflow calls.
- `_M_insert_overflow_aux` for `STransparentNodeEntry` (0x2d7ebc, 416 bytes) agrees with retail apart from the relocated bytes. So do
  the `fill_insert_aux` and overflow functions of the three plain entry types and `heapsink`/`heapsort` for `SDefaultNodeEntry`.
  The entry comparisons are 164/166 and 200/196 bytes. They were not selected in the configuration.
- `renderListAutoBatching` is 768/764 bytes for `STransparentNodeEntry` and 770/762 for `SDefaultNodeEntry`. Retail keeps `nodes`
  in r6 throughout and has a frame of 84 bytes with two unused slots; ours moves `nodes` to r7 in the loop and has 76. Seven forms of the
  template were compiled. Bool values set by `if` statements and one `else if` chain with two `setOption(0x100, false)` calls came closest.

Next visit: the overflow probability of the `waterNodes` push (6.72% here, 8.8% to 9.6% needed) is the only open point of
`drawAllWater`. Correct the comparison functions and the template first, since both functions depend on the call counts in the unit.

## Round 31 (r31-w7): drawAllWater exact as an object, 23 attempts in total

`CustomSceneManagerBatching.patch` now holds form 21. It applies to today's source file and needs `-finline-limit=80` in the unit (72 today). In that
state all 1,260 bytes of `drawAllWater` agree with retail, relocated fields left out. It is **not matched**: it was not selected or linked, and
no credit is claimed.

| Attempt | Change | `drawAllWater` | `drawAll` |
| --- | --- | --- | --- |
| 19 | form 11 with nested `if`s in place of `needsRegistration && size() > 1` | 1,260, 34 lines | 2,364, the same 4 lines as form 11 |
| 20 | form 19 with an inline `sortNodes(nodes)` at all five sorts | 1,260, 34 lines | 2,372, 50 lines (the two flagged sorts move out of line) |
| 21 | form 18 with an `else if (count > size())` arm in `vector<bool>::resize` | **1,260, exact** | 2,380, 12 lines (as form 18) |
| 22 | form 21 with `sortNodes(nodes, changed)` | exact | 2,316, 53 lines (two helpers stay out of line) |
| 23 | form 21 with `intrusive_ptr()` for the null material and `if (count) do ... while` in `renderList` | exact | 2,412, 591 lines |

Lines are differing instructions of the disassembly compare.

Cause in `drawAllWater`: the overflow block (427) did not have to become more frequent. The block of the inlined `vector<bool>::resize` had to become
rarer, from 559 to 416 to 427. A `resize` that only shrinks gets the call estimate and the early return estimate together (39%, 559). With the
growing arm that STLport's `resize` has, the first test does not lead straight to the return, so only the call estimate is left (29%, 416). The
arm folds away after inlining because the new size is 0.

What stands between form 21 and a match in the unit:

- `drawAllWater` needs `drawAll` in the same source: without it GCC inlines more and gives 1,986 bytes. An open extra must have its retail
  size, and `drawAll` has 2,380 of 2,364 bytes in this form.
- The two `renderListAutoBatching` clones (770/762 and 768/764 bytes) and four library functions of the entry vectors (362/354, 572/556, 164/166,
  200/196) do not have their retail sizes, so they cannot be placed as extras either.
- With the string as the named array of today's source instead of a literal, two instructions of `drawAllWater` change places (0x200). The patch uses the literal.

`drawAll`, from the simulator on form 21 (it reproduces the layout of ours): retail's order needs the first overflow block to be a little rarer than
the last one, and no copy of the light list test. One single probability gives both: the light list `heapsort` at 34 to 40% (52.5% now). 39% is what the call and the
early return estimates give in an inline helper whose test has no constant (as in `resize` above), but a helper with one caller is inlined before the
profile, so it cannot show there. Two other sets also fit: 69.8% for the `usedLightNode` test together with a guard of 53 to 72% for the
`renderList` loops (91% now), and 29 to 30% for the first test of `driver` (21.6% now, that is, without the early return estimate) with a light list sort at 63.3%.
Form 23 tried the second set. The null pointer's constructor leaves a label in front of the call, so that test stays at 85%, and the `do` loop is compiled differently.

Next visit: give the clones and the four library functions their retail sizes first. Then `drawAll` is the last obstacle for both functions.

## Round 32 (r32-w8, 2026-12-25): forms 24 and 25, 25 attempts in total

Forms 11 and 21 were rebuilt without a change and give their recorded results. Form 11 is still the best for drawAll (2364/2364, 10
bytes). The saved patches are unchanged.

| Attempt | Form | drawAll | drawAllWater |
|---|---|---|---|
| 24 | form 21 with an inferred scope object (empty destructor) for the whole function, and `if (needsRegistration) { if (defaultNodes.size() > 1) ... }` nested | 2380/2364, 64 bytes | exact at object level |
| 25 | as 24, with the body inside `if (driver) { ... }` in place of the early return | 2380/2364, 64 bytes | exact at object level |

- The nested test changes the estimate of the default sort to 52.48%, but not the bytes.
- The scope object does not remove the early return estimate of the driver test in this void function (it stays 78.35%).

The block order simulator reproduces drawAll for both forms. These single changes give retail's order.

| Form | Changed estimate | Values that work |
|---|---|---|
| 11 | default sort (55 to 56) | 33.8% to 45% |
| 11 | transparent sort (72 to 73) | 33.8% to 50% |
| 11 | light sort (39 to 40) | 33.8% to 39% |
| 11 | guard of the light list loop (46 to 47) | 52.5% to 55% |
| 11 | third overflow test (61 to 62) | 80% to 91% |
| 11 | first overflow test (25 to 26) | 96% |
| 21 | light sort | 33.5% to 40% |
| 21 | driver test at 30.17% (no early return estimate), with the light sort | 59% to 67% |

A light sort of 39% would come from a call and an early return in a helper that is inlined late and whose test is not a comparison with the
constant 1. No evidence for such a helper was found, so the four remaining attempts of this visit were not used.

A match of drawAll is not enough to link it. The two `renderListAutoBatching` clones (770 and 768 bytes, retail 762 and 764) and four library
functions (362, 572, 164 and 200 bytes, retail 354, 556, 166 and 196) still have other sizes than in retail.

## Round 33 (r33-w8, 2026-12-25): forms 26 to 31, 31 attempts in total

Form 30 was the best base for linking `drawAllWater` on its own (its patch was removed after the match). It applied to the source at
82adaff0 and needs `-finline-limit=80` (72 today; the evidence is in rounds 21 to 31). The other two patches are unchanged. All results
are object comparisons. Nothing was linked and neither function is credited.

The call targets of both functions agree with retail in forms 11 and 21, apart from the numbers of GCC's clones and one stand-in name.

### Form 11 rebuilt: the last 10 bytes of drawAll

The two cold blocks that call `_M_insert_overflow_aux` have the same frequency (60). Retail has the block of the third list
(`sortedNodes`, back to +0x67a) at +0x906 and the block of the first list (`unsortedNodes`, back to +0x286) at +0x916. Ours are the other
way round. GCC takes tied blocks from its heap in an order that depends on the other frequencies of the function. No source form that gives
the needed estimates and has evidence was found. The engine's `CSceneManager::renderLists` (0x3dfcc0) has the same light section as ours.

### Why drawAllWater has to wait

The rules do not require a match of drawAll. An uncredited drawAll of retail's size (2,364 B) can be an `open_extras` entry, as
`Player::Update` is in its unit. Form 26 gives drawAll this size (its code is further from retail than in form 11). What still blocks the
link is the library code that the unit emits: it has no `tu.tsv` row, so each function must be byte-exact (`library_comdats`) or must not
be emitted at all (declared only and bound to retail's copy).

| Attempt | Form | drawAll size | drawAllWater | Clones (retail 762, 764) |
|---|---|---|---|---|
| 26 | form 21, `intrusive_ptr(T*, bool)` as in boost, `if (count > 0)` around the loop of `renderList` | 2,364 | exact | 770, 768 |
| 27 | 26, `heapsort` and two library members of the default list declared only, `started` in place of `first` in the batching template | 2,364 | 277 lines differ | 762, 764 |
| 28 | 27, `heapsort` defined, the two `operator<` declared only | 2,364 | 277 lines differ | 762, 764 |
| 29 | 28, pointer assignment written out in place of copy and swap | 2,364 | exact | 760, 760 |
| 30 | 29, `heapsort` of the default and transparent lists and `~vector<STransparentNodeEntry>` declared only, retail's `GlitchAlloc` signature | 2,364 | exact | 760, 760 |
| 31 | 30, `_M_erase`, `_M_insert_overflow_aux` and `_M_fill_insert_aux` of both lists declared only, three strings as named arrays | 2,364 | 277 lines differ | 762, 764 |

"Exact" means that only names of clones and relocated words differ. `setOcean` (180) and `drawAllLowRes` (368) are exact in all six.

- Both clones are now small enough for uncredited `local_extras`.
- In form 30, 14 library functions have retail's size and differ only in names and padding: `heapsink` and `heapsort` of the distance
  list, all emitted members of the unsorted, distance and render data lists, and `_M_fill_insert` of the default and transparent lists.
- Four do not: `_M_erase` of the default (168) and transparent (184) lists, 11 lines each, and `_M_insert_overflow_aux` (416, 1 line) and
  `_M_fill_insert_aux` (628, 87 lines) of the transparent list.
- Cause of the 277 lines in form 31, from the dumps of forms 30 and 31: without the `_M_erase` bodies, `~intrusive_ptr` is the only caller
  of `intrusive_ptr_release`, so GCC inlines the release before the profile pass. In form 30 it is inlined late. The estimates before
  that point are the same.
- In a snippet of `vector::resize` alone (no attempt at either function), this assignment gives the copy loop of both `_M_erase` functions
  exactly: `T* added = other.px; if (added) add_ref(added); T* old = px; px = added; if (old) release(old);`. The destroy loop has two
  registers exchanged there, but it agrees with retail inside the unit in form 30.
- Snippet results for the two `operator<`: `boost::intrusive_ptr<video::CMaterial>` in place of the `const` pointer gives
  `STransparentNodeEntry` its 196 bytes (8 lines differ in the best form) and `SDefaultNodeEntry` 162 or 164 of 166.

## Round 34 (r34-w8, 2026-12-25): forms 32 to 35

| Form | Change | `drawAll` | Differing bytes | `drawAllWater` |
| --- | --- | ---: | ---: | --- |
| 32 | see `docs/matches/CLowResCitySceneManager-drawAllWater-research.md` | 2,416 | 898 lines | exact |
| 33 | the same note; this is the source of the unit | 2,364 | 964 | exact, linked |
| 34 | 33 with the `renderList` loop and the pointer constructor of form 21, and the light part in an inline member `renderLightNodes(driver)` | 2,024 | 646 | exact |
| 35 | as 34, `renderLightNodes(manager, driver)` as a static function | 2,380 | 68 | exact |

- The 964 bytes of form 33 come from the two changes of form 26 (`if (count > 0)` around the loop, `intrusive_ptr(T*, bool)`): they only happened to give the size.
  Without them all registers are retail's again.
- In form 34 the helper stays out of line, because it is a COMDAT member and too large. Everything outside the light part agrees with retail apart from stack offsets
  and the order of the two overflow blocks. So what is open lies in the light part and in the block order.
- Form 35 has three differences left: the second size test of the light list (16 bytes at 0x8ec), the order of the overflow blocks of `sortedNodes` and `unsortedNodes`,
  and the exchanged stack slots of the empty light entry and `white` (sp + 72 and sp + 88). The slots come from the helper; form 21 has them right.
- The block order simulator reproduces form 35. A probability of 35 to 40 percent for the light list sort (52.5 now) removes both block differences, whatever the
  `defaultNodes` sort has, as long as the `transparentNodes` sort keeps at least 52.5. 41.4 percent, which is what the comparison with 1 (73), the call (29) and an early
  return (39) give together, is too much. 39 percent is the call and the early return without the comparison estimate.
  No other single probability removes the second size test.

Forms 34 and 35 cannot replace form 33 in the unit, because an open extra needs retail's size.
`CustomSceneManagerBatching.patch` was removed: its templates are in the unit now.

Next: a form of the light list sort whose test is not yet a comparison with the constant 1 when the branches are estimated. Without evidence for one, further
spellings are not worth an attempt.
