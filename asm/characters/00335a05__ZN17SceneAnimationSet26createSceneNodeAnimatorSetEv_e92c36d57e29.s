/* _ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv
 * SceneAnimationSet::createSceneNodeAnimatorSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53431
 * Address: 0x00335a05  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53431
 * Status: analysis listing
 */

00335a04 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv>:
  335a04:	b570      	push	{r4, r5, r6, lr}
  335a06:	4b08      	ldr	r3, [pc, #32]	(335a28 <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv+0x24>)
  335a08:	4908      	ldr	r1, [pc, #32]	(335a2c <_ZN17SceneAnimationSet26createSceneNodeAnimatorSetEv+0x28>)
  335a0a:	1c05      	adds	r5, r0, #0
  335a0c:	447b      	add	r3, pc
  335a0e:	1859      	adds	r1, r3, r1
  335a10:	222e      	movs	r2, #46
  335a12:	2070      	movs	r0, #112
  335a14:	2301      	movs	r3, #1
  335a16:	f74b fd83 	bl	281520 <_Z11CustomAllocjPKcii>
  335a1a:	6869      	ldr	r1, [r5, #4]
  335a1c:	1c04      	adds	r4, r0, #0
  335a1e:	f7ff ffb9 	bl	335994 <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE>
  335a22:	1c20      	adds	r0, r4, #0
  335a24:	bd70      	pop	{r4, r5, r6, pc}
  335a26:	46c0      	nop			(mov r8, r8)
  335a28:	0033e178 	.word	0x0033e178
  335a2c:	fff4dd58 	.word	0xfff4dd58
