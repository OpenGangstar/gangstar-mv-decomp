/* _ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject
 * SpawnPoint::hasCloseNeighbors(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63463
 * Address: 0x0032ccb5  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63463
 * Status: analysis listing
 */

0032ccb4 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject>:
  32ccb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  32ccb6:	465f      	mov	r7, fp
  32ccb8:	4656      	mov	r6, sl
  32ccba:	464d      	mov	r5, r9
  32ccbc:	4644      	mov	r4, r8
  32ccbe:	b4f0      	push	{r4, r5, r6, r7}
  32ccc0:	4d33      	ldr	r5, [pc, #204]	(32cd90 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xdc>)
  32ccc2:	4b34      	ldr	r3, [pc, #208]	(32cd94 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xe0>)
  32ccc4:	b087      	sub	sp, #28
  32ccc6:	447d      	add	r5, pc
  32ccc8:	58eb      	ldr	r3, [r5, r3]
  32ccca:	9100      	str	r1, [sp, #0]
  32cccc:	4680      	mov	r8, r0
  32ccce:	2100      	movs	r1, #0
  32ccd0:	6818      	ldr	r0, [r3, #0]
  32ccd2:	f770 fec5 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  32ccd6:	9a00      	ldr	r2, [sp, #0]
  32ccd8:	1c04      	adds	r4, r0, #0
  32ccda:	2a00      	cmp	r2, #0
  32ccdc:	d004      	beq.n	32cce8 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x34>
  32ccde:	1c10      	adds	r0, r2, #0
  32cce0:	f770 fd48 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  32cce4:	2800      	cmp	r0, #0
  32cce6:	d14c      	bne.n	32cd82 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xce>
  32cce8:	2300      	movs	r3, #0
  32ccea:	9301      	str	r3, [sp, #4]
  32ccec:	2c00      	cmp	r4, #0
  32ccee:	d040      	beq.n	32cd72 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xbe>
  32ccf0:	4b29      	ldr	r3, [pc, #164]	(32cd98 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xe4>)
  32ccf2:	2701      	movs	r7, #1
  32ccf4:	58ee      	ldr	r6, [r5, r3]
  32ccf6:	ab03      	add	r3, sp, #12
  32ccf8:	2524      	movs	r5, #36
  32ccfa:	469a      	mov	sl, r3
  32ccfc:	5d63      	ldrb	r3, [r4, r5]
  32ccfe:	56f3      	ldrsb	r3, [r6, r3]
  32cd00:	2b09      	cmp	r3, #9
  32cd02:	d033      	beq.n	32cd6c <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xb8>
  32cd04:	88a3      	ldrh	r3, [r4, #4]
  32cd06:	423b      	tst	r3, r7
  32cd08:	d030      	beq.n	32cd6c <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xb8>
  32cd0a:	9a01      	ldr	r2, [sp, #4]
  32cd0c:	4294      	cmp	r4, r2
  32cd0e:	d02d      	beq.n	32cd6c <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xb8>
  32cd10:	9b00      	ldr	r3, [sp, #0]
  32cd12:	429c      	cmp	r4, r3
  32cd14:	d02a      	beq.n	32cd6c <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xb8>
  32cd16:	6823      	ldr	r3, [r4, #0]
  32cd18:	4650      	mov	r0, sl
  32cd1a:	1c21      	adds	r1, r4, #0
  32cd1c:	6ddb      	ldr	r3, [r3, #92]
  32cd1e:	4798      	blx	r3
  32cd20:	4642      	mov	r2, r8
  32cd22:	6893      	ldr	r3, [r2, #8]
  32cd24:	6851      	ldr	r1, [r2, #4]
  32cd26:	4652      	mov	r2, sl
  32cd28:	469b      	mov	fp, r3
  32cd2a:	2300      	movs	r3, #0
  32cd2c:	6093      	str	r3, [r2, #8]
  32cd2e:	6810      	ldr	r0, [r2, #0]
  32cd30:	f751 edb8 	blx	27e8a4 <_stack+0x1fe8a4>
  32cd34:	4652      	mov	r2, sl
  32cd36:	4681      	mov	r9, r0
  32cd38:	4659      	mov	r1, fp
  32cd3a:	6850      	ldr	r0, [r2, #4]
  32cd3c:	f751 edb2 	blx	27e8a4 <_stack+0x1fe8a4>
  32cd40:	4649      	mov	r1, r9
  32cd42:	4683      	mov	fp, r0
  32cd44:	4648      	mov	r0, r9
  32cd46:	f752 ea22 	blx	27f18c <_stack+0x1ff18c>
  32cd4a:	4659      	mov	r1, fp
  32cd4c:	4681      	mov	r9, r0
  32cd4e:	4658      	mov	r0, fp
  32cd50:	f752 ea1c 	blx	27f18c <_stack+0x1ff18c>
  32cd54:	1c01      	adds	r1, r0, #0
  32cd56:	4648      	mov	r0, r9
  32cd58:	f752 e940 	blx	27efdc <_stack+0x1fefdc>
  32cd5c:	2100      	movs	r1, #0
  32cd5e:	f752 e93e 	blx	27efdc <_stack+0x1fefdc>
  32cd62:	490e      	ldr	r1, [pc, #56]	(32cd9c <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xe8>)
  32cd64:	f751 ef3c 	blx	27ebe0 <_stack+0x1febe0>
  32cd68:	2800      	cmp	r0, #0
  32cd6a:	d10f      	bne.n	32cd8c <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xd8>
  32cd6c:	68e4      	ldr	r4, [r4, #12]
  32cd6e:	2c00      	cmp	r4, #0
  32cd70:	d1c4      	bne.n	32ccfc <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x48>
  32cd72:	2000      	movs	r0, #0
  32cd74:	b007      	add	sp, #28
  32cd76:	bc3c      	pop	{r2, r3, r4, r5}
  32cd78:	4690      	mov	r8, r2
  32cd7a:	4699      	mov	r9, r3
  32cd7c:	46a2      	mov	sl, r4
  32cd7e:	46ab      	mov	fp, r5
  32cd80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32cd82:	23a0      	movs	r3, #160
  32cd84:	009b      	lsls	r3, r3, #2
  32cd86:	58e3      	ldr	r3, [r4, r3]
  32cd88:	9301      	str	r3, [sp, #4]
  32cd8a:	e7af      	b.n	32ccec <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0x38>
  32cd8c:	2001      	movs	r0, #1
  32cd8e:	e7f1      	b.n	32cd74 <_ZNK10SpawnPoint17hasCloseNeighborsEPK11LevelObject+0xc0>
  32cd90:	00346ebe 	.word	0x00346ebe
  32cd94:	000021ac 	.word	0x000021ac
  32cd98:	000005a4 	.word	0x000005a4
  32cd9c:	48742400 	.word	0x48742400
