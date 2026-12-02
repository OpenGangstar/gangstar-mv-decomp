/* _ZN9Character10followWallERKN6glitch4core8vector3dIfEE
 * Character::followWall(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72490
 * Address: 0x0030c6ad  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72490
 * Status: analysis listing
 */

0030c6ac <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE>:
  30c6ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  30c6ae:	4657      	mov	r7, sl
  30c6b0:	464e      	mov	r6, r9
  30c6b2:	4645      	mov	r5, r8
  30c6b4:	b4e0      	push	{r5, r6, r7}
  30c6b6:	6803      	ldr	r3, [r0, #0]
  30c6b8:	b08a      	sub	sp, #40
  30c6ba:	1c04      	adds	r4, r0, #0
  30c6bc:	af07      	add	r7, sp, #28
  30c6be:	1c0e      	adds	r6, r1, #0
  30c6c0:	6ddb      	ldr	r3, [r3, #92]
  30c6c2:	1c38      	adds	r0, r7, #0
  30c6c4:	1c21      	adds	r1, r4, #0
  30c6c6:	4798      	blx	r3
  30c6c8:	6823      	ldr	r3, [r4, #0]
  30c6ca:	ad04      	add	r5, sp, #16
  30c6cc:	1c28      	adds	r0, r5, #0
  30c6ce:	6e9b      	ldr	r3, [r3, #104]
  30c6d0:	1c21      	adds	r1, r4, #0
  30c6d2:	4798      	blx	r3
  30c6d4:	6833      	ldr	r3, [r6, #0]
  30c6d6:	9904      	ldr	r1, [sp, #16]
  30c6d8:	469a      	mov	sl, r3
  30c6da:	6873      	ldr	r3, [r6, #4]
  30c6dc:	4650      	mov	r0, sl
  30c6de:	68b6      	ldr	r6, [r6, #8]
  30c6e0:	4698      	mov	r8, r3
  30c6e2:	f772 ed54 	blx	27f18c <_stack+0x1ff18c>
  30c6e6:	6869      	ldr	r1, [r5, #4]
  30c6e8:	4681      	mov	r9, r0
  30c6ea:	4640      	mov	r0, r8
  30c6ec:	f772 ed4e 	blx	27f18c <_stack+0x1ff18c>
  30c6f0:	1c01      	adds	r1, r0, #0
  30c6f2:	4648      	mov	r0, r9
  30c6f4:	f772 ec72 	blx	27efdc <_stack+0x1fefdc>
  30c6f8:	68a9      	ldr	r1, [r5, #8]
  30c6fa:	4681      	mov	r9, r0
  30c6fc:	1c30      	adds	r0, r6, #0
  30c6fe:	f772 ed46 	blx	27f18c <_stack+0x1ff18c>
  30c702:	1c01      	adds	r1, r0, #0
  30c704:	4648      	mov	r0, r9
  30c706:	f772 ec6a 	blx	27efdc <_stack+0x1fefdc>
  30c70a:	2100      	movs	r1, #0
  30c70c:	f772 ea68 	blx	27ebe0 <_stack+0x1febe0>
  30c710:	2800      	cmp	r0, #0
  30c712:	d127      	bne.n	30c764 <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE+0xb8>
  30c714:	4d14      	ldr	r5, [pc, #80]	(30c768 <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE+0xbc>)
  30c716:	1c28      	adds	r0, r5, #0
  30c718:	4641      	mov	r1, r8
  30c71a:	f772 ed38 	blx	27f18c <_stack+0x1ff18c>
  30c71e:	6879      	ldr	r1, [r7, #4]
  30c720:	f772 ec5c 	blx	27efdc <_stack+0x1fefdc>
  30c724:	1c31      	adds	r1, r6, #0
  30c726:	4680      	mov	r8, r0
  30c728:	1c28      	adds	r0, r5, #0
  30c72a:	f772 ed30 	blx	27f18c <_stack+0x1ff18c>
  30c72e:	68b9      	ldr	r1, [r7, #8]
  30c730:	f772 ec54 	blx	27efdc <_stack+0x1fefdc>
  30c734:	4651      	mov	r1, sl
  30c736:	1c07      	adds	r7, r0, #0
  30c738:	1c28      	adds	r0, r5, #0
  30c73a:	f772 ed28 	blx	27f18c <_stack+0x1ff18c>
  30c73e:	9907      	ldr	r1, [sp, #28]
  30c740:	f772 ec4c 	blx	27efdc <_stack+0x1fefdc>
  30c744:	ae01      	add	r6, sp, #4
  30c746:	4643      	mov	r3, r8
  30c748:	60b7      	str	r7, [r6, #8]
  30c74a:	9001      	str	r0, [sp, #4]
  30c74c:	6073      	str	r3, [r6, #4]
  30c74e:	1c31      	adds	r1, r6, #0
  30c750:	1c20      	adds	r0, r4, #0
  30c752:	2264      	movs	r2, #100
  30c754:	f7ff ff8c 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  30c758:	b00a      	add	sp, #40
  30c75a:	bc1c      	pop	{r2, r3, r4}
  30c75c:	4690      	mov	r8, r2
  30c75e:	4699      	mov	r9, r3
  30c760:	46a2      	mov	sl, r4
  30c762:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30c764:	4d01      	ldr	r5, [pc, #4]	(30c76c <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE+0xc0>)
  30c766:	e7d6      	b.n	30c716 <_ZN9Character10followWallERKN6glitch4core8vector3dIfEE+0x6a>
  30c768:	43fa0000 	.word	0x43fa0000
  30c76c:	c3fa0000 	.word	0xc3fa0000
