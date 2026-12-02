/* _ZN31CustomSceneNodeAnimatorSnapShot13GetBufferFromEPS_
 * CustomSceneNodeAnimatorSnapShot::GetBufferFrom(CustomSceneNodeAnimatorSnapShot*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48865
 * Address: 0x002dc071  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48865
 * Status: analysis listing
 */

002dc070 <_ZN31CustomSceneNodeAnimatorSnapShot13GetBufferFromEPS_>:
  2dc070:	6e83      	ldr	r3, [r0, #104]
  2dc072:	6e8a      	ldr	r2, [r1, #104]
  2dc074:	6682      	str	r2, [r0, #104]
  2dc076:	668b      	str	r3, [r1, #104]
  2dc078:	4770      	bx	lr
