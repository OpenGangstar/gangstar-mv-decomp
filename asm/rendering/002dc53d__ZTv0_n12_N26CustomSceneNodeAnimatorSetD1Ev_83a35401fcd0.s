/* _ZTv0_n12_N26CustomSceneNodeAnimatorSetD1Ev
 * virtual thunk to CustomSceneNodeAnimatorSet::~CustomSceneNodeAnimatorSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56757
 * Address: 0x002dc53d  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56757
 * Status: analysis listing
 */

002dc53c <_ZTv0_n12_N26CustomSceneNodeAnimatorSetD1Ev>:
  2dc53c:	b510      	push	{r4, lr}
  2dc53e:	6803      	ldr	r3, [r0, #0]
  2dc540:	3b0c      	subs	r3, #12
  2dc542:	681b      	ldr	r3, [r3, #0]
  2dc544:	18c0      	adds	r0, r0, r3
  2dc546:	f7ff ffd3 	bl	2dc4f0 <_ZN26CustomSceneNodeAnimatorSetD1Ev>
  2dc54a:	bd10      	pop	{r4, pc}
