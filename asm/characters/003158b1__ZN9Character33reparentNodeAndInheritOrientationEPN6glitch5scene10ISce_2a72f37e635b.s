/* _ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_
 * Character::reparentNodeAndInheritOrientation(glitch::scene::ISceneNode*, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57632
 * Address: 0x003158b1  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57632
 * Status: analysis listing
 */

003158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>:
  3158b0:	b530      	push	{r4, r5, lr}
  3158b2:	b093      	sub	sp, #76
  3158b4:	1e14      	subs	r4, r2, #0
  3158b6:	d021      	beq.n	3158fc <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_+0x4c>
  3158b8:	2900      	cmp	r1, #0
  3158ba:	d01f      	beq.n	3158fc <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_+0x4c>
  3158bc:	680b      	ldr	r3, [r1, #0]
  3158be:	ad01      	add	r5, sp, #4
  3158c0:	1c08      	adds	r0, r1, #0
  3158c2:	6ddb      	ldr	r3, [r3, #92]
  3158c4:	1c21      	adds	r1, r4, #0
  3158c6:	4798      	blx	r3
  3158c8:	2100      	movs	r1, #0
  3158ca:	2240      	movs	r2, #64
  3158cc:	1c28      	adds	r0, r5, #0
  3158ce:	f769 e844 	blx	27e958 <_stack+0x1fe958>
  3158d2:	23fe      	movs	r3, #254
  3158d4:	059b      	lsls	r3, r3, #22
  3158d6:	62ab      	str	r3, [r5, #40]
  3158d8:	63eb      	str	r3, [r5, #60]
  3158da:	2200      	movs	r2, #0
  3158dc:	2340      	movs	r3, #64
  3158de:	54ea      	strb	r2, [r5, r3]
  3158e0:	4b07      	ldr	r3, [pc, #28]	(315900 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_+0x50>)
  3158e2:	1c20      	adds	r0, r4, #0
  3158e4:	1c29      	adds	r1, r5, #0
  3158e6:	9301      	str	r3, [sp, #4]
  3158e8:	616b      	str	r3, [r5, #20]
  3158ea:	6823      	ldr	r3, [r4, #0]
  3158ec:	6c5b      	ldr	r3, [r3, #68]
  3158ee:	4798      	blx	r3
  3158f0:	6822      	ldr	r2, [r4, #0]
  3158f2:	23b8      	movs	r3, #184
  3158f4:	1c20      	adds	r0, r4, #0
  3158f6:	58d3      	ldr	r3, [r2, r3]
  3158f8:	2100      	movs	r1, #0
  3158fa:	4798      	blx	r3
  3158fc:	b013      	add	sp, #76
  3158fe:	bd30      	pop	{r4, r5, pc}
  315900:	bf800000 	.word	0xbf800000
