# Checkpoint::grabSceneNode (0x31dd9c, 58 bytes) - nonmatching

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
