/* _ZN6Rocket6UpdateEi
 * Rocket::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54953
 * Address: 0x002c4f25  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54953
 * Status: analysis listing
 */

002c4f24 <_ZN6Rocket6UpdateEi>:
  2c4f24:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c4f26:	4657      	mov	r7, sl
  2c4f28:	464e      	mov	r6, r9
  2c4f2a:	4645      	mov	r5, r8
  2c4f2c:	b4e0      	push	{r5, r6, r7}
  2c4f2e:	6ac5      	ldr	r5, [r0, #44]
  2c4f30:	b08c      	sub	sp, #48
  2c4f32:	1c04      	adds	r4, r0, #0
  2c4f34:	4689      	mov	r9, r1
  2c4f36:	2d00      	cmp	r5, #0
  2c4f38:	d020      	beq.n	2c4f7c <_ZN6Rocket6UpdateEi+0x58>
  2c4f3a:	68a8      	ldr	r0, [r5, #8]
  2c4f3c:	493a      	ldr	r1, [pc, #232]	(2c5028 <_ZN6Rocket6UpdateEi+0x104>)
  2c4f3e:	f7ba e926 	blx	27f18c <_stack+0x1ff18c>
  2c4f42:	6ee1      	ldr	r1, [r4, #108]
  2c4f44:	1c07      	adds	r7, r0, #0
  2c4f46:	f7b9 ecae 	blx	27e8a4 <_stack+0x1fe8a4>
  2c4f4a:	6e21      	ldr	r1, [r4, #96]
  2c4f4c:	f7ba e8b2 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4f50:	6e61      	ldr	r1, [r4, #100]
  2c4f52:	f7ba e91c 	blx	27f18c <_stack+0x1ff18c>
  2c4f56:	6f21      	ldr	r1, [r4, #112]
  2c4f58:	f7ba e840 	blx	27efdc <_stack+0x1fefdc>
  2c4f5c:	6823      	ldr	r3, [r4, #0]
  2c4f5e:	4680      	mov	r8, r0
  2c4f60:	4931      	ldr	r1, [pc, #196]	(2c5028 <_ZN6Rocket6UpdateEi+0x104>)
  2c4f62:	6edb      	ldr	r3, [r3, #108]
  2c4f64:	6868      	ldr	r0, [r5, #4]
  2c4f66:	ae09      	add	r6, sp, #36
  2c4f68:	469a      	mov	sl, r3
  2c4f6a:	f7ba e910 	blx	27f18c <_stack+0x1ff18c>
  2c4f6e:	4643      	mov	r3, r8
  2c4f70:	9009      	str	r0, [sp, #36]
  2c4f72:	6077      	str	r7, [r6, #4]
  2c4f74:	60b3      	str	r3, [r6, #8]
  2c4f76:	1c20      	adds	r0, r4, #0
  2c4f78:	1c31      	adds	r1, r6, #0
  2c4f7a:	47d0      	blx	sl
  2c4f7c:	2559      	movs	r5, #89
  2c4f7e:	5d63      	ldrb	r3, [r4, r5]
  2c4f80:	2b00      	cmp	r3, #0
  2c4f82:	d005      	beq.n	2c4f90 <_ZN6Rocket6UpdateEi+0x6c>
  2c4f84:	6d23      	ldr	r3, [r4, #80]
  2c4f86:	6ce2      	ldr	r2, [r4, #76]
  2c4f88:	444b      	add	r3, r9
  2c4f8a:	6523      	str	r3, [r4, #80]
  2c4f8c:	4293      	cmp	r3, r2
  2c4f8e:	da44      	bge.n	2c501a <_ZN6Rocket6UpdateEi+0xf6>
  2c4f90:	6823      	ldr	r3, [r4, #0]
  2c4f92:	ad06      	add	r5, sp, #24
  2c4f94:	1c28      	adds	r0, r5, #0
  2c4f96:	6ddb      	ldr	r3, [r3, #92]
  2c4f98:	1c21      	adds	r1, r4, #0
  2c4f9a:	4798      	blx	r3
  2c4f9c:	6823      	ldr	r3, [r4, #0]
  2c4f9e:	69a6      	ldr	r6, [r4, #24]
  2c4fa0:	68af      	ldr	r7, [r5, #8]
  2c4fa2:	ad03      	add	r5, sp, #12
  2c4fa4:	6ddb      	ldr	r3, [r3, #92]
  2c4fa6:	1c28      	adds	r0, r5, #0
  2c4fa8:	1c21      	adds	r1, r4, #0
  2c4faa:	4798      	blx	r3
  2c4fac:	2300      	movs	r3, #0
  2c4fae:	1c29      	adds	r1, r5, #0
  2c4fb0:	1c30      	adds	r0, r6, #0
  2c4fb2:	4a1e      	ldr	r2, [pc, #120]	(2c502c <_ZN6Rocket6UpdateEi+0x108>)
  2c4fb4:	9300      	str	r3, [sp, #0]
  2c4fb6:	f7e9 fd3d 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  2c4fba:	1c01      	adds	r1, r0, #0
  2c4fbc:	1c38      	adds	r0, r7, #0
  2c4fbe:	f7b9 ef06 	blx	27edcc <_stack+0x1fedcc>
  2c4fc2:	2800      	cmp	r0, #0
  2c4fc4:	d016      	beq.n	2c4ff4 <_ZN6Rocket6UpdateEi+0xd0>
  2c4fc6:	1c20      	adds	r0, r4, #0
  2c4fc8:	2101      	movs	r1, #1
  2c4fca:	f7ff ff53 	bl	2c4e74 <_ZN6Rocket7explodeEb>
  2c4fce:	2358      	movs	r3, #88
  2c4fd0:	5ce2      	ldrb	r2, [r4, r3]
  2c4fd2:	2a00      	cmp	r2, #0
  2c4fd4:	d005      	beq.n	2c4fe2 <_ZN6Rocket6UpdateEi+0xbe>
  2c4fd6:	88a1      	ldrh	r1, [r4, #4]
  2c4fd8:	2210      	movs	r2, #16
  2c4fda:	430a      	orrs	r2, r1
  2c4fdc:	80a2      	strh	r2, [r4, #4]
  2c4fde:	2200      	movs	r2, #0
  2c4fe0:	54e2      	strb	r2, [r4, r3]
  2c4fe2:	69a0      	ldr	r0, [r4, #24]
  2c4fe4:	f7de faf6 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  2c4fe8:	b00c      	add	sp, #48
  2c4fea:	bc1c      	pop	{r2, r3, r4}
  2c4fec:	4690      	mov	r8, r2
  2c4fee:	4699      	mov	r9, r3
  2c4ff0:	46a2      	mov	sl, r4
  2c4ff2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c4ff4:	f7bd fa08 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c4ff8:	4b0d      	ldr	r3, [pc, #52]	(2c5030 <_ZN6Rocket6UpdateEi+0x10c>)
  2c4ffa:	58c3      	ldr	r3, [r0, r3]
  2c4ffc:	6a18      	ldr	r0, [r3, #32]
  2c4ffe:	6803      	ldr	r3, [r0, #0]
  2c5000:	691b      	ldr	r3, [r3, #16]
  2c5002:	4798      	blx	r3
  2c5004:	6d63      	ldr	r3, [r4, #84]
  2c5006:	1ac0      	subs	r0, r0, r3
  2c5008:	6b23      	ldr	r3, [r4, #48]
  2c500a:	6f1b      	ldr	r3, [r3, #112]
  2c500c:	4298      	cmp	r0, r3
  2c500e:	d9de      	bls.n	2c4fce <_ZN6Rocket6UpdateEi+0xaa>
  2c5010:	1c20      	adds	r0, r4, #0
  2c5012:	2100      	movs	r1, #0
  2c5014:	f7ff ff2e 	bl	2c4e74 <_ZN6Rocket7explodeEb>
  2c5018:	e7d9      	b.n	2c4fce <_ZN6Rocket6UpdateEi+0xaa>
  2c501a:	6b60      	ldr	r0, [r4, #52]
  2c501c:	f047 fa98 	bl	30c550 <_ZN9Character16onRocketLaunchedEv>
  2c5020:	2300      	movs	r3, #0
  2c5022:	6523      	str	r3, [r4, #80]
  2c5024:	5563      	strb	r3, [r4, r5]
  2c5026:	e7b3      	b.n	2c4f90 <_ZN6Rocket6UpdateEi+0x6c>
  2c5028:	42c80000 	.word	0x42c80000
  2c502c:	41200000 	.word	0x41200000
  2c5030:	000179bc 	.word	0x000179bc
