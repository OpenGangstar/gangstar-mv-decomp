/* _ZN6Player16updateLockTargetEv
 * Player::updateLockTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59360
 * Address: 0x0032ab69  Size: 0x15c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59360
 * Status: analysis listing
 */

0032ab68 <_ZN6Player16updateLockTargetEv>:
  32ab68:	b570      	push	{r4, r5, r6, lr}
  32ab6a:	1c04      	adds	r4, r0, #0
  32ab6c:	f757 fc4c 	bl	282408 <_ZN11Application11GetInstanceEv>
  32ab70:	4b50      	ldr	r3, [pc, #320]	(32acb4 <_ZN6Player16updateLockTargetEv+0x14c>)
  32ab72:	5ce3      	ldrb	r3, [r4, r3]
  32ab74:	2b00      	cmp	r3, #0
  32ab76:	d03d      	beq.n	32abf4 <_ZN6Player16updateLockTargetEv+0x8c>
  32ab78:	25ca      	movs	r5, #202
  32ab7a:	00ed      	lsls	r5, r5, #3
  32ab7c:	5960      	ldr	r0, [r4, r5]
  32ab7e:	2800      	cmp	r0, #0
  32ab80:	d005      	beq.n	32ab8e <_ZN6Player16updateLockTargetEv+0x26>
  32ab82:	6802      	ldr	r2, [r0, #0]
  32ab84:	2388      	movs	r3, #136
  32ab86:	58d3      	ldr	r3, [r2, r3]
  32ab88:	4798      	blx	r3
  32ab8a:	2800      	cmp	r0, #0
  32ab8c:	d003      	beq.n	32ab96 <_ZN6Player16updateLockTargetEv+0x2e>
  32ab8e:	1c20      	adds	r0, r4, #0
  32ab90:	f7ff fe7c 	bl	32a88c <_ZN6Player12delockTargetEv>
  32ab94:	bd70      	pop	{r4, r5, r6, pc}
  32ab96:	4b48      	ldr	r3, [pc, #288]	(32acb8 <_ZN6Player16updateLockTargetEv+0x150>)
  32ab98:	5ce3      	ldrb	r3, [r4, r3]
  32ab9a:	2b00      	cmp	r3, #0
  32ab9c:	d159      	bne.n	32ac52 <_ZN6Player16updateLockTargetEv+0xea>
  32ab9e:	6822      	ldr	r2, [r4, #0]
  32aba0:	2388      	movs	r3, #136
  32aba2:	1c20      	adds	r0, r4, #0
  32aba4:	58d3      	ldr	r3, [r2, r3]
  32aba6:	4798      	blx	r3
  32aba8:	2800      	cmp	r0, #0
  32abaa:	d1f3      	bne.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32abac:	4b43      	ldr	r3, [pc, #268]	(32acbc <_ZN6Player16updateLockTargetEv+0x154>)
  32abae:	5ce3      	ldrb	r3, [r4, r3]
  32abb0:	2b00      	cmp	r3, #0
  32abb2:	d1ef      	bne.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32abb4:	25d1      	movs	r5, #209
  32abb6:	00ed      	lsls	r5, r5, #3
  32abb8:	5963      	ldr	r3, [r4, r5]
  32abba:	2b00      	cmp	r3, #0
  32abbc:	d03c      	beq.n	32ac38 <_ZN6Player16updateLockTargetEv+0xd0>
  32abbe:	6823      	ldr	r3, [r4, #0]
  32abc0:	1c20      	adds	r0, r4, #0
  32abc2:	6c9b      	ldr	r3, [r3, #72]
  32abc4:	4798      	blx	r3
  32abc6:	f79a fd13 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  32abca:	2800      	cmp	r0, #0
  32abcc:	d1e2      	bne.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32abce:	6823      	ldr	r3, [r4, #0]
  32abd0:	1c20      	adds	r0, r4, #0
  32abd2:	6c9b      	ldr	r3, [r3, #72]
  32abd4:	4798      	blx	r3
  32abd6:	f79a fca5 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  32abda:	280f      	cmp	r0, #15
  32abdc:	d0da      	beq.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32abde:	1d25      	adds	r5, r4, #4
  32abe0:	1c28      	adds	r0, r5, #0
  32abe2:	f763 fdb5 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  32abe6:	2800      	cmp	r0, #0
  32abe8:	d039      	beq.n	32ac5e <_ZN6Player16updateLockTargetEv+0xf6>
  32abea:	2100      	movs	r1, #0
  32abec:	1c28      	adds	r0, r5, #0
  32abee:	f7ec fe25 	bl	31783c <_ZN9Character3aimEb>
  32abf2:	e7cf      	b.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32abf4:	1d25      	adds	r5, r4, #4
  32abf6:	1c28      	adds	r0, r5, #0
  32abf8:	f7e9 f83e 	bl	313c78 <_ZN9Character19getAttackableTargetEv>
  32abfc:	1e01      	subs	r1, r0, #0
  32abfe:	d055      	beq.n	32acac <_ZN6Player16updateLockTargetEv+0x144>
  32ac00:	23ca      	movs	r3, #202
  32ac02:	00db      	lsls	r3, r3, #3
  32ac04:	58e3      	ldr	r3, [r4, r3]
  32ac06:	4299      	cmp	r1, r3
  32ac08:	d003      	beq.n	32ac12 <_ZN6Player16updateLockTargetEv+0xaa>
  32ac0a:	1c20      	adds	r0, r4, #0
  32ac0c:	2200      	movs	r2, #0
  32ac0e:	f7ff fdfd 	bl	32a80c <_ZN6Player10lockTargetEP11LevelObjectb>
  32ac12:	4b28      	ldr	r3, [pc, #160]	(32acb4 <_ZN6Player16updateLockTargetEv+0x14c>)
  32ac14:	5ce3      	ldrb	r3, [r4, r3]
  32ac16:	2b00      	cmp	r3, #0
  32ac18:	d1ae      	bne.n	32ab78 <_ZN6Player16updateLockTargetEv+0x10>
  32ac1a:	4b27      	ldr	r3, [pc, #156]	(32acb8 <_ZN6Player16updateLockTargetEv+0x150>)
  32ac1c:	5ce3      	ldrb	r3, [r4, r3]
  32ac1e:	2b00      	cmp	r3, #0
  32ac20:	d1aa      	bne.n	32ab78 <_ZN6Player16updateLockTargetEv+0x10>
  32ac22:	6823      	ldr	r3, [r4, #0]
  32ac24:	1c20      	adds	r0, r4, #0
  32ac26:	695b      	ldr	r3, [r3, #20]
  32ac28:	4798      	blx	r3
  32ac2a:	2800      	cmp	r0, #0
  32ac2c:	d01f      	beq.n	32ac6e <_ZN6Player16updateLockTargetEv+0x106>
  32ac2e:	23cf      	movs	r3, #207
  32ac30:	00db      	lsls	r3, r3, #3
  32ac32:	2201      	movs	r2, #1
  32ac34:	54e2      	strb	r2, [r4, r3]
  32ac36:	e7ad      	b.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32ac38:	1d20      	adds	r0, r4, #4
  32ac3a:	f7ee f92d 	bl	318e98 <_ZN9Character10drawWeaponEv>
  32ac3e:	f757 fbe3 	bl	282408 <_ZN11Application11GetInstanceEv>
  32ac42:	4b1f      	ldr	r3, [pc, #124]	(32acc0 <_ZN6Player16updateLockTargetEv+0x158>)
  32ac44:	58c3      	ldr	r3, [r0, r3]
  32ac46:	6a18      	ldr	r0, [r3, #32]
  32ac48:	6803      	ldr	r3, [r0, #0]
  32ac4a:	691b      	ldr	r3, [r3, #16]
  32ac4c:	4798      	blx	r3
  32ac4e:	5160      	str	r0, [r4, r5]
  32ac50:	e7a0      	b.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32ac52:	5960      	ldr	r0, [r4, r5]
  32ac54:	f774 ff64 	bl	29fb20 <_ZN11LevelObject17isVisibleOnScreenEv>
  32ac58:	2800      	cmp	r0, #0
  32ac5a:	d1a0      	bne.n	32ab9e <_ZN6Player16updateLockTargetEv+0x36>
  32ac5c:	e797      	b.n	32ab8e <_ZN6Player16updateLockTargetEv+0x26>
  32ac5e:	6823      	ldr	r3, [r4, #0]
  32ac60:	1c20      	adds	r0, r4, #0
  32ac62:	695b      	ldr	r3, [r3, #20]
  32ac64:	4798      	blx	r3
  32ac66:	2101      	movs	r1, #1
  32ac68:	2800      	cmp	r0, #0
  32ac6a:	d1be      	bne.n	32abea <_ZN6Player16updateLockTargetEv+0x82>
  32ac6c:	e7be      	b.n	32abec <_ZN6Player16updateLockTargetEv+0x84>
  32ac6e:	1c28      	adds	r0, r5, #0
  32ac70:	f763 fd6e 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  32ac74:	2800      	cmp	r0, #0
  32ac76:	d1da      	bne.n	32ac2e <_ZN6Player16updateLockTargetEv+0xc6>
  32ac78:	23d1      	movs	r3, #209
  32ac7a:	00db      	lsls	r3, r3, #3
  32ac7c:	58e3      	ldr	r3, [r4, r3]
  32ac7e:	2b00      	cmp	r3, #0
  32ac80:	d0d5      	beq.n	32ac2e <_ZN6Player16updateLockTargetEv+0xc6>
  32ac82:	6823      	ldr	r3, [r4, #0]
  32ac84:	1c20      	adds	r0, r4, #0
  32ac86:	6c9b      	ldr	r3, [r3, #72]
  32ac88:	4798      	blx	r3
  32ac8a:	f79a fcb1 	bl	2c55f0 <_ZNK6Weapon7isMeleeEv>
  32ac8e:	2800      	cmp	r0, #0
  32ac90:	d1cd      	bne.n	32ac2e <_ZN6Player16updateLockTargetEv+0xc6>
  32ac92:	6823      	ldr	r3, [r4, #0]
  32ac94:	1c20      	adds	r0, r4, #0
  32ac96:	6c9b      	ldr	r3, [r3, #72]
  32ac98:	4798      	blx	r3
  32ac9a:	f79a fc43 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  32ac9e:	280f      	cmp	r0, #15
  32aca0:	d0c5      	beq.n	32ac2e <_ZN6Player16updateLockTargetEv+0xc6>
  32aca2:	1c28      	adds	r0, r5, #0
  32aca4:	2101      	movs	r1, #1
  32aca6:	f7ec fdc9 	bl	31783c <_ZN9Character3aimEb>
  32acaa:	e773      	b.n	32ab94 <_ZN6Player16updateLockTargetEv+0x2c>
  32acac:	1c20      	adds	r0, r4, #0
  32acae:	f7ff fded 	bl	32a88c <_ZN6Player12delockTargetEv>
  32acb2:	e7ae      	b.n	32ac12 <_ZN6Player16updateLockTargetEv+0xaa>
  32acb4:	0000067a 	.word	0x0000067a
  32acb8:	00000679 	.word	0x00000679
  32acbc:	0000066a 	.word	0x0000066a
  32acc0:	000179bc 	.word	0x000179bc
