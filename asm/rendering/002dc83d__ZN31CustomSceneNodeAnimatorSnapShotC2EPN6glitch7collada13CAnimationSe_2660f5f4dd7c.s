/* _ZN31CustomSceneNodeAnimatorSnapShotC2EPN6glitch7collada13CAnimationSetE
 * CustomSceneNodeAnimatorSnapShot::CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72539
 * Address: 0x002dc83d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72539
 * Status: analysis listing
 */

002dc83c <_ZN31CustomSceneNodeAnimatorSnapShotC2EPN6glitch7collada13CAnimationSetE>:
  2dc83c:	b570      	push	{r4, r5, r6, lr}
  2dc83e:	1c0e      	adds	r6, r1, #0
  2dc840:	3104      	adds	r1, #4
  2dc842:	1c04      	adds	r4, r0, #0
  2dc844:	f7ff ff9c 	bl	2dc780 <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE>
  2dc848:	6833      	ldr	r3, [r6, #0]
  2dc84a:	4d09      	ldr	r5, [pc, #36]	(2dc870 <_ZN31CustomSceneNodeAnimatorSnapShotC2EPN6glitch7collada13CAnimationSetE+0x34>)
  2dc84c:	1c20      	adds	r0, r4, #0
  2dc84e:	6023      	str	r3, [r4, #0]
  2dc850:	3b0c      	subs	r3, #12
  2dc852:	6af2      	ldr	r2, [r6, #44]
  2dc854:	681b      	ldr	r3, [r3, #0]
  2dc856:	447d      	add	r5, pc
  2dc858:	50e2      	str	r2, [r4, r3]
  2dc85a:	4b06      	ldr	r3, [pc, #24]	(2dc874 <_ZN31CustomSceneNodeAnimatorSnapShotC2EPN6glitch7collada13CAnimationSetE+0x38>)
  2dc85c:	58eb      	ldr	r3, [r5, r3]
  2dc85e:	1c1a      	adds	r2, r3, #0
  2dc860:	33b8      	adds	r3, #184
  2dc862:	32a4      	adds	r2, #164
  2dc864:	65a3      	str	r3, [r4, #88]
  2dc866:	2300      	movs	r3, #0
  2dc868:	6062      	str	r2, [r4, #4]
  2dc86a:	66a3      	str	r3, [r4, #104]
  2dc86c:	66e3      	str	r3, [r4, #108]
  2dc86e:	bd70      	pop	{r4, r5, r6, pc}
  2dc870:	0039732e 	.word	0x0039732e
  2dc874:	00002004 	.word	0x00002004
