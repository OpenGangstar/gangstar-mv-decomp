/* _ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE
 * CustomSceneNodeAnimatorSet::CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50991
 * Address: 0x002dc781  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50991
 * Status: analysis listing
 */

002dc780 <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE>:
  2dc780:	b570      	push	{r4, r5, r6, lr}
  2dc782:	4d17      	ldr	r5, [pc, #92]	(2dc7e0 <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE+0x60>)
  2dc784:	b082      	sub	sp, #8
  2dc786:	1c0e      	adds	r6, r1, #0
  2dc788:	447d      	add	r5, pc
  2dc78a:	1c04      	adds	r4, r0, #0
  2dc78c:	3104      	adds	r1, #4
  2dc78e:	9201      	str	r2, [sp, #4]
  2dc790:	2a00      	cmp	r2, #0
  2dc792:	d002      	beq.n	2dc79a <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE+0x1a>
  2dc794:	6853      	ldr	r3, [r2, #4]
  2dc796:	3301      	adds	r3, #1
  2dc798:	6053      	str	r3, [r2, #4]
  2dc79a:	1c20      	adds	r0, r4, #0
  2dc79c:	aa01      	add	r2, sp, #4
  2dc79e:	f1bd fc0b 	bl	499fb8 <_ZN6glitch7collada21CSceneNodeAnimatorSetC2ERKN5boost13intrusive_ptrINS0_13CAnimationSetEEE>
  2dc7a2:	9801      	ldr	r0, [sp, #4]
  2dc7a4:	2800      	cmp	r0, #0
  2dc7a6:	d001      	beq.n	2dc7ac <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE+0x2c>
  2dc7a8:	f7a5 fca0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dc7ac:	4b0d      	ldr	r3, [pc, #52]	(2dc7e4 <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE+0x64>)
  2dc7ae:	2264      	movs	r2, #100
  2dc7b0:	b002      	add	sp, #8
  2dc7b2:	58eb      	ldr	r3, [r5, r3]
  2dc7b4:	1c20      	adds	r0, r4, #0
  2dc7b6:	3308      	adds	r3, #8
  2dc7b8:	65a3      	str	r3, [r4, #88]
  2dc7ba:	2300      	movs	r3, #0
  2dc7bc:	65e3      	str	r3, [r4, #92]
  2dc7be:	6623      	str	r3, [r4, #96]
  2dc7c0:	54a3      	strb	r3, [r4, r2]
  2dc7c2:	6833      	ldr	r3, [r6, #0]
  2dc7c4:	6023      	str	r3, [r4, #0]
  2dc7c6:	3b0c      	subs	r3, #12
  2dc7c8:	6a72      	ldr	r2, [r6, #36]
  2dc7ca:	681b      	ldr	r3, [r3, #0]
  2dc7cc:	50e2      	str	r2, [r4, r3]
  2dc7ce:	4b06      	ldr	r3, [pc, #24]	(2dc7e8 <_ZN26CustomSceneNodeAnimatorSetC2EPN6glitch7collada13CAnimationSetE+0x68>)
  2dc7d0:	58eb      	ldr	r3, [r5, r3]
  2dc7d2:	1c1a      	adds	r2, r3, #0
  2dc7d4:	32a4      	adds	r2, #164
  2dc7d6:	33b8      	adds	r3, #184
  2dc7d8:	6062      	str	r2, [r4, #4]
  2dc7da:	65a3      	str	r3, [r4, #88]
  2dc7dc:	bd70      	pop	{r4, r5, r6, pc}
  2dc7de:	46c0      	nop			(mov r8, r8)
  2dc7e0:	003973fc 	.word	0x003973fc
  2dc7e4:	00002b78 	.word	0x00002b78
  2dc7e8:	00002814 	.word	0x00002814
