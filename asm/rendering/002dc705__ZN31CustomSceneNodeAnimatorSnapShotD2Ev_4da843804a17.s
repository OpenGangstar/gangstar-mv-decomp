/* _ZN31CustomSceneNodeAnimatorSnapShotD2Ev
 * CustomSceneNodeAnimatorSnapShot::~CustomSceneNodeAnimatorSnapShot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70957
 * Address: 0x002dc705  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70957
 * Status: analysis listing
 */

002dc704 <_ZN31CustomSceneNodeAnimatorSnapShotD2Ev>:
  2dc704:	b570      	push	{r4, r5, r6, lr}
  2dc706:	680b      	ldr	r3, [r1, #0]
  2dc708:	4d19      	ldr	r5, [pc, #100]	(2dc770 <_ZN31CustomSceneNodeAnimatorSnapShotD2Ev+0x6c>)
  2dc70a:	1c04      	adds	r4, r0, #0
  2dc70c:	6003      	str	r3, [r0, #0]
  2dc70e:	3b0c      	subs	r3, #12
  2dc710:	681b      	ldr	r3, [r3, #0]
  2dc712:	6aca      	ldr	r2, [r1, #44]
  2dc714:	447d      	add	r5, pc
  2dc716:	1c0e      	adds	r6, r1, #0
  2dc718:	50c2      	str	r2, [r0, r3]
  2dc71a:	4b16      	ldr	r3, [pc, #88]	(2dc774 <_ZN31CustomSceneNodeAnimatorSnapShotD2Ev+0x70>)
  2dc71c:	58eb      	ldr	r3, [r5, r3]
  2dc71e:	1c1a      	adds	r2, r3, #0
  2dc720:	32a4      	adds	r2, #164
  2dc722:	33b8      	adds	r3, #184
  2dc724:	6042      	str	r2, [r0, #4]
  2dc726:	6583      	str	r3, [r0, #88]
  2dc728:	6e80      	ldr	r0, [r0, #104]
  2dc72a:	2800      	cmp	r0, #0
  2dc72c:	d001      	beq.n	2dc732 <_ZN31CustomSceneNodeAnimatorSnapShotD2Ev+0x2e>
  2dc72e:	f7a4 fe73 	bl	281418 <_ZdaPv>
  2dc732:	6ee0      	ldr	r0, [r4, #108]
  2dc734:	2300      	movs	r3, #0
  2dc736:	66a3      	str	r3, [r4, #104]
  2dc738:	2800      	cmp	r0, #0
  2dc73a:	d001      	beq.n	2dc740 <_ZN31CustomSceneNodeAnimatorSnapShotD2Ev+0x3c>
  2dc73c:	f7a4 fe6c 	bl	281418 <_ZdaPv>
  2dc740:	2300      	movs	r3, #0
  2dc742:	66e3      	str	r3, [r4, #108]
  2dc744:	6873      	ldr	r3, [r6, #4]
  2dc746:	1d31      	adds	r1, r6, #4
  2dc748:	1c20      	adds	r0, r4, #0
  2dc74a:	6023      	str	r3, [r4, #0]
  2dc74c:	3b0c      	subs	r3, #12
  2dc74e:	6a4a      	ldr	r2, [r1, #36]
  2dc750:	681b      	ldr	r3, [r3, #0]
  2dc752:	3104      	adds	r1, #4
  2dc754:	50e2      	str	r2, [r4, r3]
  2dc756:	4b08      	ldr	r3, [pc, #32]	(2dc778 <_ZN31CustomSceneNodeAnimatorSnapShotD2Ev+0x74>)
  2dc758:	58eb      	ldr	r3, [r5, r3]
  2dc75a:	33a4      	adds	r3, #164
  2dc75c:	6063      	str	r3, [r4, #4]
  2dc75e:	4b07      	ldr	r3, [pc, #28]	(2dc77c <_ZN31CustomSceneNodeAnimatorSnapShotD2Ev+0x78>)
  2dc760:	58eb      	ldr	r3, [r5, r3]
  2dc762:	3308      	adds	r3, #8
  2dc764:	65a3      	str	r3, [r4, #88]
  2dc766:	f1bc fe5f 	bl	499428 <_ZN6glitch7collada21CSceneNodeAnimatorSetD2Ev>
  2dc76a:	1c20      	adds	r0, r4, #0
  2dc76c:	bd70      	pop	{r4, r5, r6, pc}
  2dc76e:	46c0      	nop			(mov r8, r8)
  2dc770:	00397470 	.word	0x00397470
  2dc774:	00002004 	.word	0x00002004
  2dc778:	00002814 	.word	0x00002814
  2dc77c:	00002b78 	.word	0x00002b78
