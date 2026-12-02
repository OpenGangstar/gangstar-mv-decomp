/* _ZN9Character31setDestinationFromAIDestinationEP11LevelObject
 * Character::setDestinationFromAIDestination(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67948
 * Address: 0x0030dd8d  Size: 0x124
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67948
 * Status: analysis listing
 */

0030dd8c <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject>:
  30dd8c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30dd8e:	1c05      	adds	r5, r0, #0
  30dd90:	b087      	sub	sp, #28
  30dd92:	1c08      	adds	r0, r1, #0
  30dd94:	1c0c      	adds	r4, r1, #0
  30dd96:	f78f fced 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  30dd9a:	2800      	cmp	r0, #0
  30dd9c:	d034      	beq.n	30de08 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x7c>
  30dd9e:	6923      	ldr	r3, [r4, #16]
  30dda0:	2b00      	cmp	r3, #0
  30dda2:	d039      	beq.n	30de18 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x8c>
  30dda4:	1c20      	adds	r0, r4, #0
  30dda6:	f78f fce5 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  30ddaa:	2800      	cmp	r0, #0
  30ddac:	d03c      	beq.n	30de28 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x9c>
  30ddae:	26ce      	movs	r6, #206
  30ddb0:	00f6      	lsls	r6, r6, #3
  30ddb2:	59ab      	ldr	r3, [r5, r6]
  30ddb4:	2201      	movs	r2, #1
  30ddb6:	2b01      	cmp	r3, #1
  30ddb8:	d04f      	beq.n	30de5a <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xce>
  30ddba:	2b02      	cmp	r3, #2
  30ddbc:	d04c      	beq.n	30de58 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xcc>
  30ddbe:	1c28      	adds	r0, r5, #0
  30ddc0:	f7fe fb56 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  30ddc4:	2800      	cmp	r0, #0
  30ddc6:	d10f      	bne.n	30dde8 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x5c>
  30ddc8:	27a0      	movs	r7, #160
  30ddca:	00bf      	lsls	r7, r7, #2
  30ddcc:	59e3      	ldr	r3, [r4, r7]
  30ddce:	2b00      	cmp	r3, #0
  30ddd0:	d00a      	beq.n	30dde8 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x5c>
  30ddd2:	f7b5 fc93 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  30ddd6:	59e2      	ldr	r2, [r4, r7]
  30ddd8:	23b3      	movs	r3, #179
  30ddda:	00db      	lsls	r3, r3, #3
  30dddc:	58e9      	ldr	r1, [r5, r3]
  30ddde:	58d2      	ldr	r2, [r2, r3]
  30dde0:	f013 ffd2 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  30dde4:	2800      	cmp	r0, #0
  30dde6:	d135      	bne.n	30de54 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xc8>
  30dde8:	6822      	ldr	r2, [r4, #0]
  30ddea:	23ec      	movs	r3, #236
  30ddec:	1c20      	adds	r0, r4, #0
  30ddee:	58d3      	ldr	r3, [r2, r3]
  30ddf0:	1c29      	adds	r1, r5, #0
  30ddf2:	4798      	blx	r3
  30ddf4:	23ce      	movs	r3, #206
  30ddf6:	00db      	lsls	r3, r3, #3
  30ddf8:	1c02      	adds	r2, r0, #0
  30ddfa:	50e8      	str	r0, [r5, r3]
  30ddfc:	2800      	cmp	r0, #0
  30ddfe:	d12c      	bne.n	30de5a <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xce>
  30de00:	238a      	movs	r3, #138
  30de02:	00db      	lsls	r3, r3, #3
  30de04:	54ea      	strb	r2, [r5, r3]
  30de06:	e023      	b.n	30de50 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xc4>
  30de08:	1c20      	adds	r0, r4, #0
  30de0a:	f78f fd19 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  30de0e:	2800      	cmp	r0, #0
  30de10:	d0c8      	beq.n	30dda4 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x18>
  30de12:	6923      	ldr	r3, [r4, #16]
  30de14:	2b00      	cmp	r3, #0
  30de16:	d1c5      	bne.n	30dda4 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x18>
  30de18:	228a      	movs	r2, #138
  30de1a:	00d2      	lsls	r2, r2, #3
  30de1c:	54ab      	strb	r3, [r5, r2]
  30de1e:	1c20      	adds	r0, r4, #0
  30de20:	f78f fca8 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  30de24:	2800      	cmp	r0, #0
  30de26:	d1c2      	bne.n	30ddae <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x22>
  30de28:	6823      	ldr	r3, [r4, #0]
  30de2a:	4668      	mov	r0, sp
  30de2c:	1c21      	adds	r1, r4, #0
  30de2e:	6ddb      	ldr	r3, [r3, #92]
  30de30:	4798      	blx	r3
  30de32:	9a00      	ldr	r2, [sp, #0]
  30de34:	4b1b      	ldr	r3, [pc, #108]	(30dea4 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x118>)
  30de36:	466e      	mov	r6, sp
  30de38:	50ea      	str	r2, [r5, r3]
  30de3a:	6872      	ldr	r2, [r6, #4]
  30de3c:	23a3      	movs	r3, #163
  30de3e:	00db      	lsls	r3, r3, #3
  30de40:	50ea      	str	r2, [r5, r3]
  30de42:	68b2      	ldr	r2, [r6, #8]
  30de44:	4b18      	ldr	r3, [pc, #96]	(30dea8 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x11c>)
  30de46:	50ea      	str	r2, [r5, r3]
  30de48:	238a      	movs	r3, #138
  30de4a:	00db      	lsls	r3, r3, #3
  30de4c:	2201      	movs	r2, #1
  30de4e:	54ea      	strb	r2, [r5, r3]
  30de50:	b007      	add	sp, #28
  30de52:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30de54:	2302      	movs	r3, #2
  30de56:	51ab      	str	r3, [r5, r6]
  30de58:	2202      	movs	r2, #2
  30de5a:	ae03      	add	r6, sp, #12
  30de5c:	1c30      	adds	r0, r6, #0
  30de5e:	1c21      	adds	r1, r4, #0
  30de60:	f038 feda 	bl	346c18 <_ZNK7Vehicle15getDoorPositionEi>
  30de64:	4b0f      	ldr	r3, [pc, #60]	(30dea4 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x118>)
  30de66:	9803      	ldr	r0, [sp, #12]
  30de68:	6874      	ldr	r4, [r6, #4]
  30de6a:	68b6      	ldr	r6, [r6, #8]
  30de6c:	50e8      	str	r0, [r5, r3]
  30de6e:	23a3      	movs	r3, #163
  30de70:	00db      	lsls	r3, r3, #3
  30de72:	50ec      	str	r4, [r5, r3]
  30de74:	4b0c      	ldr	r3, [pc, #48]	(30dea8 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x11c>)
  30de76:	490d      	ldr	r1, [pc, #52]	(30deac <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x120>)
  30de78:	50ee      	str	r6, [r5, r3]
  30de7a:	f770 eb82 	blx	27e580 <_stack+0x1fe580>
  30de7e:	2800      	cmp	r0, #0
  30de80:	d0e2      	beq.n	30de48 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xbc>
  30de82:	1c20      	adds	r0, r4, #0
  30de84:	4909      	ldr	r1, [pc, #36]	(30deac <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x120>)
  30de86:	f770 eb7c 	blx	27e580 <_stack+0x1fe580>
  30de8a:	2800      	cmp	r0, #0
  30de8c:	d0dc      	beq.n	30de48 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xbc>
  30de8e:	1c30      	adds	r0, r6, #0
  30de90:	4906      	ldr	r1, [pc, #24]	(30deac <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0x120>)
  30de92:	f770 eb76 	blx	27e580 <_stack+0x1fe580>
  30de96:	2800      	cmp	r0, #0
  30de98:	d0d6      	beq.n	30de48 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xbc>
  30de9a:	238a      	movs	r3, #138
  30de9c:	00db      	lsls	r3, r3, #3
  30de9e:	2200      	movs	r2, #0
  30dea0:	54ea      	strb	r2, [r5, r3]
  30dea2:	e7d5      	b.n	30de50 <_ZN9Character31setDestinationFromAIDestinationEP11LevelObject+0xc4>
  30dea4:	00000514 	.word	0x00000514
  30dea8:	0000051c 	.word	0x0000051c
  30deac:	bf800000 	.word	0xbf800000
