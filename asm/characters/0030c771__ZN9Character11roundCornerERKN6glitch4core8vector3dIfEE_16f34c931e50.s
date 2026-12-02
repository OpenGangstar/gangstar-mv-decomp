/* _ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE
 * Character::roundCorner(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59401
 * Address: 0x0030c771  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59401
 * Status: analysis listing
 */

0030c770 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE>:
  30c770:	b5f0      	push	{r4, r5, r6, r7, lr}
  30c772:	4657      	mov	r7, sl
  30c774:	4646      	mov	r6, r8
  30c776:	b4c0      	push	{r6, r7}
  30c778:	25a8      	movs	r5, #168
  30c77a:	00ed      	lsls	r5, r5, #3
  30c77c:	5947      	ldr	r7, [r0, r5]
  30c77e:	1c04      	adds	r4, r0, #0
  30c780:	1c0e      	adds	r6, r1, #0
  30c782:	b087      	sub	sp, #28
  30c784:	1c38      	adds	r0, r7, #0
  30c786:	2100      	movs	r1, #0
  30c788:	f771 eefa 	blx	27e580 <_stack+0x1fe580>
  30c78c:	2800      	cmp	r0, #0
  30c78e:	d007      	beq.n	30c7a0 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0x30>
  30c790:	4a2d      	ldr	r2, [pc, #180]	(30c848 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xd8>)
  30c792:	2100      	movs	r1, #0
  30c794:	58a0      	ldr	r0, [r4, r2]
  30c796:	4690      	mov	r8, r2
  30c798:	f771 eef2 	blx	27e580 <_stack+0x1fe580>
  30c79c:	2800      	cmp	r0, #0
  30c79e:	d141      	bne.n	30c824 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xb4>
  30c7a0:	23a8      	movs	r3, #168
  30c7a2:	00da      	lsls	r2, r3, #3
  30c7a4:	6831      	ldr	r1, [r6, #0]
  30c7a6:	1c38      	adds	r0, r7, #0
  30c7a8:	4690      	mov	r8, r2
  30c7aa:	f772 ec18 	blx	27efdc <_stack+0x1fefdc>
  30c7ae:	4f26      	ldr	r7, [pc, #152]	(30c848 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xd8>)
  30c7b0:	4643      	mov	r3, r8
  30c7b2:	6871      	ldr	r1, [r6, #4]
  30c7b4:	50e0      	str	r0, [r4, r3]
  30c7b6:	59e0      	ldr	r0, [r4, r7]
  30c7b8:	f772 ec10 	blx	27efdc <_stack+0x1fefdc>
  30c7bc:	25a9      	movs	r5, #169
  30c7be:	00ed      	lsls	r5, r5, #3
  30c7c0:	68b1      	ldr	r1, [r6, #8]
  30c7c2:	51e0      	str	r0, [r4, r7]
  30c7c4:	5960      	ldr	r0, [r4, r5]
  30c7c6:	f772 ec0a 	blx	27efdc <_stack+0x1fefdc>
  30c7ca:	6823      	ldr	r3, [r4, #0]
  30c7cc:	5160      	str	r0, [r4, r5]
  30c7ce:	ae03      	add	r6, sp, #12
  30c7d0:	6ddb      	ldr	r3, [r3, #92]
  30c7d2:	1c30      	adds	r0, r6, #0
  30c7d4:	1c21      	adds	r1, r4, #0
  30c7d6:	4798      	blx	r3
  30c7d8:	59e0      	ldr	r0, [r4, r7]
  30c7da:	491c      	ldr	r1, [pc, #112]	(30c84c <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xdc>)
  30c7dc:	f772 ecd6 	blx	27f18c <_stack+0x1ff18c>
  30c7e0:	6871      	ldr	r1, [r6, #4]
  30c7e2:	f772 ebfc 	blx	27efdc <_stack+0x1fefdc>
  30c7e6:	4919      	ldr	r1, [pc, #100]	(30c84c <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xdc>)
  30c7e8:	1c07      	adds	r7, r0, #0
  30c7ea:	5960      	ldr	r0, [r4, r5]
  30c7ec:	f772 ecce 	blx	27f18c <_stack+0x1ff18c>
  30c7f0:	68b1      	ldr	r1, [r6, #8]
  30c7f2:	f772 ebf4 	blx	27efdc <_stack+0x1fefdc>
  30c7f6:	4642      	mov	r2, r8
  30c7f8:	1c06      	adds	r6, r0, #0
  30c7fa:	4914      	ldr	r1, [pc, #80]	(30c84c <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xdc>)
  30c7fc:	58a0      	ldr	r0, [r4, r2]
  30c7fe:	f772 ecc6 	blx	27f18c <_stack+0x1ff18c>
  30c802:	9903      	ldr	r1, [sp, #12]
  30c804:	f772 ebea 	blx	27efdc <_stack+0x1fefdc>
  30c808:	466d      	mov	r5, sp
  30c80a:	9000      	str	r0, [sp, #0]
  30c80c:	606f      	str	r7, [r5, #4]
  30c80e:	60ae      	str	r6, [r5, #8]
  30c810:	1c20      	adds	r0, r4, #0
  30c812:	4669      	mov	r1, sp
  30c814:	2264      	movs	r2, #100
  30c816:	f7ff ff2b 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  30c81a:	b007      	add	sp, #28
  30c81c:	bc0c      	pop	{r2, r3}
  30c81e:	4690      	mov	r8, r2
  30c820:	469a      	mov	sl, r3
  30c822:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30c824:	23a9      	movs	r3, #169
  30c826:	00da      	lsls	r2, r3, #3
  30c828:	58a0      	ldr	r0, [r4, r2]
  30c82a:	2100      	movs	r1, #0
  30c82c:	4692      	mov	sl, r2
  30c82e:	f771 eea8 	blx	27e580 <_stack+0x1fe580>
  30c832:	2800      	cmp	r0, #0
  30c834:	d0b4      	beq.n	30c7a0 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0x30>
  30c836:	6833      	ldr	r3, [r6, #0]
  30c838:	4642      	mov	r2, r8
  30c83a:	5163      	str	r3, [r4, r5]
  30c83c:	6873      	ldr	r3, [r6, #4]
  30c83e:	50a3      	str	r3, [r4, r2]
  30c840:	68b3      	ldr	r3, [r6, #8]
  30c842:	4652      	mov	r2, sl
  30c844:	50a3      	str	r3, [r4, r2]
  30c846:	e7e8      	b.n	30c81a <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE+0xaa>
  30c848:	00000544 	.word	0x00000544
  30c84c:	43fa0000 	.word	0x43fa0000
