/* _ZN6Player13toggleInCoverEv
 * Player::toggleInCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49358
 * Address: 0x00327f49  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49358
 * Status: analysis listing
 */

00327f48 <_ZN6Player13toggleInCoverEv>:
  327f48:	b570      	push	{r4, r5, r6, lr}
  327f4a:	492e      	ldr	r1, [pc, #184]	(328004 <_ZN6Player13toggleInCoverEv+0xbc>)
  327f4c:	4b2e      	ldr	r3, [pc, #184]	(328008 <_ZN6Player13toggleInCoverEv+0xc0>)
  327f4e:	b084      	sub	sp, #16
  327f50:	5842      	ldr	r2, [r0, r1]
  327f52:	447b      	add	r3, pc
  327f54:	1c04      	adds	r4, r0, #0
  327f56:	2a01      	cmp	r2, #1
  327f58:	d01c      	beq.n	327f94 <_ZN6Player13toggleInCoverEv+0x4c>
  327f5a:	2a01      	cmp	r2, #1
  327f5c:	dd20      	ble.n	327fa0 <_ZN6Player13toggleInCoverEv+0x58>
  327f5e:	2a02      	cmp	r2, #2
  327f60:	d00b      	beq.n	327f7a <_ZN6Player13toggleInCoverEv+0x32>
  327f62:	2a03      	cmp	r2, #3
  327f64:	d107      	bne.n	327f76 <_ZN6Player13toggleInCoverEv+0x2e>
  327f66:	2304      	movs	r3, #4
  327f68:	5043      	str	r3, [r0, r1]
  327f6a:	4928      	ldr	r1, [pc, #160]	(32800c <_ZN6Player13toggleInCoverEv+0xc4>)
  327f6c:	f7ff fcfc 	bl	327968 <_ZN6Player16setCollisionMaskEi>
  327f70:	1d20      	adds	r0, r4, #4
  327f72:	f7eb fd95 	bl	313aa0 <_ZN9Character10leaveCoverEv>
  327f76:	b004      	add	sp, #16
  327f78:	bd70      	pop	{r4, r5, r6, pc}
  327f7a:	23d2      	movs	r3, #210
  327f7c:	2200      	movs	r2, #0
  327f7e:	00db      	lsls	r3, r3, #3
  327f80:	50c2      	str	r2, [r0, r3]
  327f82:	2303      	movs	r3, #3
  327f84:	5043      	str	r3, [r0, r1]
  327f86:	4922      	ldr	r1, [pc, #136]	(328010 <_ZN6Player13toggleInCoverEv+0xc8>)
  327f88:	f7ff fcee 	bl	327968 <_ZN6Player16setCollisionMaskEi>
  327f8c:	1d20      	adds	r0, r4, #4
  327f8e:	f7e7 fb3f 	bl	30f610 <_ZN9Character9takeCoverEv>
  327f92:	e7f0      	b.n	327f76 <_ZN6Player13toggleInCoverEv+0x2e>
  327f94:	4b1f      	ldr	r3, [pc, #124]	(328014 <_ZN6Player13toggleInCoverEv+0xcc>)
  327f96:	2200      	movs	r2, #0
  327f98:	54c2      	strb	r2, [r0, r3]
  327f9a:	2304      	movs	r3, #4
  327f9c:	5043      	str	r3, [r0, r1]
  327f9e:	e7ea      	b.n	327f76 <_ZN6Player13toggleInCoverEv+0x2e>
  327fa0:	2a00      	cmp	r2, #0
  327fa2:	d1e8      	bne.n	327f76 <_ZN6Player13toggleInCoverEv+0x2e>
  327fa4:	4a1c      	ldr	r2, [pc, #112]	(328018 <_ZN6Player13toggleInCoverEv+0xd0>)
  327fa6:	5882      	ldr	r2, [r0, r2]
  327fa8:	0791      	lsls	r1, r2, #30
  327faa:	d41c      	bmi.n	327fe6 <_ZN6Player13toggleInCoverEv+0x9e>
  327fac:	23b1      	movs	r3, #177
  327fae:	00db      	lsls	r3, r3, #3
  327fb0:	58c1      	ldr	r1, [r0, r3]
  327fb2:	2280      	movs	r2, #128
  327fb4:	23b1      	movs	r3, #177
  327fb6:	03d2      	lsls	r2, r2, #15
  327fb8:	430a      	orrs	r2, r1
  327fba:	00db      	lsls	r3, r3, #3
  327fbc:	50e2      	str	r2, [r4, r3]
  327fbe:	6863      	ldr	r3, [r4, #4]
  327fc0:	1d25      	adds	r5, r4, #4
  327fc2:	1c28      	adds	r0, r5, #0
  327fc4:	69db      	ldr	r3, [r3, #28]
  327fc6:	2100      	movs	r1, #0
  327fc8:	ae01      	add	r6, sp, #4
  327fca:	4798      	blx	r3
  327fcc:	1c30      	adds	r0, r6, #0
  327fce:	1c29      	adds	r1, r5, #0
  327fd0:	f7e4 fa90 	bl	30c4f4 <_ZNK9Character19getCoverDestinationEv>
  327fd4:	221f      	movs	r2, #31
  327fd6:	1c28      	adds	r0, r5, #0
  327fd8:	1c31      	adds	r1, r6, #0
  327fda:	f7e4 fb49 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  327fde:	4b09      	ldr	r3, [pc, #36]	(328004 <_ZN6Player13toggleInCoverEv+0xbc>)
  327fe0:	2201      	movs	r2, #1
  327fe2:	50e2      	str	r2, [r4, r3]
  327fe4:	e7c7      	b.n	327f76 <_ZN6Player13toggleInCoverEv+0x2e>
  327fe6:	25b1      	movs	r5, #177
  327fe8:	00ed      	lsls	r5, r5, #3
  327fea:	5941      	ldr	r1, [r0, r5]
  327fec:	03ca      	lsls	r2, r1, #15
  327fee:	d4e0      	bmi.n	327fb2 <_ZN6Player13toggleInCoverEv+0x6a>
  327ff0:	4a0a      	ldr	r2, [pc, #40]	(32801c <_ZN6Player13toggleInCoverEv+0xd4>)
  327ff2:	589b      	ldr	r3, [r3, r2]
  327ff4:	6818      	ldr	r0, [r3, #0]
  327ff6:	f78d fc1d 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  327ffa:	1c20      	adds	r0, r4, #0
  327ffc:	f7ff fb04 	bl	327608 <_ZN6Player19stopStealingVehicleEv>
  328000:	5961      	ldr	r1, [r4, r5]
  328002:	e7d6      	b.n	327fb2 <_ZN6Player13toggleInCoverEv+0x6a>
  328004:	0000079c 	.word	0x0000079c
  328008:	0034bc32 	.word	0x0034bc32
  32800c:	0000ffff 	.word	0x0000ffff
  328010:	0000fffb 	.word	0x0000fffb
  328014:	00000454 	.word	0x00000454
  328018:	00000464 	.word	0x00000464
  32801c:	000034a4 	.word	0x000034a4
