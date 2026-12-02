/* _ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv
 * SceneAnimationSet::createSceneNodeAnimatorSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61473
 * Address: 0x00335821  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61473
 * Status: analysis listing
 */

00335820 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv>:
  335820:	b570      	push	{r4, r5, r6, lr}
  335822:	4b08      	ldr	r3, [pc, #32]	(335844 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv+0x24>)
  335824:	4908      	ldr	r1, [pc, #32]	(335848 <_ZN17SceneAnimationSet31createSceneNodeAnimatorSnapShotEv+0x28>)
  335826:	1c05      	adds	r5, r0, #0
  335828:	447b      	add	r3, pc
  33582a:	1859      	adds	r1, r3, r1
  33582c:	2234      	movs	r2, #52
  33582e:	2078      	movs	r0, #120
  335830:	2301      	movs	r3, #1
  335832:	f74b fe75 	bl	281520 <_Z11CustomAllocjPKcii>
  335836:	6869      	ldr	r1, [r5, #4]
  335838:	1c04      	adds	r4, r0, #0
  33583a:	f7a6 ffd7 	bl	2dc7ec <_ZN31CustomSceneNodeAnimatorSnapShotC1EPN6glitch7collada13CAnimationSetE>
  33583e:	1c20      	adds	r0, r4, #0
  335840:	bd70      	pop	{r4, r5, r6, pc}
  335842:	46c0      	nop			(mov r8, r8)
  335844:	0033e35c 	.word	0x0033e35c
  335848:	fff4dd58 	.word	0xfff4dd58
