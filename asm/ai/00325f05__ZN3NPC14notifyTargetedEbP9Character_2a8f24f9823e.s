/* _ZN3NPC14notifyTargetedEbP9Character
 * NPC::notifyTargeted(bool, Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67963
 * Address: 0x00325f05  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67963
 * Status: analysis listing
 */

00325f04 <_ZN3NPC14notifyTargetedEbP9Character>:
  325f04:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  325f06:	4c1f      	ldr	r4, [pc, #124]	(325f84 <_ZN3NPC14notifyTargetedEbP9Character+0x80>)
  325f08:	1c0d      	adds	r5, r1, #0
  325f0a:	1c07      	adds	r7, r0, #0
  325f0c:	447c      	add	r4, pc
  325f0e:	1c16      	adds	r6, r2, #0
  325f10:	f75c fa7a 	bl	282408 <_ZN11Application11GetInstanceEv>
  325f14:	2d00      	cmp	r5, #0
  325f16:	d103      	bne.n	325f20 <_ZN3NPC14notifyTargetedEbP9Character+0x1c>
  325f18:	2397      	movs	r3, #151
  325f1a:	00db      	lsls	r3, r3, #3
  325f1c:	50fd      	str	r5, [r7, r3]
  325f1e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  325f20:	6832      	ldr	r2, [r6, #0]
  325f22:	239e      	movs	r3, #158
  325f24:	005b      	lsls	r3, r3, #1
  325f26:	58d3      	ldr	r3, [r2, r3]
  325f28:	1c30      	adds	r0, r6, #0
  325f2a:	4798      	blx	r3
  325f2c:	f79f fafa 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  325f30:	f7a1 fcc8 	bl	2c78c4 <_ZN13WeaponManager13isMeleeWeaponEi>
  325f34:	2800      	cmp	r0, #0
  325f36:	d1f2      	bne.n	325f1e <_ZN3NPC14notifyTargetedEbP9Character+0x1a>
  325f38:	4b13      	ldr	r3, [pc, #76]	(325f88 <_ZN3NPC14notifyTargetedEbP9Character+0x84>)
  325f3a:	58e3      	ldr	r3, [r4, r3]
  325f3c:	681a      	ldr	r2, [r3, #0]
  325f3e:	1d13      	adds	r3, r2, #4
  325f40:	1e51      	subs	r1, r2, #1
  325f42:	418a      	sbcs	r2, r1
  325f44:	4252      	negs	r2, r2
  325f46:	4013      	ands	r3, r2
  325f48:	42b3      	cmp	r3, r6
  325f4a:	d00f      	beq.n	325f6c <_ZN3NPC14notifyTargetedEbP9Character+0x68>
  325f4c:	2397      	movs	r3, #151
  325f4e:	00db      	lsls	r3, r3, #3
  325f50:	58fb      	ldr	r3, [r7, r3]
  325f52:	2b00      	cmp	r3, #0
  325f54:	d003      	beq.n	325f5e <_ZN3NPC14notifyTargetedEbP9Character+0x5a>
  325f56:	2397      	movs	r3, #151
  325f58:	00db      	lsls	r3, r3, #3
  325f5a:	50fe      	str	r6, [r7, r3]
  325f5c:	e7df      	b.n	325f1e <_ZN3NPC14notifyTargetedEbP9Character+0x1a>
  325f5e:	683a      	ldr	r2, [r7, #0]
  325f60:	23cc      	movs	r3, #204
  325f62:	1c38      	adds	r0, r7, #0
  325f64:	58d3      	ldr	r3, [r2, r3]
  325f66:	2105      	movs	r1, #5
  325f68:	4798      	blx	r3
  325f6a:	e7f4      	b.n	325f56 <_ZN3NPC14notifyTargetedEbP9Character+0x52>
  325f6c:	1c38      	adds	r0, r7, #0
  325f6e:	f778 fb13 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  325f72:	2800      	cmp	r0, #0
  325f74:	d0ea      	beq.n	325f4c <_ZN3NPC14notifyTargetedEbP9Character+0x48>
  325f76:	f762 fb51 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  325f7a:	2100      	movs	r1, #0
  325f7c:	f7a4 f810 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  325f80:	e7e4      	b.n	325f4c <_ZN3NPC14notifyTargetedEbP9Character+0x48>
  325f82:	46c0      	nop			(mov r8, r8)
  325f84:	0034dc78 	.word	0x0034dc78
  325f88:	00002844 	.word	0x00002844
