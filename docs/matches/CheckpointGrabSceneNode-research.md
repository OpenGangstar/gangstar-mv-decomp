# Checkpoint::grabSceneNode (0x31dd9c, 58 B): matched

## Update 2026-12-25: matched (r31-w6, attempts 31 to 33)

The function is now in `src/game/missions/Checkpoint.cpp` and selected in `tu-checkpoint`.

The cause named in round 30 was right: the guarded block has to run at most 0.6 times as often as the function. The pass dumps show where the higher
value comes from. The block has its own estimate until vrp2. Then the size test in front of it is folded, GCC merges the block into the loop exit, and it takes
over the loop exit's frequency (819). GCC 4.4 does not merge a block that starts with a user label, and the constructor of an ARM class leaves such a label when it is inlined.

| # | Form | Differing bytes | Guarded block |
| --- | --- | ---: | ---: |
| 31 | saved form, iterator classes with constructors and a converting `const_iterator first = animators.begin()` | 7 | 646 |
| 32 | default constructor, then an assignment from `begin()`, whose value comes from a second constructor | 7 | 646 |
| 33 | saved form, `const_iterator` with an empty default constructor that `begin()` uses before it sets the node | 0 | 413 |

In 31 and 32 a second label stands between the test and the first call, so the call heuristic does not count (61% instead of 39%). In 33 the
only label is at the start of the block: the block keeps its frequency and the call is seen.

`Checkpoint` now needs an undefined key function (`getBoundingBox`), because `grabSceneNode` had that role in the class view.
The `empty()` test in front of `size()` is from form 27 and is not proved to be in the original source.

## Earlier research: Checkpoint::grabSceneNode (0x31dd9c, 58 bytes) - nonmatching

Source: `CheckpointGrabSceneNode.cpp`, compiled with the class views of
`src/game/missions/Checkpoint.cpp` (unit `checkpoint` flags). Externals:
Transformation::grabSceneNode (0x32fc09), glitch::scene::ISceneNode::getAnimators (0x3e94f5).

Attempts:
1. unsigned `getSize()` counter: counter kept (+8 bytes).
2. signed int counter (`int getSize()`): size 58 matches; the dead walk loop is kept exactly as
   retail. Only diff: register allocation swap - retail keeps the node in r4 and the animator in
   r5, ours node r5 / animator r4 (first diff at +0x6: `adds r4, r0, #0` expected).
3. inline wrapper methods for setAnimationClip/getTimelineCtrl/setLoop: same diff.
4. iterator-style `(*animators.begin())->...` twice: same diff.

Next hypothesis: real Irrlicht-style list/iterator classes with a real virtual ISceneNodeAnimator
(as in WCH) to change pseudo-register creation order, or `-fno-strict-aliasing` off.

Later attempts (worker r4-ui, 6 of 6 used):

5. Real virtual `ISceneNodeAnimator` and `ITimelineController` classes: 58 bytes, the same register
   swap, and the loop comparison operands are swapped as well (`cmp r3, r0`).
6. The first form with the TU's own dispatch views, compiled without `-fno-strict-aliasing`: the
   same difference as 5.

## Round 21 (worker r21-d11)

No proposal. The saved file loads the animator twice; retail loads it once.

- The dead counting loop of retail (`cmp r2, r0` at entry, `cmp r0, r3` inside) came out of snippets with a list
  `size()` that goes through a `distance(first, last)` helper, as in STLport.
- The r4/r5 swap follows the reference frequency. The animator has five references in a block of 819, the node three in
  blocks of 900, so the animator is coloured first and gets r4. Retail needs the animator block below about 540. It
  is 351 while the size test is still separate, and 819 after GCC merges it with the loop exit. No form that
  keeps the low value was found.

Attempts so far: 25. Nineteen snippet forms (`h`, `i`, `j`, `k`, `m`) repeat the statement order of this function (call,
size test, calls in the guarded block, return), so they are counted. This is far over the limit of 6.

## Round 29 (2026-12-25): two forms, 27 attempts in total, parked

26. List iterator with `!(*this == other)`, `size() > 0`, one local animator: 58 bytes, 15 bytes differ: the register swap and one
    comparison with exchanged operands.
27. `!animators.empty() && animators.size() > 0`, the size counted by a helper with two iterators (kept as
    `CheckpointGrabSceneNode.patch`, applies to `src/game/missions/Checkpoint.cpp`): 58 bytes, 14 bytes differ, only the r4/r5 swap.
    Both comparisons agree with retail now. This form does not prove that the source tests `empty()`.

The allocator colours the object with the larger sum of reference frequencies first. The animator has five references in the guarded
block (819), the node three in the entry block (1059): 4095 against 3177. The guarded block must run at most 0.6 times as often as the
function. Its frequency is that of the loop exit, because GCC merges the two blocks, so it equals the frequency with which the loop is
entered: 0.91 of the entry in form 26 (loop estimate) and 0.77 in form 27 (pointer comparison 85 percent). A test in front of the loop
with an estimate of 50 or 39 percent would settle it. No natural form with such a test is known: every test of the list is a pointer
comparison.

## Round 30 (2026-12-25, r30-w4): three forms, 30 attempts in total, parked

The idea came from other matches of the round: a template member with an `extern template` declaration can stay a call until the branches are
estimated, and the call would then weaken the test in front of the loop. It does not work here. All three forms give 58 bytes with only the
r4/r5 swap (7 differing bytes in the object comparison, the same as form 27).

28. The list as a class template with `extern template struct List<...>`, `if (animators.size() > 0)`. Both comparisons agree with
    retail without the `empty()` test of form 27.
29. As 28, with the declaration only for `size()`.
30. As 29, with `!animators.empty() &&` and a `distance` that takes its iterators by reference, as in STLport.

`size()` is still inlined before the estimates in all of them, probably because it is smaller than the cost of a call. The guarded block stays at 819, with the entry at
900 (28, 29) or 1059 (30).
