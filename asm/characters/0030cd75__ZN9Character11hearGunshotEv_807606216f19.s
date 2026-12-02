/* _ZN9Character11hearGunshotEv
 * Character::hearGunshot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46417
 * Address: 0x0030cd75  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46417
 * Status: analysis listing
 */

0030cd74 <_ZN9Character11hearGunshotEv>:
  30cd74:	b570      	push	{r4, r5, r6, lr}
  30cd76:	4d0e      	ldr	r5, [pc, #56]	(30cdb0 <_ZN9Character11hearGunshotEv+0x3c>)
  30cd78:	4b0e      	ldr	r3, [pc, #56]	(30cdb4 <_ZN9Character11hearGunshotEv+0x40>)
  30cd7a:	2100      	movs	r1, #0
  30cd7c:	447d      	add	r5, pc
  30cd7e:	58eb      	ldr	r3, [r5, r3]
  30cd80:	6818      	ldr	r0, [r3, #0]
  30cd82:	f790 fe6d 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  30cd86:	1e04      	subs	r4, r0, #0
  30cd88:	d011      	beq.n	30cdae <_ZN9Character11hearGunshotEv+0x3a>
  30cd8a:	4b0b      	ldr	r3, [pc, #44]	(30cdb8 <_ZN9Character11hearGunshotEv+0x44>)
  30cd8c:	58ee      	ldr	r6, [r5, r3]
  30cd8e:	2524      	movs	r5, #36
  30cd90:	e002      	b.n	30cd98 <_ZN9Character11hearGunshotEv+0x24>
  30cd92:	68e4      	ldr	r4, [r4, #12]
  30cd94:	2c00      	cmp	r4, #0
  30cd96:	d00a      	beq.n	30cdae <_ZN9Character11hearGunshotEv+0x3a>
  30cd98:	5d63      	ldrb	r3, [r4, r5]
  30cd9a:	56f3      	ldrsb	r3, [r6, r3]
  30cd9c:	2b08      	cmp	r3, #8
  30cd9e:	d1f8      	bne.n	30cd92 <_ZN9Character11hearGunshotEv+0x1e>
  30cda0:	1c20      	adds	r0, r4, #0
  30cda2:	2101      	movs	r1, #1
  30cda4:	f7ff fe84 	bl	30cab0 <_ZN9Character15setHeardGunshotEb>
  30cda8:	68e4      	ldr	r4, [r4, #12]
  30cdaa:	2c00      	cmp	r4, #0
  30cdac:	d1f4      	bne.n	30cd98 <_ZN9Character11hearGunshotEv+0x24>
  30cdae:	bd70      	pop	{r4, r5, r6, pc}
  30cdb0:	00366e08 	.word	0x00366e08
  30cdb4:	000021ac 	.word	0x000021ac
  30cdb8:	000005a4 	.word	0x000005a4
