/* _ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE
 * Character::orientTowards(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61198
 * Address: 0x00313579  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61198
 * Status: analysis listing
 */

00313578 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE>:
  313578:	b5f0      	push	{r4, r5, r6, r7, lr}
  31357a:	4657      	mov	r7, sl
  31357c:	4646      	mov	r6, r8
  31357e:	b4c0      	push	{r6, r7}
  313580:	6803      	ldr	r3, [r0, #0]
  313582:	b08d      	sub	sp, #52
  313584:	ae09      	add	r6, sp, #36
  313586:	1c04      	adds	r4, r0, #0
  313588:	6e5b      	ldr	r3, [r3, #100]
  31358a:	1c0d      	adds	r5, r1, #0
  31358c:	1c30      	adds	r0, r6, #0
  31358e:	1c21      	adds	r1, r4, #0
  313590:	4798      	blx	r3
  313592:	1c28      	adds	r0, r5, #0
  313594:	f77c fc70 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  313598:	1c05      	adds	r5, r0, #0
  31359a:	6829      	ldr	r1, [r5, #0]
  31359c:	9809      	ldr	r0, [sp, #36]
  31359e:	f76b edf6 	blx	27f18c <_stack+0x1ff18c>
  3135a2:	6869      	ldr	r1, [r5, #4]
  3135a4:	1c07      	adds	r7, r0, #0
  3135a6:	6870      	ldr	r0, [r6, #4]
  3135a8:	f76b edf0 	blx	27f18c <_stack+0x1ff18c>
  3135ac:	1c01      	adds	r1, r0, #0
  3135ae:	1c38      	adds	r0, r7, #0
  3135b0:	f76b ed14 	blx	27efdc <_stack+0x1fefdc>
  3135b4:	68a9      	ldr	r1, [r5, #8]
  3135b6:	1c07      	adds	r7, r0, #0
  3135b8:	68b0      	ldr	r0, [r6, #8]
  3135ba:	f76b ede8 	blx	27f18c <_stack+0x1ff18c>
  3135be:	1c01      	adds	r1, r0, #0
  3135c0:	1c38      	adds	r0, r7, #0
  3135c2:	f76b ed0c 	blx	27efdc <_stack+0x1fefdc>
  3135c6:	6924      	ldr	r4, [r4, #16]
  3135c8:	229c      	movs	r2, #156
  3135ca:	1c05      	adds	r5, r0, #0
  3135cc:	6823      	ldr	r3, [r4, #0]
  3135ce:	1c20      	adds	r0, r4, #0
  3135d0:	af05      	add	r7, sp, #20
  3135d2:	589a      	ldr	r2, [r3, r2]
  3135d4:	ae01      	add	r6, sp, #4
  3135d6:	4692      	mov	sl, r2
  3135d8:	2298      	movs	r2, #152
  3135da:	589b      	ldr	r3, [r3, r2]
  3135dc:	4798      	blx	r3
  3135de:	491c      	ldr	r1, [pc, #112]	(313650 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xd8>)
  3135e0:	4680      	mov	r8, r0
  3135e2:	1c28      	adds	r0, r5, #0
  3135e4:	f76b edd2 	blx	27f18c <_stack+0x1ff18c>
  3135e8:	f76b eb78 	blx	27ecdc <_stack+0x1fecdc>
  3135ec:	4b17      	ldr	r3, [pc, #92]	(31364c <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xd4>)
  3135ee:	4a16      	ldr	r2, [pc, #88]	(313648 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xd0>)
  3135f0:	f76b ec5e 	blx	27eeb0 <_stack+0x1feeb0>
  3135f4:	f76b ead6 	blx	27eba4 <_stack+0x1feba4>
  3135f8:	4916      	ldr	r1, [pc, #88]	(313654 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xdc>)
  3135fa:	f76b edc8 	blx	27f18c <_stack+0x1ff18c>
  3135fe:	1c01      	adds	r1, r0, #0
  313600:	1c38      	adds	r0, r7, #0
  313602:	f7ff fe31 	bl	313268 <_ZN6glitch4core10quaternion3setEfff.clone.1>
  313606:	1c3a      	adds	r2, r7, #0
  313608:	1c30      	adds	r0, r6, #0
  31360a:	4641      	mov	r1, r8
  31360c:	f7f8 fc08 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  313610:	1c20      	adds	r0, r4, #0
  313612:	1c31      	adds	r1, r6, #0
  313614:	47d0      	blx	sl
  313616:	1c28      	adds	r0, r5, #0
  313618:	490f      	ldr	r1, [pc, #60]	(313658 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xe0>)
  31361a:	f76b eae2 	blx	27ebe0 <_stack+0x1febe0>
  31361e:	2400      	movs	r4, #0
  313620:	2800      	cmp	r0, #0
  313622:	d007      	beq.n	313634 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xbc>
  313624:	1c28      	adds	r0, r5, #0
  313626:	490d      	ldr	r1, [pc, #52]	(31365c <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xe4>)
  313628:	f76b e906 	blx	27e838 <_stack+0x1fe838>
  31362c:	2800      	cmp	r0, #0
  31362e:	d107      	bne.n	313640 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xc8>
  313630:	0624      	lsls	r4, r4, #24
  313632:	0e24      	lsrs	r4, r4, #24
  313634:	b00d      	add	sp, #52
  313636:	1c20      	adds	r0, r4, #0
  313638:	bc0c      	pop	{r2, r3}
  31363a:	4690      	mov	r8, r2
  31363c:	469a      	mov	sl, r3
  31363e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  313640:	2401      	movs	r4, #1
  313642:	e7f5      	b.n	313630 <_ZN9Character13orientTowardsERN6glitch4core8vector3dIfEE+0xb8>
  313644:	46c0      	nop			(mov r8, r8)
  313646:	46c0      	nop			(mov r8, r8)
  313648:	9999999a 	.word	0x9999999a
  31364c:	3fb99999 	.word	0x3fb99999
  313650:	442f0000 	.word	0x442f0000
  313654:	bc8efa35 	.word	0xbc8efa35
  313658:	3c23d70a 	.word	0x3c23d70a
  31365c:	bc23d70a 	.word	0xbc23d70a
