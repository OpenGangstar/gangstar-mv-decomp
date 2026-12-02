/* _ZN16CollisionBodyDefD1Ev
 * CollisionBodyDef::~CollisionBodyDef()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57586
 * Address: 0x0028f5e5  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionBodyDef; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57586
 * Status: analysis listing
 */

0028f5e4 <_ZN16CollisionBodyDefD1Ev>:
  28f5e4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28f5e6:	4657      	mov	r7, sl
  28f5e8:	4646      	mov	r6, r8
  28f5ea:	b4c0      	push	{r6, r7}
  28f5ec:	1c05      	adds	r5, r0, #0
  28f5ee:	69c0      	ldr	r0, [r0, #28]
  28f5f0:	2800      	cmp	r0, #0
  28f5f2:	d003      	beq.n	28f5fc <_ZN16CollisionBodyDefD1Ev+0x18>
  28f5f4:	f7ff f8ce 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  28f5f8:	2300      	movs	r3, #0
  28f5fa:	61eb      	str	r3, [r5, #28]
  28f5fc:	6ba8      	ldr	r0, [r5, #56]
  28f5fe:	2800      	cmp	r0, #0
  28f600:	d002      	beq.n	28f608 <_ZN16CollisionBodyDefD1Ev+0x24>
  28f602:	6803      	ldr	r3, [r0, #0]
  28f604:	681b      	ldr	r3, [r3, #0]
  28f606:	4798      	blx	r3
  28f608:	6828      	ldr	r0, [r5, #0]
  28f60a:	686a      	ldr	r2, [r5, #4]
  28f60c:	1a13      	subs	r3, r2, r0
  28f60e:	109b      	asrs	r3, r3, #2
  28f610:	2b00      	cmp	r3, #0
  28f612:	d01f      	beq.n	28f654 <_ZN16CollisionBodyDefD1Ev+0x70>
  28f614:	2400      	movs	r4, #0
  28f616:	2190      	movs	r1, #144
  28f618:	2700      	movs	r7, #0
  28f61a:	4688      	mov	r8, r1
  28f61c:	46a2      	mov	sl, r4
  28f61e:	00bf      	lsls	r7, r7, #2
  28f620:	59c3      	ldr	r3, [r0, r7]
  28f622:	2b00      	cmp	r3, #0
  28f624:	d010      	beq.n	28f648 <_ZN16CollisionBodyDefD1Ev+0x64>
  28f626:	4642      	mov	r2, r8
  28f628:	589e      	ldr	r6, [r3, r2]
  28f62a:	2e00      	cmp	r6, #0
  28f62c:	d006      	beq.n	28f63c <_ZN16CollisionBodyDefD1Ev+0x58>
  28f62e:	1c30      	adds	r0, r6, #0
  28f630:	f7ff f8b0 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  28f634:	1c30      	adds	r0, r6, #0
  28f636:	f7ff ffbf 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  28f63a:	6828      	ldr	r0, [r5, #0]
  28f63c:	59c3      	ldr	r3, [r0, r7]
  28f63e:	4652      	mov	r2, sl
  28f640:	4641      	mov	r1, r8
  28f642:	505a      	str	r2, [r3, r1]
  28f644:	6828      	ldr	r0, [r5, #0]
  28f646:	686a      	ldr	r2, [r5, #4]
  28f648:	1a13      	subs	r3, r2, r0
  28f64a:	3401      	adds	r4, #1
  28f64c:	109b      	asrs	r3, r3, #2
  28f64e:	1c27      	adds	r7, r4, #0
  28f650:	42a3      	cmp	r3, r4
  28f652:	d8e4      	bhi.n	28f61e <_ZN16CollisionBodyDefD1Ev+0x3a>
  28f654:	2800      	cmp	r0, #0
  28f656:	d002      	beq.n	28f65e <_ZN16CollisionBodyDefD1Ev+0x7a>
  28f658:	2100      	movs	r1, #0
  28f65a:	f7f1 fead 	bl	2813b8 <_Z10CustomFreePvi>
  28f65e:	1c28      	adds	r0, r5, #0
  28f660:	bc0c      	pop	{r2, r3}
  28f662:	4690      	mov	r8, r2
  28f664:	469a      	mov	sl, r3
  28f666:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
