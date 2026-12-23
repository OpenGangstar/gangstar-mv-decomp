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
