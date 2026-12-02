/* _ZN9Character11meleeAttackEv
 * Character::meleeAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72180
 * Address: 0x0030dfa1  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72180
 * Status: analysis listing
 */

0030dfa0 <_ZN9Character11meleeAttackEv>:
  30dfa0:	b570      	push	{r4, r5, r6, lr}
  30dfa2:	6802      	ldr	r2, [r0, #0]
  30dfa4:	2388      	movs	r3, #136
  30dfa6:	005b      	lsls	r3, r3, #1
  30dfa8:	58d3      	ldr	r3, [r2, r3]
  30dfaa:	1c04      	adds	r4, r0, #0
  30dfac:	4798      	blx	r3
  30dfae:	2800      	cmp	r0, #0
  30dfb0:	d00b      	beq.n	30dfca <_ZN9Character11meleeAttackEv+0x2a>
  30dfb2:	4b42      	ldr	r3, [pc, #264]	(30e0bc <_ZN9Character11meleeAttackEv+0x11c>)
  30dfb4:	2100      	movs	r1, #0
  30dfb6:	2201      	movs	r2, #1
  30dfb8:	50e1      	str	r1, [r4, r3]
  30dfba:	2387      	movs	r3, #135
  30dfbc:	00db      	lsls	r3, r3, #3
  30dfbe:	4252      	negs	r2, r2
  30dfc0:	50e2      	str	r2, [r4, r3]
  30dfc2:	2386      	movs	r3, #134
  30dfc4:	00db      	lsls	r3, r3, #3
  30dfc6:	54e1      	strb	r1, [r4, r3]
  30dfc8:	bd70      	pop	{r4, r5, r6, pc}
  30dfca:	1c20      	adds	r0, r4, #0
  30dfcc:	f7fe fa50 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30dfd0:	2800      	cmp	r0, #0
  30dfd2:	d149      	bne.n	30e068 <_ZN9Character11meleeAttackEv+0xc8>
  30dfd4:	f774 fa18 	bl	282408 <_ZN11Application11GetInstanceEv>
  30dfd8:	4b39      	ldr	r3, [pc, #228]	(30e0c0 <_ZN9Character11meleeAttackEv+0x120>)
  30dfda:	58c3      	ldr	r3, [r0, r3]
  30dfdc:	6a18      	ldr	r0, [r3, #32]
  30dfde:	6803      	ldr	r3, [r0, #0]
  30dfe0:	691b      	ldr	r3, [r3, #16]
  30dfe2:	4798      	blx	r3
  30dfe4:	23d1      	movs	r3, #209
  30dfe6:	00db      	lsls	r3, r3, #3
  30dfe8:	58e5      	ldr	r5, [r4, r3]
  30dfea:	1c06      	adds	r6, r0, #0
  30dfec:	1b45      	subs	r5, r0, r5
  30dfee:	1c20      	adds	r0, r4, #0
  30dff0:	f7fe fa3e 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30dff4:	2800      	cmp	r0, #0
  30dff6:	d021      	beq.n	30e03c <_ZN9Character11meleeAttackEv+0x9c>
  30dff8:	2387      	movs	r3, #135
  30dffa:	00db      	lsls	r3, r3, #3
  30dffc:	58e3      	ldr	r3, [r4, r3]
  30dffe:	2b00      	cmp	r3, #0
  30e000:	db3b      	blt.n	30e07a <_ZN9Character11meleeAttackEv+0xda>
  30e002:	2200      	movs	r2, #0
  30e004:	23fa      	movs	r3, #250
  30e006:	0fe9      	lsrs	r1, r5, #31
  30e008:	42ab      	cmp	r3, r5
  30e00a:	4151      	adcs	r1, r2
  30e00c:	2386      	movs	r3, #134
  30e00e:	00db      	lsls	r3, r3, #3
  30e010:	54e1      	strb	r1, [r4, r3]
  30e012:	4b2a      	ldr	r3, [pc, #168]	(30e0bc <_ZN9Character11meleeAttackEv+0x11c>)
  30e014:	58e2      	ldr	r2, [r4, r3]
  30e016:	2a00      	cmp	r2, #0
  30e018:	dd23      	ble.n	30e062 <_ZN9Character11meleeAttackEv+0xc2>
  30e01a:	23d1      	movs	r3, #209
  30e01c:	00db      	lsls	r3, r3, #3
  30e01e:	50e6      	str	r6, [r4, r3]
  30e020:	f774 f9f2 	bl	282408 <_ZN11Application11GetInstanceEv>
  30e024:	4b26      	ldr	r3, [pc, #152]	(30e0c0 <_ZN9Character11meleeAttackEv+0x120>)
  30e026:	58c3      	ldr	r3, [r0, r3]
  30e028:	6a18      	ldr	r0, [r3, #32]
  30e02a:	6803      	ldr	r3, [r0, #0]
  30e02c:	691b      	ldr	r3, [r3, #16]
  30e02e:	4798      	blx	r3
  30e030:	4b24      	ldr	r3, [pc, #144]	(30e0c4 <_ZN9Character11meleeAttackEv+0x124>)
  30e032:	50e0      	str	r0, [r4, r3]
  30e034:	1c20      	adds	r0, r4, #0
  30e036:	f7ff fbd9 	bl	30d7ec <_ZN9Character8onCombatEv>
  30e03a:	e7c5      	b.n	30dfc8 <_ZN9Character11meleeAttackEv+0x28>
  30e03c:	f771 e8c4 	blx	27f1c8 <_stack+0x1ff1c8>
  30e040:	2164      	movs	r1, #100
  30e042:	f770 ee76 	blx	27ed30 <_stack+0x1fed30>
  30e046:	2387      	movs	r3, #135
  30e048:	00db      	lsls	r3, r3, #3
  30e04a:	58e3      	ldr	r3, [r4, r3]
  30e04c:	2208      	movs	r2, #8
  30e04e:	2b00      	cmp	r3, #0
  30e050:	dd25      	ble.n	30e09e <_ZN9Character11meleeAttackEv+0xfe>
  30e052:	4291      	cmp	r1, r2
  30e054:	dc01      	bgt.n	30e05a <_ZN9Character11meleeAttackEv+0xba>
  30e056:	2dfa      	cmp	r5, #250
  30e058:	ddd1      	ble.n	30dffe <_ZN9Character11meleeAttackEv+0x5e>
  30e05a:	4a1b      	ldr	r2, [pc, #108]	(30e0c8 <_ZN9Character11meleeAttackEv+0x128>)
  30e05c:	4295      	cmp	r5, r2
  30e05e:	dcce      	bgt.n	30dffe <_ZN9Character11meleeAttackEv+0x5e>
  30e060:	e7b2      	b.n	30dfc8 <_ZN9Character11meleeAttackEv+0x28>
  30e062:	3201      	adds	r2, #1
  30e064:	50e2      	str	r2, [r4, r3]
  30e066:	e7d8      	b.n	30e01a <_ZN9Character11meleeAttackEv+0x7a>
  30e068:	f774 f9ce 	bl	282408 <_ZN11Application11GetInstanceEv>
  30e06c:	4b17      	ldr	r3, [pc, #92]	(30e0cc <_ZN9Character11meleeAttackEv+0x12c>)
  30e06e:	58c0      	ldr	r0, [r0, r3]
  30e070:	f7b3 f85e 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  30e074:	2800      	cmp	r0, #0
  30e076:	d0ad      	beq.n	30dfd4 <_ZN9Character11meleeAttackEv+0x34>
  30e078:	e79b      	b.n	30dfb2 <_ZN9Character11meleeAttackEv+0x12>
  30e07a:	1c25      	adds	r5, r4, #0
  30e07c:	352c      	adds	r5, #44
  30e07e:	1c28      	adds	r0, r5, #0
  30e080:	2167      	movs	r1, #103
  30e082:	f027 fac9 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30e086:	2800      	cmp	r0, #0
  30e088:	d10b      	bne.n	30e0a2 <_ZN9Character11meleeAttackEv+0x102>
  30e08a:	2286      	movs	r2, #134
  30e08c:	2300      	movs	r3, #0
  30e08e:	00d2      	lsls	r2, r2, #3
  30e090:	54a3      	strb	r3, [r4, r2]
  30e092:	2287      	movs	r2, #135
  30e094:	00d2      	lsls	r2, r2, #3
  30e096:	50a3      	str	r3, [r4, r2]
  30e098:	4a08      	ldr	r2, [pc, #32]	(30e0bc <_ZN9Character11meleeAttackEv+0x11c>)
  30e09a:	50a3      	str	r3, [r4, r2]
  30e09c:	e7bd      	b.n	30e01a <_ZN9Character11meleeAttackEv+0x7a>
  30e09e:	2202      	movs	r2, #2
  30e0a0:	e7d7      	b.n	30e052 <_ZN9Character11meleeAttackEv+0xb2>
  30e0a2:	1c28      	adds	r0, r5, #0
  30e0a4:	f026 fd90 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  30e0a8:	2800      	cmp	r0, #0
  30e0aa:	d1ee      	bne.n	30e08a <_ZN9Character11meleeAttackEv+0xea>
  30e0ac:	4a03      	ldr	r2, [pc, #12]	(30e0bc <_ZN9Character11meleeAttackEv+0x11c>)
  30e0ae:	58a3      	ldr	r3, [r4, r2]
  30e0b0:	2b00      	cmp	r3, #0
  30e0b2:	dcb2      	bgt.n	30e01a <_ZN9Character11meleeAttackEv+0x7a>
  30e0b4:	3301      	adds	r3, #1
  30e0b6:	50a3      	str	r3, [r4, r2]
  30e0b8:	e7af      	b.n	30e01a <_ZN9Character11meleeAttackEv+0x7a>
  30e0ba:	46c0      	nop			(mov r8, r8)
  30e0bc:	00000434 	.word	0x00000434
  30e0c0:	000179bc 	.word	0x000179bc
  30e0c4:	00000684 	.word	0x00000684
  30e0c8:	000003e7 	.word	0x000003e7
  30e0cc:	000179e4 	.word	0x000179e4
