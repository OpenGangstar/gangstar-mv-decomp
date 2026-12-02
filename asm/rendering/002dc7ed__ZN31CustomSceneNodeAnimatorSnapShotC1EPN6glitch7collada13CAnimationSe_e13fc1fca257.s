/* _ZN31CustomSceneNodeAnimatorSnapShotC1EPN6glitch7collada13CAnimationSetE
 * CustomSceneNodeAnimatorSnapShot::CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62820
 * Address: 0x002dc7ed  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62820
 * Status: analysis listing
 */

002dc7ec <_ZN31CustomSceneNodeAnimatorSnapShotC1EPN6glitch7collada13CAnimationSetE>:
  2dc7ec:	b570      	push	{r4, r5, r6, lr}
  2dc7ee:	2301      	movs	r3, #1
  2dc7f0:	4d0e      	ldr	r5, [pc, #56]	(2dc82c <_ZN31CustomSceneNodeAnimatorSnapShotC1EPN6glitch7collada13CAnimationSetE+0x40>)
  2dc7f2:	6743      	str	r3, [r0, #116]
  2dc7f4:	4b0e      	ldr	r3, [pc, #56]	(2dc830 <_ZN31CustomSceneNodeAnimatorSnapShotC1EPN6glitch7collada13CAnimationSetE+0x44>)
  2dc7f6:	1c0a      	adds	r2, r1, #0
  2dc7f8:	490e      	ldr	r1, [pc, #56]	(2dc834 <_ZN31CustomSceneNodeAnimatorSnapShotC1EPN6glitch7collada13CAnimationSetE+0x48>)
  2dc7fa:	447d      	add	r5, pc
  2dc7fc:	58eb      	ldr	r3, [r5, r3]
  2dc7fe:	5869      	ldr	r1, [r5, r1]
  2dc800:	1c04      	adds	r4, r0, #0
  2dc802:	3308      	adds	r3, #8
  2dc804:	6703      	str	r3, [r0, #112]
  2dc806:	3104      	adds	r1, #4
  2dc808:	f7ff ffba 	bl	2dc780 <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE>
  2dc80c:	4b0a      	ldr	r3, [pc, #40]	(2dc838 <_ZN31CustomSceneNodeAnimatorSnapShotC1EPN6glitch7collada13CAnimationSetE+0x4c>)
  2dc80e:	1c20      	adds	r0, r4, #0
  2dc810:	58eb      	ldr	r3, [r5, r3]
  2dc812:	1c1a      	adds	r2, r3, #0
  2dc814:	320c      	adds	r2, #12
  2dc816:	6022      	str	r2, [r4, #0]
  2dc818:	33b8      	adds	r3, #184
  2dc81a:	32c4      	adds	r2, #196
  2dc81c:	6722      	str	r2, [r4, #112]
  2dc81e:	65a3      	str	r3, [r4, #88]
  2dc820:	3a2c      	subs	r2, #44
  2dc822:	2300      	movs	r3, #0
  2dc824:	6062      	str	r2, [r4, #4]
  2dc826:	66a3      	str	r3, [r4, #104]
  2dc828:	66e3      	str	r3, [r4, #108]
  2dc82a:	bd70      	pop	{r4, r5, r6, pc}
  2dc82c:	0039738a 	.word	0x0039738a
  2dc830:	00001f2c 	.word	0x00001f2c
  2dc834:	00002f38 	.word	0x00002f38
  2dc838:	00002004 	.word	0x00002004
