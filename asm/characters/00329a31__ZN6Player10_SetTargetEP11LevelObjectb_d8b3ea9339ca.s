/* _ZN6Player10_SetTargetEP11LevelObjectb
 * Player::_SetTarget(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63059
 * Address: 0x00329a31  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63059
 * Status: analysis listing
 */

00329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>:
  329a30:	b570      	push	{r4, r5, r6, lr}
  329a32:	23ca      	movs	r3, #202
  329a34:	00db      	lsls	r3, r3, #3
  329a36:	4c19      	ldr	r4, [pc, #100]	(329a9c <_ZN6Player10_SetTargetEP11LevelObjectb+0x6c>)
  329a38:	1c05      	adds	r5, r0, #0
  329a3a:	58c0      	ldr	r0, [r0, r3]
  329a3c:	447c      	add	r4, pc
  329a3e:	1c0e      	adds	r6, r1, #0
  329a40:	2800      	cmp	r0, #0
  329a42:	d006      	beq.n	329a52 <_ZN6Player10_SetTargetEP11LevelObjectb+0x22>
  329a44:	4b16      	ldr	r3, [pc, #88]	(329aa0 <_ZN6Player10_SetTargetEP11LevelObjectb+0x70>)
  329a46:	58e2      	ldr	r2, [r4, r3]
  329a48:	2324      	movs	r3, #36
  329a4a:	5cc3      	ldrb	r3, [r0, r3]
  329a4c:	56d3      	ldrsb	r3, [r2, r3]
  329a4e:	2b08      	cmp	r3, #8
  329a50:	d018      	beq.n	329a84 <_ZN6Player10_SetTargetEP11LevelObjectb+0x54>
  329a52:	23ca      	movs	r3, #202
  329a54:	00db      	lsls	r3, r3, #3
  329a56:	50ee      	str	r6, [r5, r3]
  329a58:	1c33      	adds	r3, r6, #0
  329a5a:	1e5a      	subs	r2, r3, #1
  329a5c:	4193      	sbcs	r3, r2
  329a5e:	4a11      	ldr	r2, [pc, #68]	(329aa4 <_ZN6Player10_SetTargetEP11LevelObjectb+0x74>)
  329a60:	54ab      	strb	r3, [r5, r2]
  329a62:	2b00      	cmp	r3, #0
  329a64:	d006      	beq.n	329a74 <_ZN6Player10_SetTargetEP11LevelObjectb+0x44>
  329a66:	4b0e      	ldr	r3, [pc, #56]	(329aa0 <_ZN6Player10_SetTargetEP11LevelObjectb+0x70>)
  329a68:	58e2      	ldr	r2, [r4, r3]
  329a6a:	2324      	movs	r3, #36
  329a6c:	5cf3      	ldrb	r3, [r6, r3]
  329a6e:	56d3      	ldrsb	r3, [r2, r3]
  329a70:	2b08      	cmp	r3, #8
  329a72:	d00c      	beq.n	329a8e <_ZN6Player10_SetTargetEP11LevelObjectb+0x5e>
  329a74:	f7f9 fdc6 	bl	323604 <_ZN4Lock11getInstanceEv>
  329a78:	23ca      	movs	r3, #202
  329a7a:	00db      	lsls	r3, r3, #3
  329a7c:	58e9      	ldr	r1, [r5, r3]
  329a7e:	f7f9 fb5d 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  329a82:	bd70      	pop	{r4, r5, r6, pc}
  329a84:	1d2a      	adds	r2, r5, #4
  329a86:	2100      	movs	r1, #0
  329a88:	f7fc fa3c 	bl	325f04 <_ZN3NPC14notifyTargetedEbP9Character>
  329a8c:	e7e1      	b.n	329a52 <_ZN6Player10_SetTargetEP11LevelObjectb+0x22>
  329a8e:	1d2a      	adds	r2, r5, #4
  329a90:	1c30      	adds	r0, r6, #0
  329a92:	2101      	movs	r1, #1
  329a94:	f7fc fa36 	bl	325f04 <_ZN3NPC14notifyTargetedEbP9Character>
  329a98:	e7ec      	b.n	329a74 <_ZN6Player10_SetTargetEP11LevelObjectb+0x44>
  329a9a:	46c0      	nop			(mov r8, r8)
  329a9c:	0034a148 	.word	0x0034a148
  329aa0:	000005a4 	.word	0x000005a4
  329aa4:	0000067a 	.word	0x0000067a
