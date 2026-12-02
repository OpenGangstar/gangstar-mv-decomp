/* _ZN9Character30isProgressingTowardDestinationEv
 * Character::isProgressingTowardDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47692
 * Address: 0x0030cb7d  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47692
 * Status: analysis listing
 */

0030cb7c <_ZN9Character30isProgressingTowardDestinationEv>:
  30cb7c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30cb7e:	465f      	mov	r7, fp
  30cb80:	4656      	mov	r6, sl
  30cb82:	464d      	mov	r5, r9
  30cb84:	4644      	mov	r4, r8
  30cb86:	b4f0      	push	{r4, r5, r6, r7}
  30cb88:	4d31      	ldr	r5, [pc, #196]	(30cc50 <_ZN9Character30isProgressingTowardDestinationEv+0xd4>)
  30cb8a:	23a7      	movs	r3, #167
  30cb8c:	00db      	lsls	r3, r3, #3
  30cb8e:	4931      	ldr	r1, [pc, #196]	(30cc54 <_ZN9Character30isProgressingTowardDestinationEv+0xd8>)
  30cb90:	58c2      	ldr	r2, [r0, r3]
  30cb92:	447d      	add	r5, pc
  30cb94:	5869      	ldr	r1, [r5, r1]
  30cb96:	3201      	adds	r2, #1
  30cb98:	50c2      	str	r2, [r0, r3]
  30cb9a:	6809      	ldr	r1, [r1, #0]
  30cb9c:	1c04      	adds	r4, r0, #0
  30cb9e:	b089      	sub	sp, #36
  30cba0:	2001      	movs	r0, #1
  30cba2:	428a      	cmp	r2, r1
  30cba4:	da06      	bge.n	30cbb4 <_ZN9Character30isProgressingTowardDestinationEv+0x38>
  30cba6:	b009      	add	sp, #36
  30cba8:	bc3c      	pop	{r2, r3, r4, r5}
  30cbaa:	4690      	mov	r8, r2
  30cbac:	4699      	mov	r9, r3
  30cbae:	46a2      	mov	sl, r4
  30cbb0:	46ab      	mov	fp, r5
  30cbb2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30cbb4:	2200      	movs	r2, #0
  30cbb6:	50e2      	str	r2, [r4, r3]
  30cbb8:	6823      	ldr	r3, [r4, #0]
  30cbba:	ae05      	add	r6, sp, #20
  30cbbc:	1c30      	adds	r0, r6, #0
  30cbbe:	6ddb      	ldr	r3, [r3, #92]
  30cbc0:	1c21      	adds	r1, r4, #0
  30cbc2:	4798      	blx	r3
  30cbc4:	4a24      	ldr	r2, [pc, #144]	(30cc58 <_ZN9Character30isProgressingTowardDestinationEv+0xdc>)
  30cbc6:	9805      	ldr	r0, [sp, #20]
  30cbc8:	27a6      	movs	r7, #166
  30cbca:	58a1      	ldr	r1, [r4, r2]
  30cbcc:	4690      	mov	r8, r2
  30cbce:	f771 ee6a 	blx	27e8a4 <_stack+0x1fe8a4>
  30cbd2:	00ff      	lsls	r7, r7, #3
  30cbd4:	59e1      	ldr	r1, [r4, r7]
  30cbd6:	4681      	mov	r9, r0
  30cbd8:	6870      	ldr	r0, [r6, #4]
  30cbda:	f771 ee64 	blx	27e8a4 <_stack+0x1fe8a4>
  30cbde:	4b1f      	ldr	r3, [pc, #124]	(30cc5c <_ZN9Character30isProgressingTowardDestinationEv+0xe0>)
  30cbe0:	4683      	mov	fp, r0
  30cbe2:	68b0      	ldr	r0, [r6, #8]
  30cbe4:	58e1      	ldr	r1, [r4, r3]
  30cbe6:	469a      	mov	sl, r3
  30cbe8:	f771 ee5c 	blx	27e8a4 <_stack+0x1fe8a4>
  30cbec:	9001      	str	r0, [sp, #4]
  30cbee:	6823      	ldr	r3, [r4, #0]
  30cbf0:	ae02      	add	r6, sp, #8
  30cbf2:	1c30      	adds	r0, r6, #0
  30cbf4:	1c21      	adds	r1, r4, #0
  30cbf6:	6ddb      	ldr	r3, [r3, #92]
  30cbf8:	4798      	blx	r3
  30cbfa:	9b02      	ldr	r3, [sp, #8]
  30cbfc:	4642      	mov	r2, r8
  30cbfe:	4649      	mov	r1, r9
  30cc00:	50a3      	str	r3, [r4, r2]
  30cc02:	6873      	ldr	r3, [r6, #4]
  30cc04:	4652      	mov	r2, sl
  30cc06:	4648      	mov	r0, r9
  30cc08:	51e3      	str	r3, [r4, r7]
  30cc0a:	68b3      	ldr	r3, [r6, #8]
  30cc0c:	50a3      	str	r3, [r4, r2]
  30cc0e:	4b14      	ldr	r3, [pc, #80]	(30cc60 <_ZN9Character30isProgressingTowardDestinationEv+0xe4>)
  30cc10:	2400      	movs	r4, #0
  30cc12:	58ed      	ldr	r5, [r5, r3]
  30cc14:	f772 eaba 	blx	27f18c <_stack+0x1ff18c>
  30cc18:	4659      	mov	r1, fp
  30cc1a:	1c06      	adds	r6, r0, #0
  30cc1c:	4658      	mov	r0, fp
  30cc1e:	f772 eab6 	blx	27f18c <_stack+0x1ff18c>
  30cc22:	1c01      	adds	r1, r0, #0
  30cc24:	1c30      	adds	r0, r6, #0
  30cc26:	f772 e9da 	blx	27efdc <_stack+0x1fefdc>
  30cc2a:	1c06      	adds	r6, r0, #0
  30cc2c:	9801      	ldr	r0, [sp, #4]
  30cc2e:	1c01      	adds	r1, r0, #0
  30cc30:	f772 eaac 	blx	27f18c <_stack+0x1ff18c>
  30cc34:	1c01      	adds	r1, r0, #0
  30cc36:	1c30      	adds	r0, r6, #0
  30cc38:	f772 e9d0 	blx	27efdc <_stack+0x1fefdc>
  30cc3c:	1c01      	adds	r1, r0, #0
  30cc3e:	6828      	ldr	r0, [r5, #0]
  30cc40:	f772 e8c4 	blx	27edcc <_stack+0x1fedcc>
  30cc44:	2800      	cmp	r0, #0
  30cc46:	d000      	beq.n	30cc4a <_ZN9Character30isProgressingTowardDestinationEv+0xce>
  30cc48:	2401      	movs	r4, #1
  30cc4a:	0624      	lsls	r4, r4, #24
  30cc4c:	0e20      	lsrs	r0, r4, #24
  30cc4e:	e7aa      	b.n	30cba6 <_ZN9Character30isProgressingTowardDestinationEv+0x2a>
  30cc50:	00366ff2 	.word	0x00366ff2
  30cc54:	00000dc8 	.word	0x00000dc8
  30cc58:	0000052c 	.word	0x0000052c
  30cc5c:	00000534 	.word	0x00000534
  30cc60:	00001884 	.word	0x00001884
