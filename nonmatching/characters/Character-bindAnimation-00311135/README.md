# Character::bindAnimation(AnimationInfo&, ISceneNode*, bool): nonmatching (GOT row)

- Target: `_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb`, Miami Thumb 0x311135, 328 bytes.
- Mode: `miami_got_generic_v1`. The GOT global is `gNumAnim`.
- Source: `CharacterBindAnimation.cpp`, adapted from WCH `Character.cpp:1972`.
- Strings: "Bip01-node", "shadow-node" and "Bip01_Head-node", plus the Character.cpp path for the tagged `new` calls.
- Flags: Miami Thumb set plus `-fno-rtti`.

## Status

| Flags | `--measure` result |
| --- | --- |
| Standard | `obj_size=332` against `retail_size=328`. GCC copies the header of the child-list loop, adding a `cmp`/`beq` guard. |
| Diagnostic `-fno-tree-ch` | `obj_size=328`, `non_reloc_diff=1`. The only remaining byte is the operand order of the loop exit `cmp`: retail `cmp r8, r4` (end, hook), compiled `cmp r4, r8`. |

`-fno-tree-ch` is not the calibrated recipe and was used only as a diagnostic. The unit was not run in full and no credit is claimed.

## Attempts (pool round 2026-12-15, worker audio)

1. Inline `for` loop with `break`.
2. Child search moved into an inline helper that returns the child.
3. `while ((hook = hook->next) != &children)`. This gave 324 B.
4. Iterator class with `operator*`/`operator++`/`operator!=`. Worse.
5. `&node->children != hook` operand order, combined with the diagnostic `-fno-tree-ch`.

6. In `tu-character`, the child iterator of `src/game/rendering/SetupRenderLayer.cpp` (`operator!=` as the negated `operator==`,
   `void operator++()`), in an inline search helper. 332 B, the header is still copied. That iterator gives the uncopied
   header in `setupRenderLayer`, so its shape alone is not the cause. This function is at its attempt limit.

## Next hypothesis

Find a loop shape where `do_while_loop_p` holds: an empty latch and a header with more than the exit condition. A boost::intrusive-style iterator that carries a second member may do this, and the same shape may fix the `cmp` operand order.

## Round 21 diagnosis (r21-d1; the proposed form was not compiled)

**Attempts corrected: 6 (8 with 2 borderline).** 6 by earlier workers. In round 21 r21-d1 compiled the iterator loop snippet and one with a bool result passed as int. These are borderline under the snippet rule.

Same cause and same iterator class as `dropAllInOne` (`nonmatching/world/DropAllInOne.md`). Form proposed (high).

## Round 21 (attempts so far: 7)

With an iterator that has a user-written constructor the loop header is not copied: 328 / 328 under the unit's flags, one
differing byte, the operand order of the loop test at +0x62 (retail `cmp r8, r4`, ours `cmp r4, r8`). The form is in
`../CharacterTuNearMisses/round21-misses.patch`.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: 7. The saved form was rebuilt: one differing byte. GCC compares the lower SSA version first. The loop stands in an inline
helper, and inlining numbers its names again in statement order, so the iterator gets a lower number than `end()`. In
`dropAllInOne` the loop stands in the function itself and the order is the other one, retail's. Proposed (high): the same loop
written directly in `bindAnimation`. Not compiled.
