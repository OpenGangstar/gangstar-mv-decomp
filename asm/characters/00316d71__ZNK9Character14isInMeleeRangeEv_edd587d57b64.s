/* _ZNK9Character14isInMeleeRangeEv
 * Character::isInMeleeRange() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50808
 * Address: 0x00316d71  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50808
 * Status: analysis listing
 */

00316d70 <_ZNK9Character14isInMeleeRangeEv>:
  316d70:	b5f0      	push	{r4, r5, r6, r7, lr}
  316d72:	4647      	mov	r7, r8
  316d74:	b480      	push	{r7}
  316d76:	4f31      	ldr	r7, [pc, #196]	(316e3c <_ZNK9Character14isInMeleeRangeEv+0xcc>)
  316d78:	1c04      	adds	r4, r0, #0
  316d7a:	b086      	sub	sp, #24
  316d7c:	59c5      	ldr	r5, [r0, r7]
  316d7e:	2000      	movs	r0, #0
  316d80:	2d00      	cmp	r5, #0
  316d82:	d03f      	beq.n	316e04 <_ZNK9Character14isInMeleeRangeEv+0x94>
  316d84:	6823      	ldr	r3, [r4, #0]
  316d86:	ae03      	add	r6, sp, #12
  316d88:	1c30      	adds	r0, r6, #0
  316d8a:	1c21      	adds	r1, r4, #0
  316d8c:	6ddb      	ldr	r3, [r3, #92]
  316d8e:	4798      	blx	r3
  316d90:	59e1      	ldr	r1, [r4, r7]
  316d92:	4668      	mov	r0, sp
  316d94:	466c      	mov	r4, sp
  316d96:	680b      	ldr	r3, [r1, #0]
  316d98:	6ddb      	ldr	r3, [r3, #92]
  316d9a:	4798      	blx	r3
  316d9c:	9900      	ldr	r1, [sp, #0]
  316d9e:	9803      	ldr	r0, [sp, #12]
  316da0:	f767 ed80 	blx	27e8a4 <_stack+0x1fe8a4>
  316da4:	6861      	ldr	r1, [r4, #4]
  316da6:	1c07      	adds	r7, r0, #0
  316da8:	6870      	ldr	r0, [r6, #4]
  316daa:	f767 ed7c 	blx	27e8a4 <_stack+0x1fe8a4>
  316dae:	68a1      	ldr	r1, [r4, #8]
  316db0:	4680      	mov	r8, r0
  316db2:	68b0      	ldr	r0, [r6, #8]
  316db4:	f767 ed76 	blx	27e8a4 <_stack+0x1fe8a4>
  316db8:	1c39      	adds	r1, r7, #0
  316dba:	1c04      	adds	r4, r0, #0
  316dbc:	1c38      	adds	r0, r7, #0
  316dbe:	f768 e9e6 	blx	27f18c <_stack+0x1ff18c>
  316dc2:	4641      	mov	r1, r8
  316dc4:	1c06      	adds	r6, r0, #0
  316dc6:	4640      	mov	r0, r8
  316dc8:	f768 e9e0 	blx	27f18c <_stack+0x1ff18c>
  316dcc:	1c01      	adds	r1, r0, #0
  316dce:	1c30      	adds	r0, r6, #0
  316dd0:	f768 e904 	blx	27efdc <_stack+0x1fefdc>
  316dd4:	1c21      	adds	r1, r4, #0
  316dd6:	1c06      	adds	r6, r0, #0
  316dd8:	1c20      	adds	r0, r4, #0
  316dda:	f768 e9d8 	blx	27f18c <_stack+0x1ff18c>
  316dde:	1c01      	adds	r1, r0, #0
  316de0:	1c30      	adds	r0, r6, #0
  316de2:	f768 e8fc 	blx	27efdc <_stack+0x1fefdc>
  316de6:	1c06      	adds	r6, r0, #0
  316de8:	1c28      	adds	r0, r5, #0
  316dea:	f786 fd29 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  316dee:	2800      	cmp	r0, #0
  316df0:	d10c      	bne.n	316e0c <_ZNK9Character14isInMeleeRangeEv+0x9c>
  316df2:	1c30      	adds	r0, r6, #0
  316df4:	4912      	ldr	r1, [pc, #72]	(316e40 <_ZNK9Character14isInMeleeRangeEv+0xd0>)
  316df6:	2400      	movs	r4, #0
  316df8:	f767 efe8 	blx	27edcc <_stack+0x1fedcc>
  316dfc:	2800      	cmp	r0, #0
  316dfe:	d11b      	bne.n	316e38 <_ZNK9Character14isInMeleeRangeEv+0xc8>
  316e00:	0624      	lsls	r4, r4, #24
  316e02:	0e20      	lsrs	r0, r4, #24
  316e04:	b006      	add	sp, #24
  316e06:	bc04      	pop	{r2}
  316e08:	4690      	mov	r8, r2
  316e0a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  316e0c:	1c28      	adds	r0, r5, #0
  316e0e:	f777 fc9f 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  316e12:	2800      	cmp	r0, #0
  316e14:	d0ed      	beq.n	316df2 <_ZNK9Character14isInMeleeRangeEv+0x82>
  316e16:	682a      	ldr	r2, [r5, #0]
  316e18:	2386      	movs	r3, #134
  316e1a:	005b      	lsls	r3, r3, #1
  316e1c:	58d3      	ldr	r3, [r2, r3]
  316e1e:	1c28      	adds	r0, r5, #0
  316e20:	4798      	blx	r3
  316e22:	f787 fb6f 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  316e26:	2800      	cmp	r0, #0
  316e28:	d0e3      	beq.n	316df2 <_ZNK9Character14isInMeleeRangeEv+0x82>
  316e2a:	1c30      	adds	r0, r6, #0
  316e2c:	4905      	ldr	r1, [pc, #20]	(316e44 <_ZNK9Character14isInMeleeRangeEv+0xd4>)
  316e2e:	2400      	movs	r4, #0
  316e30:	f767 efcc 	blx	27edcc <_stack+0x1fedcc>
  316e34:	2800      	cmp	r0, #0
  316e36:	d0e3      	beq.n	316e00 <_ZNK9Character14isInMeleeRangeEv+0x90>
  316e38:	2401      	movs	r4, #1
  316e3a:	e7e1      	b.n	316e00 <_ZNK9Character14isInMeleeRangeEv+0x90>
  316e3c:	0000064c 	.word	0x0000064c
  316e40:	47afc800 	.word	0x47afc800
  316e44:	46afc800 	.word	0x46afc800
