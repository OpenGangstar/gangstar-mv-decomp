/* _ZN6Player16setCollisionMaskEi
 * Player::setCollisionMask(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59151
 * Address: 0x00327969  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59151
 * Status: analysis listing
 */

00327968 <_ZN6Player16setCollisionMaskEi>:
  327968:	b5f0      	push	{r4, r5, r6, r7, lr}
  32796a:	4657      	mov	r7, sl
  32796c:	464e      	mov	r6, r9
  32796e:	4645      	mov	r5, r8
  327970:	b4e0      	push	{r5, r6, r7}
  327972:	4b15      	ldr	r3, [pc, #84]	(3279c8 <_ZN6Player16setCollisionMaskEi+0x60>)
  327974:	4f15      	ldr	r7, [pc, #84]	(3279cc <_ZN6Player16setCollisionMaskEi+0x64>)
  327976:	1c06      	adds	r6, r0, #0
  327978:	58c3      	ldr	r3, [r0, r3]
  32797a:	447f      	add	r7, pc
  32797c:	1c0d      	adds	r5, r1, #0
  32797e:	2b00      	cmp	r3, #0
  327980:	d01c      	beq.n	3279bc <_ZN6Player16setCollisionMaskEi+0x54>
  327982:	6e5c      	ldr	r4, [r3, #100]
  327984:	2c00      	cmp	r4, #0
  327986:	d019      	beq.n	3279bc <_ZN6Player16setCollisionMaskEi+0x54>
  327988:	219f      	movs	r1, #159
  32798a:	00ca      	lsls	r2, r1, #3
  32798c:	4b10      	ldr	r3, [pc, #64]	(3279d0 <_ZN6Player16setCollisionMaskEi+0x68>)
  32798e:	4911      	ldr	r1, [pc, #68]	(3279d4 <_ZN6Player16setCollisionMaskEi+0x6c>)
  327990:	4690      	mov	r8, r2
  327992:	469a      	mov	sl, r3
  327994:	4689      	mov	r9, r1
  327996:	8ca3      	ldrh	r3, [r4, #36]
  327998:	42ab      	cmp	r3, r5
  32799a:	d00c      	beq.n	3279b6 <_ZN6Player16setCollisionMaskEi+0x4e>
  32799c:	4642      	mov	r2, r8
  32799e:	4651      	mov	r1, sl
  3279a0:	5ab3      	ldrh	r3, [r6, r2]
  3279a2:	5a72      	ldrh	r2, [r6, r1]
  3279a4:	84a5      	strh	r5, [r4, #36]
  3279a6:	8463      	strh	r3, [r4, #34]
  3279a8:	84e2      	strh	r2, [r4, #38]
  3279aa:	464a      	mov	r2, r9
  3279ac:	58bb      	ldr	r3, [r7, r2]
  3279ae:	1c21      	adds	r1, r4, #0
  3279b0:	6818      	ldr	r0, [r3, #0]
  3279b2:	f244 ffff 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  3279b6:	68a4      	ldr	r4, [r4, #8]
  3279b8:	2c00      	cmp	r4, #0
  3279ba:	d1ec      	bne.n	327996 <_ZN6Player16setCollisionMaskEi+0x2e>
  3279bc:	bc1c      	pop	{r2, r3, r4}
  3279be:	4690      	mov	r8, r2
  3279c0:	4699      	mov	r9, r3
  3279c2:	46a2      	mov	sl, r4
  3279c4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3279c6:	46c0      	nop			(mov r8, r8)
  3279c8:	00000554 	.word	0x00000554
  3279cc:	0034c20a 	.word	0x0034c20a
  3279d0:	000004fc 	.word	0x000004fc
  3279d4:	000012ac 	.word	0x000012ac
