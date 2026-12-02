/* _ZN9CarSounds20InterpolateFlatEndedEiiiff
 * CarSounds::InterpolateFlatEnded(int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48059
 * Address: 0x0036ac49  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48059
 * Status: analysis listing
 */

0036ac48 <_ZN9CarSounds20InterpolateFlatEndedEiiiff>:
  36ac48:	b5f0      	push	{r4, r5, r6, r7, lr}
  36ac4a:	4647      	mov	r7, r8
  36ac4c:	b480      	push	{r7}
  36ac4e:	1c1e      	adds	r6, r3, #0
  36ac50:	9c06      	ldr	r4, [sp, #24]
  36ac52:	9b07      	ldr	r3, [sp, #28]
  36ac54:	1c0d      	adds	r5, r1, #0
  36ac56:	1c21      	adds	r1, r4, #0
  36ac58:	1c18      	adds	r0, r3, #0
  36ac5a:	1c17      	adds	r7, r2, #0
  36ac5c:	4698      	mov	r8, r3
  36ac5e:	f713 ec90 	blx	27e580 <_stack+0x1fe580>
  36ac62:	2800      	cmp	r0, #0
  36ac64:	d127      	bne.n	36acb6 <_ZN9CarSounds20InterpolateFlatEndedEiiiff+0x6e>
  36ac66:	1b70      	subs	r0, r6, r5
  36ac68:	f714 e892 	blx	27ed90 <_stack+0x1fed90>
  36ac6c:	1c06      	adds	r6, r0, #0
  36ac6e:	1b78      	subs	r0, r7, r5
  36ac70:	f714 e88e 	blx	27ed90 <_stack+0x1fed90>
  36ac74:	1c01      	adds	r1, r0, #0
  36ac76:	1c30      	adds	r0, r6, #0
  36ac78:	f714 ea1c 	blx	27f0b4 <_stack+0x1ff0b4>
  36ac7c:	4910      	ldr	r1, [pc, #64]	(36acc0 <_ZN9CarSounds20InterpolateFlatEndedEiiiff+0x78>)
  36ac7e:	f714 ea86 	blx	27f18c <_stack+0x1ff18c>
  36ac82:	f713 efba 	blx	27ebf8 <_stack+0x1febf8>
  36ac86:	1c21      	adds	r1, r4, #0
  36ac88:	1c05      	adds	r5, r0, #0
  36ac8a:	4640      	mov	r0, r8
  36ac8c:	f713 ee0a 	blx	27e8a4 <_stack+0x1fe8a4>
  36ac90:	1c06      	adds	r6, r0, #0
  36ac92:	20fe      	movs	r0, #254
  36ac94:	1c29      	adds	r1, r5, #0
  36ac96:	0580      	lsls	r0, r0, #22
  36ac98:	f713 ee04 	blx	27e8a4 <_stack+0x1fe8a4>
  36ac9c:	21fc      	movs	r1, #252
  36ac9e:	0589      	lsls	r1, r1, #22
  36aca0:	f714 ea74 	blx	27f18c <_stack+0x1ff18c>
  36aca4:	1c01      	adds	r1, r0, #0
  36aca6:	1c30      	adds	r0, r6, #0
  36aca8:	f714 ea70 	blx	27f18c <_stack+0x1ff18c>
  36acac:	1c01      	adds	r1, r0, #0
  36acae:	1c20      	adds	r0, r4, #0
  36acb0:	f714 e994 	blx	27efdc <_stack+0x1fefdc>
  36acb4:	1c04      	adds	r4, r0, #0
  36acb6:	1c20      	adds	r0, r4, #0
  36acb8:	bc04      	pop	{r2}
  36acba:	4690      	mov	r8, r2
  36acbc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36acbe:	46c0      	nop			(mov r8, r8)
  36acc0:	40490fdb 	.word	0x40490fdb
