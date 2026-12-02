/* _ZN9Character9canDetectEPS_
 * Character::canDetect(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69195
 * Address: 0x0030da05  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69195
 * Status: analysis listing
 */

0030da04 <_ZN9Character9canDetectEPS_>:
  30da04:	b5f0      	push	{r4, r5, r6, r7, lr}
  30da06:	4657      	mov	r7, sl
  30da08:	4646      	mov	r6, r8
  30da0a:	b4c0      	push	{r6, r7}
  30da0c:	1c05      	adds	r5, r0, #0
  30da0e:	b087      	sub	sp, #28
  30da10:	1c08      	adds	r0, r1, #0
  30da12:	1c0c      	adds	r4, r1, #0
  30da14:	f7fe fd2c 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30da18:	2800      	cmp	r0, #0
  30da1a:	d00c      	beq.n	30da36 <_ZN9Character9canDetectEPS_+0x32>
  30da1c:	f7b5 fe6e 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  30da20:	23b3      	movs	r3, #179
  30da22:	00db      	lsls	r3, r3, #3
  30da24:	58e9      	ldr	r1, [r5, r3]
  30da26:	58e2      	ldr	r2, [r4, r3]
  30da28:	f014 f9d4 	bl	321dd4 <_ZN15FactionsManager9isHostileEii>
  30da2c:	b007      	add	sp, #28
  30da2e:	bc0c      	pop	{r2, r3}
  30da30:	4690      	mov	r8, r2
  30da32:	469a      	mov	sl, r3
  30da34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30da36:	6823      	ldr	r3, [r4, #0]
  30da38:	ae03      	add	r6, sp, #12
  30da3a:	1c30      	adds	r0, r6, #0
  30da3c:	6ddb      	ldr	r3, [r3, #92]
  30da3e:	1c21      	adds	r1, r4, #0
  30da40:	4798      	blx	r3
  30da42:	682b      	ldr	r3, [r5, #0]
  30da44:	4668      	mov	r0, sp
  30da46:	1c29      	adds	r1, r5, #0
  30da48:	6ddb      	ldr	r3, [r3, #92]
  30da4a:	4798      	blx	r3
  30da4c:	9900      	ldr	r1, [sp, #0]
  30da4e:	9803      	ldr	r0, [sp, #12]
  30da50:	f770 ef28 	blx	27e8a4 <_stack+0x1fe8a4>
  30da54:	466f      	mov	r7, sp
  30da56:	4680      	mov	r8, r0
  30da58:	6879      	ldr	r1, [r7, #4]
  30da5a:	6870      	ldr	r0, [r6, #4]
  30da5c:	f770 ef22 	blx	27e8a4 <_stack+0x1fe8a4>
  30da60:	68b9      	ldr	r1, [r7, #8]
  30da62:	4682      	mov	sl, r0
  30da64:	68b0      	ldr	r0, [r6, #8]
  30da66:	f770 ef1e 	blx	27e8a4 <_stack+0x1fe8a4>
  30da6a:	4641      	mov	r1, r8
  30da6c:	1c06      	adds	r6, r0, #0
  30da6e:	4640      	mov	r0, r8
  30da70:	f771 eb8c 	blx	27f18c <_stack+0x1ff18c>
  30da74:	4651      	mov	r1, sl
  30da76:	1c07      	adds	r7, r0, #0
  30da78:	4650      	mov	r0, sl
  30da7a:	f771 eb88 	blx	27f18c <_stack+0x1ff18c>
  30da7e:	1c01      	adds	r1, r0, #0
  30da80:	1c38      	adds	r0, r7, #0
  30da82:	f771 eaac 	blx	27efdc <_stack+0x1fefdc>
  30da86:	1c31      	adds	r1, r6, #0
  30da88:	1c07      	adds	r7, r0, #0
  30da8a:	1c30      	adds	r0, r6, #0
  30da8c:	f771 eb7e 	blx	27f18c <_stack+0x1ff18c>
  30da90:	1c01      	adds	r1, r0, #0
  30da92:	1c38      	adds	r0, r7, #0
  30da94:	f771 eaa2 	blx	27efdc <_stack+0x1fefdc>
  30da98:	4903      	ldr	r1, [pc, #12]	(30daa8 <_ZN9Character9canDetectEPS_+0xa4>)
  30da9a:	f771 e8a2 	blx	27ebe0 <_stack+0x1febe0>
  30da9e:	1c03      	adds	r3, r0, #0
  30daa0:	2000      	movs	r0, #0
  30daa2:	2b00      	cmp	r3, #0
  30daa4:	d0c2      	beq.n	30da2c <_ZN9Character9canDetectEPS_+0x28>
  30daa6:	e7b9      	b.n	30da1c <_ZN9Character9canDetectEPS_+0x18>
  30daa8:	4b095440 	.word	0x4b095440
