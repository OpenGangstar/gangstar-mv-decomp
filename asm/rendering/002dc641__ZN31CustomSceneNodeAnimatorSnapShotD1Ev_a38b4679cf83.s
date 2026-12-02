/* _ZN31CustomSceneNodeAnimatorSnapShotD1Ev
 * CustomSceneNodeAnimatorSnapShot::~CustomSceneNodeAnimatorSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59627
 * Address: 0x002dc641  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59627
 * Status: analysis listing
 */

002dc640 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev>:
  2dc640:	b570      	push	{r4, r5, r6, lr}
  2dc642:	4d1b      	ldr	r5, [pc, #108]	(2dc6b0 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x70>)
  2dc644:	4b1b      	ldr	r3, [pc, #108]	(2dc6b4 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x74>)
  2dc646:	1c04      	adds	r4, r0, #0
  2dc648:	447d      	add	r5, pc
  2dc64a:	58eb      	ldr	r3, [r5, r3]
  2dc64c:	1c1a      	adds	r2, r3, #0
  2dc64e:	320c      	adds	r2, #12
  2dc650:	6002      	str	r2, [r0, #0]
  2dc652:	32c4      	adds	r2, #196
  2dc654:	6702      	str	r2, [r0, #112]
  2dc656:	33b8      	adds	r3, #184
  2dc658:	3a2c      	subs	r2, #44
  2dc65a:	6042      	str	r2, [r0, #4]
  2dc65c:	6583      	str	r3, [r0, #88]
  2dc65e:	6e80      	ldr	r0, [r0, #104]
  2dc660:	2800      	cmp	r0, #0
  2dc662:	d001      	beq.n	2dc668 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x28>
  2dc664:	f7a4 fed8 	bl	281418 <_ZdaPv>
  2dc668:	6ee0      	ldr	r0, [r4, #108]
  2dc66a:	2300      	movs	r3, #0
  2dc66c:	66a3      	str	r3, [r4, #104]
  2dc66e:	2800      	cmp	r0, #0
  2dc670:	d001      	beq.n	2dc676 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x36>
  2dc672:	f7a4 fed1 	bl	281418 <_ZdaPv>
  2dc676:	2300      	movs	r3, #0
  2dc678:	66e3      	str	r3, [r4, #108]
  2dc67a:	4b0f      	ldr	r3, [pc, #60]	(2dc6b8 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x78>)
  2dc67c:	1c20      	adds	r0, r4, #0
  2dc67e:	58e9      	ldr	r1, [r5, r3]
  2dc680:	684b      	ldr	r3, [r1, #4]
  2dc682:	6a8a      	ldr	r2, [r1, #40]
  2dc684:	3108      	adds	r1, #8
  2dc686:	6023      	str	r3, [r4, #0]
  2dc688:	3b0c      	subs	r3, #12
  2dc68a:	681b      	ldr	r3, [r3, #0]
  2dc68c:	50e2      	str	r2, [r4, r3]
  2dc68e:	4b0b      	ldr	r3, [pc, #44]	(2dc6bc <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x7c>)
  2dc690:	58eb      	ldr	r3, [r5, r3]
  2dc692:	33a4      	adds	r3, #164
  2dc694:	6063      	str	r3, [r4, #4]
  2dc696:	4b0a      	ldr	r3, [pc, #40]	(2dc6c0 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x80>)
  2dc698:	58eb      	ldr	r3, [r5, r3]
  2dc69a:	3308      	adds	r3, #8
  2dc69c:	65a3      	str	r3, [r4, #88]
  2dc69e:	f1bc fec3 	bl	499428 <_ZN6glitch7collada21CSceneNodeAnimatorSetD2Ev>
  2dc6a2:	4b08      	ldr	r3, [pc, #32]	(2dc6c4 <_ZN31CustomSceneNodeAnimatorSnapShotD1Ev+0x84>)
  2dc6a4:	1c20      	adds	r0, r4, #0
  2dc6a6:	58eb      	ldr	r3, [r5, r3]
  2dc6a8:	3308      	adds	r3, #8
  2dc6aa:	6723      	str	r3, [r4, #112]
  2dc6ac:	bd70      	pop	{r4, r5, r6, pc}
  2dc6ae:	46c0      	nop			(mov r8, r8)
  2dc6b0:	0039753c 	.word	0x0039753c
  2dc6b4:	00002004 	.word	0x00002004
  2dc6b8:	00002f38 	.word	0x00002f38
  2dc6bc:	00002814 	.word	0x00002814
  2dc6c0:	00002b78 	.word	0x00002b78
  2dc6c4:	00001f2c 	.word	0x00001f2c
