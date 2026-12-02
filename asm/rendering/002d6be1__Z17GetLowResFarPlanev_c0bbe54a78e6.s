/* _Z17GetLowResFarPlanev
 * GetLowResFarPlane()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54920
 * Address: 0x002d6be1  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GetLowResFarPlane
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54920
 * Status: analysis listing
 */

002d6be0 <_Z17GetLowResFarPlanev>:
  2d6be0:	b570      	push	{r4, r5, r6, lr}
  2d6be2:	4d27      	ldr	r5, [pc, #156]	(2d6c80 <_Z17GetLowResFarPlanev+0xa0>)
  2d6be4:	4b27      	ldr	r3, [pc, #156]	(2d6c84 <_Z17GetLowResFarPlanev+0xa4>)
  2d6be6:	b084      	sub	sp, #16
  2d6be8:	447d      	add	r5, pc
  2d6bea:	58eb      	ldr	r3, [r5, r3]
  2d6bec:	6918      	ldr	r0, [r3, #16]
  2d6bee:	f7a8 e8d0 	blx	27ed90 <_stack+0x1fed90>
  2d6bf2:	4925      	ldr	r1, [pc, #148]	(2d6c88 <_Z17GetLowResFarPlanev+0xa8>)
  2d6bf4:	1c04      	adds	r4, r0, #0
  2d6bf6:	f7a7 eff4 	blx	27ebe0 <_stack+0x1febe0>
  2d6bfa:	2800      	cmp	r0, #0
  2d6bfc:	d033      	beq.n	2d6c66 <_Z17GetLowResFarPlanev+0x86>
  2d6bfe:	4b23      	ldr	r3, [pc, #140]	(2d6c8c <_Z17GetLowResFarPlanev+0xac>)
  2d6c00:	2000      	movs	r0, #0
  2d6c02:	58eb      	ldr	r3, [r5, r3]
  2d6c04:	681d      	ldr	r5, [r3, #0]
  2d6c06:	2d00      	cmp	r5, #0
  2d6c08:	d00d      	beq.n	2d6c26 <_Z17GetLowResFarPlanev+0x46>
  2d6c0a:	682b      	ldr	r3, [r5, #0]
  2d6c0c:	1c28      	adds	r0, r5, #0
  2d6c0e:	6c5b      	ldr	r3, [r3, #68]
  2d6c10:	4798      	blx	r3
  2d6c12:	1d29      	adds	r1, r5, #4
  2d6c14:	2800      	cmp	r0, #0
  2d6c16:	d000      	beq.n	2d6c1a <_Z17GetLowResFarPlanev+0x3a>
  2d6c18:	1c01      	adds	r1, r0, #0
  2d6c1a:	680b      	ldr	r3, [r1, #0]
  2d6c1c:	ae01      	add	r6, sp, #4
  2d6c1e:	1c30      	adds	r0, r6, #0
  2d6c20:	6ddb      	ldr	r3, [r3, #92]
  2d6c22:	4798      	blx	r3
  2d6c24:	68b0      	ldr	r0, [r6, #8]
  2d6c26:	491a      	ldr	r1, [pc, #104]	(2d6c90 <_Z17GetLowResFarPlanev+0xb0>)
  2d6c28:	f7a7 ee3c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d6c2c:	4919      	ldr	r1, [pc, #100]	(2d6c94 <_Z17GetLowResFarPlanev+0xb4>)
  2d6c2e:	f7a8 ea42 	blx	27f0b4 <_stack+0x1ff0b4>
  2d6c32:	1c21      	adds	r1, r4, #0
  2d6c34:	1c05      	adds	r5, r0, #0
  2d6c36:	4814      	ldr	r0, [pc, #80]	(2d6c88 <_Z17GetLowResFarPlanev+0xa8>)
  2d6c38:	f7a7 ee34 	blx	27e8a4 <_stack+0x1fe8a4>
  2d6c3c:	1c01      	adds	r1, r0, #0
  2d6c3e:	1c28      	adds	r0, r5, #0
  2d6c40:	f7a8 eaa4 	blx	27f18c <_stack+0x1ff18c>
  2d6c44:	1c01      	adds	r1, r0, #0
  2d6c46:	1c20      	adds	r0, r4, #0
  2d6c48:	f7a8 e9c8 	blx	27efdc <_stack+0x1fefdc>
  2d6c4c:	1c05      	adds	r5, r0, #0
  2d6c4e:	1c29      	adds	r1, r5, #0
  2d6c50:	1c20      	adds	r0, r4, #0
  2d6c52:	f7a7 edf2 	blx	27e838 <_stack+0x1fe838>
  2d6c56:	2800      	cmp	r0, #0
  2d6c58:	d00a      	beq.n	2d6c70 <_Z17GetLowResFarPlanev+0x90>
  2d6c5a:	1c20      	adds	r0, r4, #0
  2d6c5c:	490a      	ldr	r1, [pc, #40]	(2d6c88 <_Z17GetLowResFarPlanev+0xa8>)
  2d6c5e:	f7a7 efc0 	blx	27ebe0 <_stack+0x1febe0>
  2d6c62:	2800      	cmp	r0, #0
  2d6c64:	d002      	beq.n	2d6c6c <_Z17GetLowResFarPlanev+0x8c>
  2d6c66:	b004      	add	sp, #16
  2d6c68:	1c20      	adds	r0, r4, #0
  2d6c6a:	bd70      	pop	{r4, r5, r6, pc}
  2d6c6c:	4c06      	ldr	r4, [pc, #24]	(2d6c88 <_Z17GetLowResFarPlanev+0xa8>)
  2d6c6e:	e7fa      	b.n	2d6c66 <_Z17GetLowResFarPlanev+0x86>
  2d6c70:	1c2c      	adds	r4, r5, #0
  2d6c72:	1c20      	adds	r0, r4, #0
  2d6c74:	4904      	ldr	r1, [pc, #16]	(2d6c88 <_Z17GetLowResFarPlanev+0xa8>)
  2d6c76:	f7a7 efb4 	blx	27ebe0 <_stack+0x1febe0>
  2d6c7a:	2800      	cmp	r0, #0
  2d6c7c:	d1f3      	bne.n	2d6c66 <_Z17GetLowResFarPlanev+0x86>
  2d6c7e:	e7f5      	b.n	2d6c6c <_Z17GetLowResFarPlanev+0x8c>
  2d6c80:	0039cf9c 	.word	0x0039cf9c
  2d6c84:	00001354 	.word	0x00001354
  2d6c88:	476a6000 	.word	0x476a6000
  2d6c8c:	00002844 	.word	0x00002844
  2d6c90:	447a0000 	.word	0x447a0000
  2d6c94:	457a0000 	.word	0x457a0000
