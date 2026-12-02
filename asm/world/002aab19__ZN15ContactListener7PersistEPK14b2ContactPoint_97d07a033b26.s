/* _ZN15ContactListener7PersistEPK14b2ContactPoint
 * ContactListener::Persist(b2ContactPoint const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52201
 * Address: 0x002aab19  Size: 0x17e4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52201
 * Status: analysis listing
 */

002aab18 <_ZN15ContactListener7PersistEPK14b2ContactPoint>:
  2aab18:	b5f0      	push	{r4, r5, r6, r7, lr}
  2aab1a:	465f      	mov	r7, fp
  2aab1c:	4656      	mov	r6, sl
  2aab1e:	464d      	mov	r5, r9
  2aab20:	4644      	mov	r4, r8
  2aab22:	b4f0      	push	{r4, r5, r6, r7}
  2aab24:	680b      	ldr	r3, [r1, #0]
  2aab26:	4ce8      	ldr	r4, [pc, #928]	(2aaec8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3b0>)
  2aab28:	1c0d      	adds	r5, r1, #0
  2aab2a:	68d9      	ldr	r1, [r3, #12]
  2aab2c:	2290      	movs	r2, #144
  2aab2e:	44a5      	add	sp, r4
  2aab30:	588e      	ldr	r6, [r1, r2]
  2aab32:	4ce6      	ldr	r4, [pc, #920]	(2aaecc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3b4>)
  2aab34:	447c      	add	r4, pc
  2aab36:	2e00      	cmp	r6, #0
  2aab38:	d100      	bne.n	2aab3c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x24>
  2aab3a:	e288      	b.n	2ab04e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x536>
  2aab3c:	686a      	ldr	r2, [r5, #4]
  2aab3e:	6831      	ldr	r1, [r6, #0]
  2aab40:	68d0      	ldr	r0, [r2, #12]
  2aab42:	468a      	mov	sl, r1
  2aab44:	2190      	movs	r1, #144
  2aab46:	5847      	ldr	r7, [r0, r1]
  2aab48:	2f00      	cmp	r7, #0
  2aab4a:	d100      	bne.n	2aab4e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x36>
  2aab4c:	e288      	b.n	2ab060 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x548>
  2aab4e:	6839      	ldr	r1, [r7, #0]
  2aab50:	4688      	mov	r8, r1
  2aab52:	2028      	movs	r0, #40
  2aab54:	5c19      	ldrb	r1, [r3, r0]
  2aab56:	4681      	mov	r9, r0
  2aab58:	2900      	cmp	r1, #0
  2aab5a:	d003      	beq.n	2aab64 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4c>
  2aab5c:	685b      	ldr	r3, [r3, #4]
  2aab5e:	2b00      	cmp	r3, #0
  2aab60:	d100      	bne.n	2aab64 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4c>
  2aab62:	e234      	b.n	2aafce <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4b6>
  2aab64:	2328      	movs	r3, #40
  2aab66:	4699      	mov	r9, r3
  2aab68:	5cd3      	ldrb	r3, [r2, r3]
  2aab6a:	2b00      	cmp	r3, #0
  2aab6c:	d000      	beq.n	2aab70 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x58>
  2aab6e:	e20e      	b.n	2aaf8e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x476>
  2aab70:	4640      	mov	r0, r8
  2aab72:	2800      	cmp	r0, #0
  2aab74:	d100      	bne.n	2aab78 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x60>
  2aab76:	e231      	b.n	2aafdc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4c4>
  2aab78:	4bd5      	ldr	r3, [pc, #852]	(2aaed0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3b8>)
  2aab7a:	2224      	movs	r2, #36
  2aab7c:	4640      	mov	r0, r8
  2aab7e:	58e1      	ldr	r1, [r4, r3]
  2aab80:	5c82      	ldrb	r2, [r0, r2]
  2aab82:	568a      	ldrsb	r2, [r1, r2]
  2aab84:	2a1a      	cmp	r2, #26
  2aab86:	d100      	bne.n	2aab8a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x72>
  2aab88:	e228      	b.n	2aafdc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4c4>
  2aab8a:	4651      	mov	r1, sl
  2aab8c:	2900      	cmp	r1, #0
  2aab8e:	d000      	beq.n	2aab92 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x7a>
  2aab90:	e22f      	b.n	2aaff2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4da>
  2aab92:	4641      	mov	r1, r8
  2aab94:	2900      	cmp	r1, #0
  2aab96:	d005      	beq.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2aab98:	4640      	mov	r0, r8
  2aab9a:	f7f2 fe51 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2aab9e:	2800      	cmp	r0, #0
  2aaba0:	d000      	beq.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2aaba2:	e28d      	b.n	2ab0c0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5a8>
  2aaba4:	f05e f8f0 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2aaba8:	f05c f8d6 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2aabac:	2800      	cmp	r0, #0
  2aabae:	d000      	beq.n	2aabb2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x9a>
  2aabb0:	e1a6      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aabb2:	2e00      	cmp	r6, #0
  2aabb4:	d100      	bne.n	2aabb8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xa0>
  2aabb6:	e1a3      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aabb8:	6830      	ldr	r0, [r6, #0]
  2aabba:	2f00      	cmp	r7, #0
  2aabbc:	d100      	bne.n	2aabc0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xa8>
  2aabbe:	e19f      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aabc0:	2800      	cmp	r0, #0
  2aabc2:	d100      	bne.n	2aabc6 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xae>
  2aabc4:	e19c      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aabc6:	683b      	ldr	r3, [r7, #0]
  2aabc8:	2b00      	cmp	r3, #0
  2aabca:	d100      	bne.n	2aabce <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb6>
  2aabcc:	e198      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aabce:	6829      	ldr	r1, [r5, #0]
  2aabd0:	686a      	ldr	r2, [r5, #4]
  2aabd2:	69eb      	ldr	r3, [r5, #28]
  2aabd4:	910b      	str	r1, [sp, #44]
  2aabd6:	69a9      	ldr	r1, [r5, #24]
  2aabd8:	9209      	str	r2, [sp, #36]
  2aabda:	9308      	str	r3, [sp, #32]
  2aabdc:	910a      	str	r1, [sp, #40]
  2aabde:	f7f2 fe2f 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2aabe2:	2800      	cmp	r0, #0
  2aabe4:	d001      	beq.n	2aabea <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xd2>
  2aabe6:	f000 fff7 	bl	2abbd8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10c0>
  2aabea:	6838      	ldr	r0, [r7, #0]
  2aabec:	f7f2 fe28 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2aabf0:	2800      	cmp	r0, #0
  2aabf2:	d100      	bne.n	2aabf6 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xde>
  2aabf4:	e184      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aabf6:	6838      	ldr	r0, [r7, #0]
  2aabf8:	f061 fc3a 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2aabfc:	2800      	cmp	r0, #0
  2aabfe:	d100      	bne.n	2aac02 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xea>
  2aac00:	e17e      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac02:	6830      	ldr	r0, [r6, #0]
  2aac04:	f7f2 fdb6 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aac08:	2800      	cmp	r0, #0
  2aac0a:	d100      	bne.n	2aac0e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xf6>
  2aac0c:	e178      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac0e:	6833      	ldr	r3, [r6, #0]
  2aac10:	683f      	ldr	r7, [r7, #0]
  2aac12:	4699      	mov	r9, r3
  2aac14:	9b0b      	ldr	r3, [sp, #44]
  2aac16:	46bb      	mov	fp, r7
  2aac18:	2b00      	cmp	r3, #0
  2aac1a:	d100      	bne.n	2aac1e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x106>
  2aac1c:	e170      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac1e:	685b      	ldr	r3, [r3, #4]
  2aac20:	2b00      	cmp	r3, #0
  2aac22:	d000      	beq.n	2aac26 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10e>
  2aac24:	e16c      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac26:	23d1      	movs	r3, #209
  2aac28:	009b      	lsls	r3, r3, #2
  2aac2a:	4648      	mov	r0, r9
  2aac2c:	58c3      	ldr	r3, [r0, r3]
  2aac2e:	2b00      	cmp	r3, #0
  2aac30:	d100      	bne.n	2aac34 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x11c>
  2aac32:	e165      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac34:	23a0      	movs	r3, #160
  2aac36:	009b      	lsls	r3, r3, #2
  2aac38:	58c3      	ldr	r3, [r0, r3]
  2aac3a:	2b00      	cmp	r3, #0
  2aac3c:	d000      	beq.n	2aac40 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x128>
  2aac3e:	e15f      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac40:	f09c fe88 	bl	347954 <_ZNK7Vehicle9isInWaterEv>
  2aac44:	2800      	cmp	r0, #0
  2aac46:	d000      	beq.n	2aac4a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x132>
  2aac48:	e15a      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac4a:	4ba2      	ldr	r3, [pc, #648]	(2aaed4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3bc>)
  2aac4c:	4659      	mov	r1, fp
  2aac4e:	5ccb      	ldrb	r3, [r1, r3]
  2aac50:	2b00      	cmp	r3, #0
  2aac52:	d000      	beq.n	2aac56 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x13e>
  2aac54:	e154      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac56:	4ba0      	ldr	r3, [pc, #640]	(2aaed8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3c0>)
  2aac58:	5ccb      	ldrb	r3, [r1, r3]
  2aac5a:	2b00      	cmp	r3, #0
  2aac5c:	d000      	beq.n	2aac60 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x148>
  2aac5e:	e14f      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac60:	680a      	ldr	r2, [r1, #0]
  2aac62:	2388      	movs	r3, #136
  2aac64:	005b      	lsls	r3, r3, #1
  2aac66:	58d3      	ldr	r3, [r2, r3]
  2aac68:	4658      	mov	r0, fp
  2aac6a:	4798      	blx	r3
  2aac6c:	2800      	cmp	r0, #0
  2aac6e:	d000      	beq.n	2aac72 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x15a>
  2aac70:	e146      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac72:	4b9a      	ldr	r3, [pc, #616]	(2aaedc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3c4>)
  2aac74:	465a      	mov	r2, fp
  2aac76:	5cd3      	ldrb	r3, [r2, r3]
  2aac78:	2b00      	cmp	r3, #0
  2aac7a:	d000      	beq.n	2aac7e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x166>
  2aac7c:	e140      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac7e:	4b98      	ldr	r3, [pc, #608]	(2aaee0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3c8>)
  2aac80:	58d3      	ldr	r3, [r2, r3]
  2aac82:	07d8      	lsls	r0, r3, #31
  2aac84:	d400      	bmi.n	2aac88 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170>
  2aac86:	e13b      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aac88:	4669      	mov	r1, sp
  2aac8a:	31f0      	adds	r1, #240
  2aac8c:	9109      	str	r1, [sp, #36]
  2aac8e:	6813      	ldr	r3, [r2, #0]
  2aac90:	1c08      	adds	r0, r1, #0
  2aac92:	4659      	mov	r1, fp
  2aac94:	6e9b      	ldr	r3, [r3, #104]
  2aac96:	4798      	blx	r3
  2aac98:	9809      	ldr	r0, [sp, #36]
  2aac9a:	f7e5 f8ed 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2aac9e:	9b08      	ldr	r3, [sp, #32]
  2aaca0:	9a0a      	ldr	r2, [sp, #40]
  2aaca2:	af39      	add	r7, sp, #228
  2aaca4:	2000      	movs	r0, #0
  2aaca6:	607b      	str	r3, [r7, #4]
  2aaca8:	60b8      	str	r0, [r7, #8]
  2aacaa:	1c38      	adds	r0, r7, #0
  2aacac:	9239      	str	r2, [sp, #228]
  2aacae:	f7e5 f8e3 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2aacb2:	9939      	ldr	r1, [sp, #228]
  2aacb4:	983c      	ldr	r0, [sp, #240]
  2aacb6:	f7d4 ea6a 	blx	27f18c <_stack+0x1ff18c>
  2aacba:	9909      	ldr	r1, [sp, #36]
  2aacbc:	900b      	str	r0, [sp, #44]
  2aacbe:	6848      	ldr	r0, [r1, #4]
  2aacc0:	6879      	ldr	r1, [r7, #4]
  2aacc2:	f7d4 ea64 	blx	27f18c <_stack+0x1ff18c>
  2aacc6:	1c01      	adds	r1, r0, #0
  2aacc8:	980b      	ldr	r0, [sp, #44]
  2aacca:	f7d4 e988 	blx	27efdc <_stack+0x1fefdc>
  2aacce:	9a09      	ldr	r2, [sp, #36]
  2aacd0:	900b      	str	r0, [sp, #44]
  2aacd2:	68b9      	ldr	r1, [r7, #8]
  2aacd4:	6890      	ldr	r0, [r2, #8]
  2aacd6:	f7d4 ea5a 	blx	27f18c <_stack+0x1ff18c>
  2aacda:	1c01      	adds	r1, r0, #0
  2aacdc:	980b      	ldr	r0, [sp, #44]
  2aacde:	f7d4 e97e 	blx	27efdc <_stack+0x1fefdc>
  2aace2:	4980      	ldr	r1, [pc, #512]	(2aaee4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3cc>)
  2aace4:	f7d4 e872 	blx	27edcc <_stack+0x1fedcc>
  2aace8:	2800      	cmp	r0, #0
  2aacea:	d100      	bne.n	2aacee <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1d6>
  2aacec:	e108      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aacee:	4b7e      	ldr	r3, [pc, #504]	(2aaee8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3d0>)
  2aacf0:	4668      	mov	r0, sp
  2aacf2:	30d8      	adds	r0, #216
  2aacf4:	58e7      	ldr	r7, [r4, r3]
  2aacf6:	9009      	str	r0, [sp, #36]
  2aacf8:	683b      	ldr	r3, [r7, #0]
  2aacfa:	1d19      	adds	r1, r3, #4
  2aacfc:	685b      	ldr	r3, [r3, #4]
  2aacfe:	6ddb      	ldr	r3, [r3, #92]
  2aad00:	4798      	blx	r3
  2aad02:	4b7a      	ldr	r3, [pc, #488]	(2aaeec <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3d4>)
  2aad04:	9836      	ldr	r0, [sp, #216]
  2aad06:	58e3      	ldr	r3, [r4, r3]
  2aad08:	6819      	ldr	r1, [r3, #0]
  2aad0a:	930f      	str	r3, [sp, #60]
  2aad0c:	9107      	str	r1, [sp, #28]
  2aad0e:	2100      	movs	r1, #0
  2aad10:	f7d4 e964 	blx	27efdc <_stack+0x1fefdc>
  2aad14:	9a09      	ldr	r2, [sp, #36]
  2aad16:	900c      	str	r0, [sp, #48]
  2aad18:	2100      	movs	r1, #0
  2aad1a:	6850      	ldr	r0, [r2, #4]
  2aad1c:	f7d4 e95e 	blx	27efdc <_stack+0x1fefdc>
  2aad20:	9b09      	ldr	r3, [sp, #36]
  2aad22:	900d      	str	r0, [sp, #52]
  2aad24:	9807      	ldr	r0, [sp, #28]
  2aad26:	6899      	ldr	r1, [r3, #8]
  2aad28:	f7d4 e958 	blx	27efdc <_stack+0x1fefdc>
  2aad2c:	683b      	ldr	r3, [r7, #0]
  2aad2e:	900b      	str	r0, [sp, #44]
  2aad30:	4668      	mov	r0, sp
  2aad32:	30cc      	adds	r0, #204
  2aad34:	9009      	str	r0, [sp, #36]
  2aad36:	1d19      	adds	r1, r3, #4
  2aad38:	685b      	ldr	r3, [r3, #4]
  2aad3a:	6e9b      	ldr	r3, [r3, #104]
  2aad3c:	4798      	blx	r3
  2aad3e:	9833      	ldr	r0, [sp, #204]
  2aad40:	496b      	ldr	r1, [pc, #428]	(2aaef0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3d8>)
  2aad42:	f7d4 ea24 	blx	27f18c <_stack+0x1ff18c>
  2aad46:	1c01      	adds	r1, r0, #0
  2aad48:	980c      	ldr	r0, [sp, #48]
  2aad4a:	f7d3 edac 	blx	27e8a4 <_stack+0x1fe8a4>
  2aad4e:	9909      	ldr	r1, [sp, #36]
  2aad50:	9010      	str	r0, [sp, #64]
  2aad52:	6848      	ldr	r0, [r1, #4]
  2aad54:	4966      	ldr	r1, [pc, #408]	(2aaef0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3d8>)
  2aad56:	f7d4 ea1a 	blx	27f18c <_stack+0x1ff18c>
  2aad5a:	1c01      	adds	r1, r0, #0
  2aad5c:	980d      	ldr	r0, [sp, #52]
  2aad5e:	f7d3 eda2 	blx	27e8a4 <_stack+0x1fe8a4>
  2aad62:	9a09      	ldr	r2, [sp, #36]
  2aad64:	9011      	str	r0, [sp, #68]
  2aad66:	4962      	ldr	r1, [pc, #392]	(2aaef0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3d8>)
  2aad68:	6890      	ldr	r0, [r2, #8]
  2aad6a:	f7d4 ea10 	blx	27f18c <_stack+0x1ff18c>
  2aad6e:	1c01      	adds	r1, r0, #0
  2aad70:	980b      	ldr	r0, [sp, #44]
  2aad72:	f7d3 ed98 	blx	27e8a4 <_stack+0x1fe8a4>
  2aad76:	683b      	ldr	r3, [r7, #0]
  2aad78:	9012      	str	r0, [sp, #72]
  2aad7a:	4668      	mov	r0, sp
  2aad7c:	30c0      	adds	r0, #192
  2aad7e:	900b      	str	r0, [sp, #44]
  2aad80:	1d19      	adds	r1, r3, #4
  2aad82:	685b      	ldr	r3, [r3, #4]
  2aad84:	6e9b      	ldr	r3, [r3, #104]
  2aad86:	4798      	blx	r3
  2aad88:	4b5a      	ldr	r3, [pc, #360]	(2aaef4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3dc>)
  2aad8a:	9930      	ldr	r1, [sp, #192]
  2aad8c:	58e3      	ldr	r3, [r4, r3]
  2aad8e:	681b      	ldr	r3, [r3, #0]
  2aad90:	1c18      	adds	r0, r3, #0
  2aad92:	9309      	str	r3, [sp, #36]
  2aad94:	f7d4 e9fa 	blx	27f18c <_stack+0x1ff18c>
  2aad98:	1c01      	adds	r1, r0, #0
  2aad9a:	9810      	ldr	r0, [sp, #64]
  2aad9c:	f7d4 e91e 	blx	27efdc <_stack+0x1fefdc>
  2aada0:	9a0b      	ldr	r2, [sp, #44]
  2aada2:	900c      	str	r0, [sp, #48]
  2aada4:	9809      	ldr	r0, [sp, #36]
  2aada6:	6851      	ldr	r1, [r2, #4]
  2aada8:	f7d4 e9f0 	blx	27f18c <_stack+0x1ff18c>
  2aadac:	1c01      	adds	r1, r0, #0
  2aadae:	9811      	ldr	r0, [sp, #68]
  2aadb0:	f7d4 e914 	blx	27efdc <_stack+0x1fefdc>
  2aadb4:	9b0b      	ldr	r3, [sp, #44]
  2aadb6:	900d      	str	r0, [sp, #52]
  2aadb8:	9809      	ldr	r0, [sp, #36]
  2aadba:	6899      	ldr	r1, [r3, #8]
  2aadbc:	f7d4 e9e6 	blx	27f18c <_stack+0x1ff18c>
  2aadc0:	1c01      	adds	r1, r0, #0
  2aadc2:	9812      	ldr	r0, [sp, #72]
  2aadc4:	f7d4 e90a 	blx	27efdc <_stack+0x1fefdc>
  2aadc8:	22d2      	movs	r2, #210
  2aadca:	0092      	lsls	r2, r2, #2
  2aadcc:	1c13      	adds	r3, r2, #0
  2aadce:	4669      	mov	r1, sp
  2aadd0:	9a11      	ldr	r2, [sp, #68]
  2aadd2:	900b      	str	r0, [sp, #44]
  2aadd4:	3180      	adds	r1, #128
  2aadd6:	2000      	movs	r0, #0
  2aadd8:	9109      	str	r1, [sp, #36]
  2aadda:	6048      	str	r0, [r1, #4]
  2aaddc:	6088      	str	r0, [r1, #8]
  2aadde:	444b      	add	r3, r9
  2aade0:	a91a      	add	r1, sp, #104
  2aade2:	90e1      	str	r0, [sp, #900]
  2aade4:	930e      	str	r3, [sp, #56]
  2aade6:	9020      	str	r0, [sp, #128]
  2aade8:	9810      	ldr	r0, [sp, #64]
  2aadea:	604a      	str	r2, [r1, #4]
  2aadec:	9b12      	ldr	r3, [sp, #72]
  2aadee:	901a      	str	r0, [sp, #104]
  2aadf0:	608b      	str	r3, [r1, #8]
  2aadf2:	980c      	ldr	r0, [sp, #48]
  2aadf4:	60c8      	str	r0, [r1, #12]
  2aadf6:	9a0d      	ldr	r2, [sp, #52]
  2aadf8:	20e1      	movs	r0, #225
  2aadfa:	0080      	lsls	r0, r0, #2
  2aadfc:	610a      	str	r2, [r1, #16]
  2aadfe:	9b0b      	ldr	r3, [sp, #44]
  2aae00:	4468      	add	r0, sp
  2aae02:	614b      	str	r3, [r1, #20]
  2aae04:	9010      	str	r0, [sp, #64]
  2aae06:	9a10      	ldr	r2, [sp, #64]
  2aae08:	9b09      	ldr	r3, [sp, #36]
  2aae0a:	980e      	ldr	r0, [sp, #56]
  2aae0c:	f7ff f834 	bl	2a9e78 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE>
  2aae10:	990f      	ldr	r1, [sp, #60]
  2aae12:	2280      	movs	r2, #128
  2aae14:	0612      	lsls	r2, r2, #24
  2aae16:	680b      	ldr	r3, [r1, #0]
  2aae18:	9013      	str	r0, [sp, #76]
  2aae1a:	2100      	movs	r1, #0
  2aae1c:	980c      	ldr	r0, [sp, #48]
  2aae1e:	189a      	adds	r2, r3, r2
  2aae20:	920f      	str	r2, [sp, #60]
  2aae22:	f7d4 e8dc 	blx	27efdc <_stack+0x1fefdc>
  2aae26:	2100      	movs	r1, #0
  2aae28:	9011      	str	r0, [sp, #68]
  2aae2a:	980d      	ldr	r0, [sp, #52]
  2aae2c:	f7d4 e8d6 	blx	27efdc <_stack+0x1fefdc>
  2aae30:	990b      	ldr	r1, [sp, #44]
  2aae32:	9012      	str	r0, [sp, #72]
  2aae34:	980f      	ldr	r0, [sp, #60]
  2aae36:	f7d4 e8d2 	blx	27efdc <_stack+0x1fefdc>
  2aae3a:	9a0d      	ldr	r2, [sp, #52]
  2aae3c:	9b0c      	ldr	r3, [sp, #48]
  2aae3e:	a914      	add	r1, sp, #80
  2aae40:	604a      	str	r2, [r1, #4]
  2aae42:	9314      	str	r3, [sp, #80]
  2aae44:	9b0b      	ldr	r3, [sp, #44]
  2aae46:	608b      	str	r3, [r1, #8]
  2aae48:	9a11      	ldr	r2, [sp, #68]
  2aae4a:	60ca      	str	r2, [r1, #12]
  2aae4c:	9b12      	ldr	r3, [sp, #72]
  2aae4e:	6148      	str	r0, [r1, #20]
  2aae50:	610b      	str	r3, [r1, #16]
  2aae52:	980e      	ldr	r0, [sp, #56]
  2aae54:	9a10      	ldr	r2, [sp, #64]
  2aae56:	9b09      	ldr	r3, [sp, #36]
  2aae58:	f7ff f80e 	bl	2a9e78 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE>
  2aae5c:	9009      	str	r0, [sp, #36]
  2aae5e:	4658      	mov	r0, fp
  2aae60:	f062 fbf2 	bl	30d648 <_ZN9Character8canClimbEv>
  2aae64:	2800      	cmp	r0, #0
  2aae66:	d04b      	beq.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aae68:	9813      	ldr	r0, [sp, #76]
  2aae6a:	2800      	cmp	r0, #0
  2aae6c:	d148      	bne.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aae6e:	9909      	ldr	r1, [sp, #36]
  2aae70:	2900      	cmp	r1, #0
  2aae72:	d045      	beq.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aae74:	4a18      	ldr	r2, [pc, #96]	(2aaed8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3c0>)
  2aae76:	2301      	movs	r3, #1
  2aae78:	4658      	mov	r0, fp
  2aae7a:	5483      	strb	r3, [r0, r2]
  2aae7c:	3201      	adds	r2, #1
  2aae7e:	5483      	strb	r3, [r0, r2]
  2aae80:	4a1d      	ldr	r2, [pc, #116]	(2aaef8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e0>)
  2aae82:	5483      	strb	r3, [r0, r2]
  2aae84:	683b      	ldr	r3, [r7, #0]
  2aae86:	af2d      	add	r7, sp, #180
  2aae88:	1c38      	adds	r0, r7, #0
  2aae8a:	1d19      	adds	r1, r3, #4
  2aae8c:	685b      	ldr	r3, [r3, #4]
  2aae8e:	6ddb      	ldr	r3, [r3, #92]
  2aae90:	4798      	blx	r3
  2aae92:	9908      	ldr	r1, [sp, #32]
  2aae94:	6878      	ldr	r0, [r7, #4]
  2aae96:	f7d3 ed06 	blx	27e8a4 <_stack+0x1fe8a4>
  2aae9a:	9009      	str	r0, [sp, #36]
  2aae9c:	68bf      	ldr	r7, [r7, #8]
  2aae9e:	990a      	ldr	r1, [sp, #40]
  2aaea0:	982d      	ldr	r0, [sp, #180]
  2aaea2:	9708      	str	r7, [sp, #32]
  2aaea4:	f7d3 ecfe 	blx	27e8a4 <_stack+0x1fe8a4>
  2aaea8:	9909      	ldr	r1, [sp, #36]
  2aaeaa:	af2a      	add	r7, sp, #168
  2aaeac:	902a      	str	r0, [sp, #168]
  2aaeae:	6079      	str	r1, [r7, #4]
  2aaeb0:	9a08      	ldr	r2, [sp, #32]
  2aaeb2:	4658      	mov	r0, fp
  2aaeb4:	1c39      	adds	r1, r7, #0
  2aaeb6:	60ba      	str	r2, [r7, #8]
  2aaeb8:	2200      	movs	r2, #0
  2aaeba:	f062 fa6b 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  2aaebe:	4b0f      	ldr	r3, [pc, #60]	(2aaefc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e4>)
  2aaec0:	4649      	mov	r1, r9
  2aaec2:	4658      	mov	r0, fp
  2aaec4:	50c1      	str	r1, [r0, r3]
  2aaec6:	e01b      	b.n	2aaf00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3e8>
  2aaec8:	fffffc74 	.word	0xfffffc74
  2aaecc:	003c9050 	.word	0x003c9050
  2aaed0:	000005a4 	.word	0x000005a4
  2aaed4:	00000455 	.word	0x00000455
  2aaed8:	00000456 	.word	0x00000456
  2aaedc:	0000045d 	.word	0x0000045d
  2aaee0:	00000584 	.word	0x00000584
  2aaee4:	bf5db22d 	.word	0xbf5db22d
  2aaee8:	00002844 	.word	0x00002844
  2aaeec:	00000e54 	.word	0x00000e54
  2aaef0:	41f00000 	.word	0x41f00000
  2aaef4:	00002ca4 	.word	0x00002ca4
  2aaef8:	000006f1 	.word	0x000006f1
  2aaefc:	000004bc 	.word	0x000004bc
  2aaf00:	4652      	mov	r2, sl
  2aaf02:	1e53      	subs	r3, r2, #1
  2aaf04:	419a      	sbcs	r2, r3
  2aaf06:	4643      	mov	r3, r8
  2aaf08:	4691      	mov	r9, r2
  2aaf0a:	2b00      	cmp	r3, #0
  2aaf0c:	d101      	bne.n	2aaf12 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3fa>
  2aaf0e:	f000 fe37 	bl	2abb80 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1068>
  2aaf12:	4647      	mov	r7, r8
  2aaf14:	1e7b      	subs	r3, r7, #1
  2aaf16:	419f      	sbcs	r7, r3
  2aaf18:	2f00      	cmp	r7, #0
  2aaf1a:	d003      	beq.n	2aaf24 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x40c>
  2aaf1c:	4651      	mov	r1, sl
  2aaf1e:	2900      	cmp	r1, #0
  2aaf20:	d100      	bne.n	2aaf24 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x40c>
  2aaf22:	e0a0      	b.n	2ab066 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x54e>
  2aaf24:	2e00      	cmp	r6, #0
  2aaf26:	d011      	beq.n	2aaf4c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x434>
  2aaf28:	4b62      	ldr	r3, [pc, #392]	(2ab0b4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x59c>)
  2aaf2a:	6831      	ldr	r1, [r6, #0]
  2aaf2c:	58e3      	ldr	r3, [r4, r3]
  2aaf2e:	681a      	ldr	r2, [r3, #0]
  2aaf30:	1c10      	adds	r0, r2, #0
  2aaf32:	1e46      	subs	r6, r0, #1
  2aaf34:	41b0      	sbcs	r0, r6
  2aaf36:	1d13      	adds	r3, r2, #4
  2aaf38:	4240      	negs	r0, r0
  2aaf3a:	4003      	ands	r3, r0
  2aaf3c:	4299      	cmp	r1, r3
  2aaf3e:	d101      	bne.n	2aaf44 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x42c>
  2aaf40:	f000 fe3d 	bl	2abbbe <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10a6>
  2aaf44:	428b      	cmp	r3, r1
  2aaf46:	d101      	bne.n	2aaf4c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x434>
  2aaf48:	f000 fe39 	bl	2abbbe <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10a6>
  2aaf4c:	682b      	ldr	r3, [r5, #0]
  2aaf4e:	2428      	movs	r4, #40
  2aaf50:	5d1b      	ldrb	r3, [r3, r4]
  2aaf52:	2b00      	cmp	r3, #0
  2aaf54:	d156      	bne.n	2ab004 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4ec>
  2aaf56:	4649      	mov	r1, r9
  2aaf58:	2900      	cmp	r1, #0
  2aaf5a:	d053      	beq.n	2ab004 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4ec>
  2aaf5c:	4650      	mov	r0, sl
  2aaf5e:	f7f2 fc09 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aaf62:	2800      	cmp	r0, #0
  2aaf64:	d04e      	beq.n	2ab004 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4ec>
  2aaf66:	686b      	ldr	r3, [r5, #4]
  2aaf68:	5d1b      	ldrb	r3, [r3, r4]
  2aaf6a:	2b00      	cmp	r3, #0
  2aaf6c:	d126      	bne.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2aaf6e:	2f00      	cmp	r7, #0
  2aaf70:	d024      	beq.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2aaf72:	4640      	mov	r0, r8
  2aaf74:	f7f2 fbfe 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aaf78:	2800      	cmp	r0, #0
  2aaf7a:	d101      	bne.n	2aaf80 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x468>
  2aaf7c:	f000 fe49 	bl	2abc12 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10fa>
  2aaf80:	4650      	mov	r0, sl
  2aaf82:	2101      	movs	r1, #1
  2aaf84:	f09c ffa0 	bl	347ec8 <_ZN7Vehicle16persistCollisionEi>
  2aaf88:	686b      	ldr	r3, [r5, #4]
  2aaf8a:	5d1b      	ldrb	r3, [r3, r4]
  2aaf8c:	e03d      	b.n	2ab00a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4f2>
  2aaf8e:	6853      	ldr	r3, [r2, #4]
  2aaf90:	2b00      	cmp	r3, #0
  2aaf92:	d000      	beq.n	2aaf96 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x47e>
  2aaf94:	e5ec      	b.n	2aab70 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x58>
  2aaf96:	4640      	mov	r0, r8
  2aaf98:	f7f3 faa8 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2aaf9c:	2800      	cmp	r0, #0
  2aaf9e:	d100      	bne.n	2aafa2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x48a>
  2aafa0:	e5e6      	b.n	2aab70 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x58>
  2aafa2:	682b      	ldr	r3, [r5, #0]
  2aafa4:	464a      	mov	r2, r9
  2aafa6:	5c9b      	ldrb	r3, [r3, r2]
  2aafa8:	2b00      	cmp	r3, #0
  2aafaa:	d107      	bne.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2aafac:	686b      	ldr	r3, [r5, #4]
  2aafae:	4640      	mov	r0, r8
  2aafb0:	4651      	mov	r1, sl
  2aafb2:	9300      	str	r3, [sp, #0]
  2aafb4:	68aa      	ldr	r2, [r5, #8]
  2aafb6:	68eb      	ldr	r3, [r5, #12]
  2aafb8:	f094 ffc4 	bl	33ff44 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>
  2aafbc:	23e3      	movs	r3, #227
  2aafbe:	009b      	lsls	r3, r3, #2
  2aafc0:	449d      	add	sp, r3
  2aafc2:	bc3c      	pop	{r2, r3, r4, r5}
  2aafc4:	4690      	mov	r8, r2
  2aafc6:	4699      	mov	r9, r3
  2aafc8:	46a2      	mov	sl, r4
  2aafca:	46ab      	mov	fp, r5
  2aafcc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2aafce:	4650      	mov	r0, sl
  2aafd0:	f7f3 fa8c 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2aafd4:	2800      	cmp	r0, #0
  2aafd6:	d15e      	bne.n	2ab096 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x57e>
  2aafd8:	686a      	ldr	r2, [r5, #4]
  2aafda:	e5c3      	b.n	2aab64 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4c>
  2aafdc:	4651      	mov	r1, sl
  2aafde:	2900      	cmp	r1, #0
  2aafe0:	d100      	bne.n	2aafe4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4cc>
  2aafe2:	e5d6      	b.n	2aab92 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x7a>
  2aafe4:	4650      	mov	r0, sl
  2aafe6:	f7f2 fc2b 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2aafea:	2800      	cmp	r0, #0
  2aafec:	d000      	beq.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2aafee:	e319      	b.n	2ab624 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb0c>
  2aaff0:	4b31      	ldr	r3, [pc, #196]	(2ab0b8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5a0>)
  2aaff2:	58e2      	ldr	r2, [r4, r3]
  2aaff4:	4650      	mov	r0, sl
  2aaff6:	2324      	movs	r3, #36
  2aaff8:	5cc3      	ldrb	r3, [r0, r3]
  2aaffa:	56d3      	ldrsb	r3, [r2, r3]
  2aaffc:	2b1a      	cmp	r3, #26
  2aaffe:	d000      	beq.n	2ab002 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4ea>
  2ab000:	e5d0      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab002:	e5c6      	b.n	2aab92 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x7a>
  2ab004:	686a      	ldr	r2, [r5, #4]
  2ab006:	2328      	movs	r3, #40
  2ab008:	5cd3      	ldrb	r3, [r2, r3]
  2ab00a:	2b00      	cmp	r3, #0
  2ab00c:	d1d6      	bne.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab00e:	2f00      	cmp	r7, #0
  2ab010:	d0d4      	beq.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab012:	4640      	mov	r0, r8
  2ab014:	f7f2 fbae 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2ab018:	2800      	cmp	r0, #0
  2ab01a:	d0cf      	beq.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab01c:	682a      	ldr	r2, [r5, #0]
  2ab01e:	2328      	movs	r3, #40
  2ab020:	5cd3      	ldrb	r3, [r2, r3]
  2ab022:	2b00      	cmp	r3, #0
  2ab024:	d1ca      	bne.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab026:	464a      	mov	r2, r9
  2ab028:	2a00      	cmp	r2, #0
  2ab02a:	d0c7      	beq.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab02c:	4650      	mov	r0, sl
  2ab02e:	f7f2 fba1 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2ab032:	2800      	cmp	r0, #0
  2ab034:	d001      	beq.n	2ab03a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x522>
  2ab036:	f000 fdc9 	bl	2abbcc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10b4>
  2ab03a:	4650      	mov	r0, sl
  2ab03c:	f7f2 fc00 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2ab040:	2800      	cmp	r0, #0
  2ab042:	d0bb      	beq.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab044:	4640      	mov	r0, r8
  2ab046:	2102      	movs	r1, #2
  2ab048:	f09c ff3e 	bl	347ec8 <_ZN7Vehicle16persistCollisionEi>
  2ab04c:	e7b6      	b.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab04e:	686a      	ldr	r2, [r5, #4]
  2ab050:	2000      	movs	r0, #0
  2ab052:	4682      	mov	sl, r0
  2ab054:	68d0      	ldr	r0, [r2, #12]
  2ab056:	2190      	movs	r1, #144
  2ab058:	5847      	ldr	r7, [r0, r1]
  2ab05a:	2f00      	cmp	r7, #0
  2ab05c:	d000      	beq.n	2ab060 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x548>
  2ab05e:	e576      	b.n	2aab4e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x36>
  2ab060:	2000      	movs	r0, #0
  2ab062:	4680      	mov	r8, r0
  2ab064:	e575      	b.n	2aab52 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3a>
  2ab066:	4b14      	ldr	r3, [pc, #80]	(2ab0b8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5a0>)
  2ab068:	4640      	mov	r0, r8
  2ab06a:	58e2      	ldr	r2, [r4, r3]
  2ab06c:	2324      	movs	r3, #36
  2ab06e:	5cc3      	ldrb	r3, [r0, r3]
  2ab070:	56d3      	ldrsb	r3, [r2, r3]
  2ab072:	2b08      	cmp	r3, #8
  2ab074:	d000      	beq.n	2ab078 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x560>
  2ab076:	e755      	b.n	2aaf24 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x40c>
  2ab078:	4b10      	ldr	r3, [pc, #64]	(2ab0bc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5a4>)
  2ab07a:	5cc3      	ldrb	r3, [r0, r3]
  2ab07c:	2b00      	cmp	r3, #0
  2ab07e:	d100      	bne.n	2ab082 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x56a>
  2ab080:	e750      	b.n	2aaf24 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x40c>
  2ab082:	69eb      	ldr	r3, [r5, #28]
  2ab084:	69aa      	ldr	r2, [r5, #24]
  2ab086:	a924      	add	r1, sp, #144
  2ab088:	604b      	str	r3, [r1, #4]
  2ab08a:	2300      	movs	r3, #0
  2ab08c:	608b      	str	r3, [r1, #8]
  2ab08e:	9224      	str	r2, [sp, #144]
  2ab090:	f061 fb6e 	bl	30c770 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE>
  2ab094:	e746      	b.n	2aaf24 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x40c>
  2ab096:	686b      	ldr	r3, [r5, #4]
  2ab098:	4649      	mov	r1, r9
  2ab09a:	5c5a      	ldrb	r2, [r3, r1]
  2ab09c:	2a00      	cmp	r2, #0
  2ab09e:	d000      	beq.n	2ab0a2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x58a>
  2ab0a0:	e78c      	b.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab0a2:	9300      	str	r3, [sp, #0]
  2ab0a4:	4650      	mov	r0, sl
  2ab0a6:	4641      	mov	r1, r8
  2ab0a8:	68aa      	ldr	r2, [r5, #8]
  2ab0aa:	68eb      	ldr	r3, [r5, #12]
  2ab0ac:	f094 ff4a 	bl	33ff44 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>
  2ab0b0:	e784      	b.n	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2ab0b2:	46c0      	nop			(mov r8, r8)
  2ab0b4:	00002844 	.word	0x00002844
  2ab0b8:	000005a4 	.word	0x000005a4
  2ab0bc:	00000452 	.word	0x00000452
  2ab0c0:	4640      	mov	r0, r8
  2ab0c2:	f061 f9d5 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2ab0c6:	2800      	cmp	r0, #0
  2ab0c8:	d100      	bne.n	2ab0cc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5b4>
  2ab0ca:	e56b      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab0cc:	682a      	ldr	r2, [r5, #0]
  2ab0ce:	2328      	movs	r3, #40
  2ab0d0:	5cd3      	ldrb	r3, [r2, r3]
  2ab0d2:	2b00      	cmp	r3, #0
  2ab0d4:	d000      	beq.n	2ab0d8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5c0>
  2ab0d6:	e565      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab0d8:	4642      	mov	r2, r8
  2ab0da:	6993      	ldr	r3, [r2, #24]
  2ab0dc:	2100      	movs	r1, #0
  2ab0de:	6898      	ldr	r0, [r3, #8]
  2ab0e0:	f7d3 ea4e 	blx	27e580 <_stack+0x1fe580>
  2ab0e4:	2800      	cmp	r0, #0
  2ab0e6:	d001      	beq.n	2ab0ec <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5d4>
  2ab0e8:	f000 fe98 	bl	2abe1c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1304>
  2ab0ec:	4be4      	ldr	r3, [pc, #912]	(2ab480 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x968>)
  2ab0ee:	930a      	str	r3, [sp, #40]
  2ab0f0:	990a      	ldr	r1, [sp, #40]
  2ab0f2:	4be4      	ldr	r3, [pc, #912]	(2ab484 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x96c>)
  2ab0f4:	5861      	ldr	r1, [r4, r1]
  2ab0f6:	6808      	ldr	r0, [r1, #0]
  2ab0f8:	4689      	mov	r9, r1
  2ab0fa:	5cc3      	ldrb	r3, [r0, r3]
  2ab0fc:	2b00      	cmp	r3, #0
  2ab0fe:	d000      	beq.n	2ab102 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5ea>
  2ab100:	e550      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab102:	4be1      	ldr	r3, [pc, #900]	(2ab488 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x970>)
  2ab104:	5cc3      	ldrb	r3, [r0, r3]
  2ab106:	2b00      	cmp	r3, #0
  2ab108:	d000      	beq.n	2ab10c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5f4>
  2ab10a:	e54b      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab10c:	6802      	ldr	r2, [r0, #0]
  2ab10e:	2388      	movs	r3, #136
  2ab110:	58d3      	ldr	r3, [r2, r3]
  2ab112:	4798      	blx	r3
  2ab114:	2800      	cmp	r0, #0
  2ab116:	d000      	beq.n	2ab11a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x602>
  2ab118:	e544      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab11a:	464a      	mov	r2, r9
  2ab11c:	6810      	ldr	r0, [r2, #0]
  2ab11e:	4bdb      	ldr	r3, [pc, #876]	(2ab48c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x974>)
  2ab120:	5cc3      	ldrb	r3, [r0, r3]
  2ab122:	2b00      	cmp	r3, #0
  2ab124:	d000      	beq.n	2ab128 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x610>
  2ab126:	e53d      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab128:	23b1      	movs	r3, #177
  2ab12a:	00db      	lsls	r3, r3, #3
  2ab12c:	58c3      	ldr	r3, [r0, r3]
  2ab12e:	07d9      	lsls	r1, r3, #31
  2ab130:	d400      	bmi.n	2ab134 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x61c>
  2ab132:	e537      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab134:	3004      	adds	r0, #4
  2ab136:	f061 f805 	bl	30c144 <_ZNK9Character9isInWaterEv>
  2ab13a:	2800      	cmp	r0, #0
  2ab13c:	d101      	bne.n	2ab142 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x62a>
  2ab13e:	f000 fe7a 	bl	2abe36 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x131e>
  2ab142:	4ad3      	ldr	r2, [pc, #844]	(2ab490 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x978>)
  2ab144:	4bd3      	ldr	r3, [pc, #844]	(2ab494 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x97c>)
  2ab146:	9209      	str	r2, [sp, #36]
  2ab148:	930e      	str	r3, [sp, #56]
  2ab14a:	9b0a      	ldr	r3, [sp, #40]
  2ab14c:	68b2      	ldr	r2, [r6, #8]
  2ab14e:	208d      	movs	r0, #141
  2ab150:	58e3      	ldr	r3, [r4, r3]
  2ab152:	9208      	str	r2, [sp, #32]
  2ab154:	0080      	lsls	r0, r0, #2
  2ab156:	4699      	mov	r9, r3
  2ab158:	681b      	ldr	r3, [r3, #0]
  2ab15a:	4468      	add	r0, sp
  2ab15c:	4683      	mov	fp, r0
  2ab15e:	1d19      	adds	r1, r3, #4
  2ab160:	685b      	ldr	r3, [r3, #4]
  2ab162:	6ddb      	ldr	r3, [r3, #92]
  2ab164:	4798      	blx	r3
  2ab166:	465a      	mov	r2, fp
  2ab168:	6891      	ldr	r1, [r2, #8]
  2ab16a:	9808      	ldr	r0, [sp, #32]
  2ab16c:	f7d3 eb9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab170:	1c01      	adds	r1, r0, #0
  2ab172:	9809      	ldr	r0, [sp, #36]
  2ab174:	f7d3 ec02 	blx	27e97c <_stack+0x1fe97c>
  2ab178:	2800      	cmp	r0, #0
  2ab17a:	d100      	bne.n	2ab17e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x666>
  2ab17c:	e512      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab17e:	68b3      	ldr	r3, [r6, #8]
  2ab180:	4648      	mov	r0, r9
  2ab182:	228a      	movs	r2, #138
  2ab184:	9308      	str	r3, [sp, #32]
  2ab186:	6803      	ldr	r3, [r0, #0]
  2ab188:	0092      	lsls	r2, r2, #2
  2ab18a:	446a      	add	r2, sp
  2ab18c:	1d19      	adds	r1, r3, #4
  2ab18e:	685b      	ldr	r3, [r3, #4]
  2ab190:	4693      	mov	fp, r2
  2ab192:	1c10      	adds	r0, r2, #0
  2ab194:	6ddb      	ldr	r3, [r3, #92]
  2ab196:	4798      	blx	r3
  2ab198:	465b      	mov	r3, fp
  2ab19a:	6899      	ldr	r1, [r3, #8]
  2ab19c:	9808      	ldr	r0, [sp, #32]
  2ab19e:	f7d3 eb82 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab1a2:	49bd      	ldr	r1, [pc, #756]	(2ab498 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x980>)
  2ab1a4:	f7d3 ebea 	blx	27e97c <_stack+0x1fe97c>
  2ab1a8:	2800      	cmp	r0, #0
  2ab1aa:	d100      	bne.n	2ab1ae <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x696>
  2ab1ac:	e4fa      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab1ae:	682b      	ldr	r3, [r5, #0]
  2ab1b0:	685b      	ldr	r3, [r3, #4]
  2ab1b2:	930b      	str	r3, [sp, #44]
  2ab1b4:	2b01      	cmp	r3, #1
  2ab1b6:	d000      	beq.n	2ab1ba <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x6a2>
  2ab1b8:	e4f4      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab1ba:	22fe      	movs	r2, #254
  2ab1bc:	a820      	add	r0, sp, #128
  2ab1be:	2100      	movs	r1, #0
  2ab1c0:	0592      	lsls	r2, r2, #22
  2ab1c2:	6041      	str	r1, [r0, #4]
  2ab1c4:	6081      	str	r1, [r0, #8]
  2ab1c6:	60c2      	str	r2, [r0, #12]
  2ab1c8:	4694      	mov	ip, r2
  2ab1ca:	69aa      	ldr	r2, [r5, #24]
  2ab1cc:	2380      	movs	r3, #128
  2ab1ce:	061b      	lsls	r3, r3, #24
  2ab1d0:	18d3      	adds	r3, r2, r3
  2ab1d2:	69ea      	ldr	r2, [r5, #28]
  2ab1d4:	9120      	str	r1, [sp, #128]
  2ab1d6:	2180      	movs	r1, #128
  2ab1d8:	0609      	lsls	r1, r1, #24
  2ab1da:	1851      	adds	r1, r2, r1
  2ab1dc:	464a      	mov	r2, r9
  2ab1de:	910c      	str	r1, [sp, #48]
  2ab1e0:	6811      	ldr	r1, [r2, #0]
  2ab1e2:	22e3      	movs	r2, #227
  2ab1e4:	930d      	str	r3, [sp, #52]
  2ab1e6:	00d2      	lsls	r2, r2, #3
  2ab1e8:	5889      	ldr	r1, [r1, r2]
  2ab1ea:	2380      	movs	r3, #128
  2ab1ec:	061b      	lsls	r3, r3, #24
  2ab1ee:	aa87      	add	r2, sp, #540
  2ab1f0:	18c9      	adds	r1, r1, r3
  2ab1f2:	2300      	movs	r3, #0
  2ab1f4:	6053      	str	r3, [r2, #4]
  2ab1f6:	9387      	str	r3, [sp, #540]
  2ab1f8:	4663      	mov	r3, ip
  2ab1fa:	6093      	str	r3, [r2, #8]
  2ab1fc:	f7f9 ff42 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  2ab200:	900f      	str	r0, [sp, #60]
  2ab202:	f0a5 fe33 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2ab206:	f0a5 fb6f 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  2ab20a:	4683      	mov	fp, r0
  2ab20c:	f0a5 fe2e 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2ab210:	f0a5 fafc 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2ab214:	9008      	str	r0, [sp, #32]
  2ab216:	9a08      	ldr	r2, [sp, #32]
  2ab218:	4659      	mov	r1, fp
  2ab21a:	6848      	ldr	r0, [r1, #4]
  2ab21c:	6851      	ldr	r1, [r2, #4]
  2ab21e:	f7d3 eb42 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab222:	9a08      	ldr	r2, [sp, #32]
  2ab224:	465b      	mov	r3, fp
  2ab226:	9010      	str	r0, [sp, #64]
  2ab228:	6891      	ldr	r1, [r2, #8]
  2ab22a:	6898      	ldr	r0, [r3, #8]
  2ab22c:	f7d3 eb3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab230:	2384      	movs	r3, #132
  2ab232:	9a08      	ldr	r2, [sp, #32]
  2ab234:	009b      	lsls	r3, r3, #2
  2ab236:	446b      	add	r3, sp
  2ab238:	9309      	str	r3, [sp, #36]
  2ab23a:	9011      	str	r0, [sp, #68]
  2ab23c:	4659      	mov	r1, fp
  2ab23e:	6808      	ldr	r0, [r1, #0]
  2ab240:	6811      	ldr	r1, [r2, #0]
  2ab242:	f7d3 eb30 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab246:	9b09      	ldr	r3, [sp, #36]
  2ab248:	9084      	str	r0, [sp, #528]
  2ab24a:	9810      	ldr	r0, [sp, #64]
  2ab24c:	6058      	str	r0, [r3, #4]
  2ab24e:	9911      	ldr	r1, [sp, #68]
  2ab250:	6099      	str	r1, [r3, #8]
  2ab252:	9809      	ldr	r0, [sp, #36]
  2ab254:	f7e4 fe10 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2ab258:	2381      	movs	r3, #129
  2ab25a:	009b      	lsls	r3, r3, #2
  2ab25c:	446b      	add	r3, sp
  2ab25e:	1c02      	adds	r2, r0, #0
  2ab260:	990f      	ldr	r1, [sp, #60]
  2ab262:	1c18      	adds	r0, r3, #0
  2ab264:	469b      	mov	fp, r3
  2ab266:	f7e3 f96d 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  2ab26a:	9981      	ldr	r1, [sp, #516]
  2ab26c:	980d      	ldr	r0, [sp, #52]
  2ab26e:	f7d3 ef8e 	blx	27f18c <_stack+0x1ff18c>
  2ab272:	465a      	mov	r2, fp
  2ab274:	9008      	str	r0, [sp, #32]
  2ab276:	6851      	ldr	r1, [r2, #4]
  2ab278:	980c      	ldr	r0, [sp, #48]
  2ab27a:	f7d3 ef88 	blx	27f18c <_stack+0x1ff18c>
  2ab27e:	1c01      	adds	r1, r0, #0
  2ab280:	9808      	ldr	r0, [sp, #32]
  2ab282:	f7d3 eeac 	blx	27efdc <_stack+0x1fefdc>
  2ab286:	465b      	mov	r3, fp
  2ab288:	9008      	str	r0, [sp, #32]
  2ab28a:	6898      	ldr	r0, [r3, #8]
  2ab28c:	2100      	movs	r1, #0
  2ab28e:	f7d3 ef7e 	blx	27f18c <_stack+0x1ff18c>
  2ab292:	1c01      	adds	r1, r0, #0
  2ab294:	9808      	ldr	r0, [sp, #32]
  2ab296:	f7d3 eea2 	blx	27efdc <_stack+0x1fefdc>
  2ab29a:	4980      	ldr	r1, [pc, #512]	(2ab49c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x984>)
  2ab29c:	f7d3 eacc 	blx	27e838 <_stack+0x1fe838>
  2ab2a0:	2800      	cmp	r0, #0
  2ab2a2:	d100      	bne.n	2ab2a6 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x78e>
  2ab2a4:	e47e      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab2a6:	4648      	mov	r0, r9
  2ab2a8:	6803      	ldr	r3, [r0, #0]
  2ab2aa:	22fc      	movs	r2, #252
  2ab2ac:	0052      	lsls	r2, r2, #1
  2ab2ae:	1d19      	adds	r1, r3, #4
  2ab2b0:	685b      	ldr	r3, [r3, #4]
  2ab2b2:	446a      	add	r2, sp
  2ab2b4:	1c10      	adds	r0, r2, #0
  2ab2b6:	6e9b      	ldr	r3, [r3, #104]
  2ab2b8:	4693      	mov	fp, r2
  2ab2ba:	4798      	blx	r3
  2ab2bc:	69ab      	ldr	r3, [r5, #24]
  2ab2be:	69e8      	ldr	r0, [r5, #28]
  2ab2c0:	997e      	ldr	r1, [sp, #504]
  2ab2c2:	9309      	str	r3, [sp, #36]
  2ab2c4:	9008      	str	r0, [sp, #32]
  2ab2c6:	1c18      	adds	r0, r3, #0
  2ab2c8:	f7d3 ef60 	blx	27f18c <_stack+0x1ff18c>
  2ab2cc:	465a      	mov	r2, fp
  2ab2ce:	900c      	str	r0, [sp, #48]
  2ab2d0:	6851      	ldr	r1, [r2, #4]
  2ab2d2:	9808      	ldr	r0, [sp, #32]
  2ab2d4:	f7d3 ef5a 	blx	27f18c <_stack+0x1ff18c>
  2ab2d8:	1c01      	adds	r1, r0, #0
  2ab2da:	980c      	ldr	r0, [sp, #48]
  2ab2dc:	f7d3 ee7e 	blx	27efdc <_stack+0x1fefdc>
  2ab2e0:	465b      	mov	r3, fp
  2ab2e2:	900c      	str	r0, [sp, #48]
  2ab2e4:	6898      	ldr	r0, [r3, #8]
  2ab2e6:	2100      	movs	r1, #0
  2ab2e8:	f7d3 ef50 	blx	27f18c <_stack+0x1ff18c>
  2ab2ec:	1c01      	adds	r1, r0, #0
  2ab2ee:	980c      	ldr	r0, [sp, #48]
  2ab2f0:	f7d3 ee74 	blx	27efdc <_stack+0x1fefdc>
  2ab2f4:	496a      	ldr	r1, [pc, #424]	(2ab4a0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x988>)
  2ab2f6:	f7d3 ed6a 	blx	27edcc <_stack+0x1fedcc>
  2ab2fa:	2800      	cmp	r0, #0
  2ab2fc:	d100      	bne.n	2ab300 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x7e8>
  2ab2fe:	e451      	b.n	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab300:	682b      	ldr	r3, [r5, #0]
  2ab302:	6d58      	ldr	r0, [r3, #84]
  2ab304:	900d      	str	r0, [sp, #52]
  2ab306:	6d19      	ldr	r1, [r3, #80]
  2ab308:	910c      	str	r1, [sp, #48]
  2ab30a:	6c5a      	ldr	r2, [r3, #68]
  2ab30c:	9211      	str	r2, [sp, #68]
  2ab30e:	6c18      	ldr	r0, [r3, #64]
  2ab310:	900f      	str	r0, [sp, #60]
  2ab312:	6bd9      	ldr	r1, [r3, #60]
  2ab314:	9110      	str	r1, [sp, #64]
  2ab316:	6b98      	ldr	r0, [r3, #56]
  2ab318:	68db      	ldr	r3, [r3, #12]
  2ab31a:	990c      	ldr	r1, [sp, #48]
  2ab31c:	469b      	mov	fp, r3
  2ab31e:	f7d3 ef36 	blx	27f18c <_stack+0x1ff18c>
  2ab322:	990f      	ldr	r1, [sp, #60]
  2ab324:	9012      	str	r0, [sp, #72]
  2ab326:	980d      	ldr	r0, [sp, #52]
  2ab328:	f7d3 ef30 	blx	27f18c <_stack+0x1ff18c>
  2ab32c:	1c01      	adds	r1, r0, #0
  2ab32e:	9812      	ldr	r0, [sp, #72]
  2ab330:	f7d3 ee54 	blx	27efdc <_stack+0x1fefdc>
  2ab334:	9910      	ldr	r1, [sp, #64]
  2ab336:	900f      	str	r0, [sp, #60]
  2ab338:	980c      	ldr	r0, [sp, #48]
  2ab33a:	f7d3 ef28 	blx	27f18c <_stack+0x1ff18c>
  2ab33e:	990d      	ldr	r1, [sp, #52]
  2ab340:	900c      	str	r0, [sp, #48]
  2ab342:	9811      	ldr	r0, [sp, #68]
  2ab344:	f7d3 ef22 	blx	27f18c <_stack+0x1ff18c>
  2ab348:	1c01      	adds	r1, r0, #0
  2ab34a:	980c      	ldr	r0, [sp, #48]
  2ab34c:	f7d3 ee46 	blx	27efdc <_stack+0x1fefdc>
  2ab350:	465a      	mov	r2, fp
  2ab352:	900c      	str	r0, [sp, #48]
  2ab354:	68d1      	ldr	r1, [r2, #12]
  2ab356:	980f      	ldr	r0, [sp, #60]
  2ab358:	f7d3 ef18 	blx	27f18c <_stack+0x1ff18c>
  2ab35c:	465b      	mov	r3, fp
  2ab35e:	900d      	str	r0, [sp, #52]
  2ab360:	6959      	ldr	r1, [r3, #20]
  2ab362:	980c      	ldr	r0, [sp, #48]
  2ab364:	f7d3 ef12 	blx	27f18c <_stack+0x1ff18c>
  2ab368:	1c01      	adds	r1, r0, #0
  2ab36a:	980d      	ldr	r0, [sp, #52]
  2ab36c:	f7d3 ee36 	blx	27efdc <_stack+0x1fefdc>
  2ab370:	1c01      	adds	r1, r0, #0
  2ab372:	9809      	ldr	r0, [sp, #36]
  2ab374:	f7d3 ef0a 	blx	27f18c <_stack+0x1ff18c>
  2ab378:	465a      	mov	r2, fp
  2ab37a:	9009      	str	r0, [sp, #36]
  2ab37c:	6911      	ldr	r1, [r2, #16]
  2ab37e:	980f      	ldr	r0, [sp, #60]
  2ab380:	f7d3 ef04 	blx	27f18c <_stack+0x1ff18c>
  2ab384:	465b      	mov	r3, fp
  2ab386:	900d      	str	r0, [sp, #52]
  2ab388:	6999      	ldr	r1, [r3, #24]
  2ab38a:	980c      	ldr	r0, [sp, #48]
  2ab38c:	f7d3 eefe 	blx	27f18c <_stack+0x1ff18c>
  2ab390:	1c01      	adds	r1, r0, #0
  2ab392:	980d      	ldr	r0, [sp, #52]
  2ab394:	f7d3 ee22 	blx	27efdc <_stack+0x1fefdc>
  2ab398:	1c01      	adds	r1, r0, #0
  2ab39a:	9808      	ldr	r0, [sp, #32]
  2ab39c:	f7d3 eef6 	blx	27f18c <_stack+0x1ff18c>
  2ab3a0:	1c01      	adds	r1, r0, #0
  2ab3a2:	9809      	ldr	r0, [sp, #36]
  2ab3a4:	f7d3 ee1a 	blx	27efdc <_stack+0x1fefdc>
  2ab3a8:	493e      	ldr	r1, [pc, #248]	(2ab4a4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x98c>)
  2ab3aa:	4001      	ands	r1, r0
  2ab3ac:	1c08      	adds	r0, r1, #0
  2ab3ae:	f7d3 ee16 	blx	27efdc <_stack+0x1fefdc>
  2ab3b2:	493d      	ldr	r1, [pc, #244]	(2ab4a8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x990>)
  2ab3b4:	900f      	str	r0, [sp, #60]
  2ab3b6:	f7d3 ea40 	blx	27e838 <_stack+0x1fe838>
  2ab3ba:	2800      	cmp	r0, #0
  2ab3bc:	d101      	bne.n	2ab3c2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8aa>
  2ab3be:	f7ff fbf1 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab3c2:	464a      	mov	r2, r9
  2ab3c4:	6813      	ldr	r3, [r2, #0]
  2ab3c6:	a83c      	add	r0, sp, #240
  2ab3c8:	2100      	movs	r1, #0
  2ab3ca:	6041      	str	r1, [r0, #4]
  2ab3cc:	6081      	str	r1, [r0, #8]
  2ab3ce:	913c      	str	r1, [sp, #240]
  2ab3d0:	4669      	mov	r1, sp
  2ab3d2:	31ed      	adds	r1, #237
  2ab3d4:	31ff      	adds	r1, #255
  2ab3d6:	4683      	mov	fp, r0
  2ab3d8:	1d18      	adds	r0, r3, #4
  2ab3da:	900d      	str	r0, [sp, #52]
  2ab3dc:	9108      	str	r1, [sp, #32]
  2ab3de:	685b      	ldr	r3, [r3, #4]
  2ab3e0:	1c08      	adds	r0, r1, #0
  2ab3e2:	990d      	ldr	r1, [sp, #52]
  2ab3e4:	6ddb      	ldr	r3, [r3, #92]
  2ab3e6:	4798      	blx	r3
  2ab3e8:	980e      	ldr	r0, [sp, #56]
  2ab3ea:	4930      	ldr	r1, [pc, #192]	(2ab4ac <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x994>)
  2ab3ec:	f7d3 edf6 	blx	27efdc <_stack+0x1fefdc>
  2ab3f0:	9a08      	ldr	r2, [sp, #32]
  2ab3f2:	900c      	str	r0, [sp, #48]
  2ab3f4:	2100      	movs	r1, #0
  2ab3f6:	6850      	ldr	r0, [r2, #4]
  2ab3f8:	f7d3 edf0 	blx	27efdc <_stack+0x1fefdc>
  2ab3fc:	9b08      	ldr	r3, [sp, #32]
  2ab3fe:	9009      	str	r0, [sp, #36]
  2ab400:	980c      	ldr	r0, [sp, #48]
  2ab402:	6899      	ldr	r1, [r3, #8]
  2ab404:	f7d3 edea 	blx	27efdc <_stack+0x1fefdc>
  2ab408:	900e      	str	r0, [sp, #56]
  2ab40a:	4668      	mov	r0, sp
  2ab40c:	30e1      	adds	r0, #225
  2ab40e:	30ff      	adds	r0, #255
  2ab410:	9008      	str	r0, [sp, #32]
  2ab412:	2100      	movs	r1, #0
  2ab414:	987b      	ldr	r0, [sp, #492]
  2ab416:	f7d3 ede2 	blx	27efdc <_stack+0x1fefdc>
  2ab41a:	9a09      	ldr	r2, [sp, #36]
  2ab41c:	9908      	ldr	r1, [sp, #32]
  2ab41e:	9078      	str	r0, [sp, #480]
  2ab420:	604a      	str	r2, [r1, #4]
  2ab422:	9b0e      	ldr	r3, [sp, #56]
  2ab424:	2280      	movs	r2, #128
  2ab426:	0612      	lsls	r2, r2, #24
  2ab428:	608b      	str	r3, [r1, #8]
  2ab42a:	69a8      	ldr	r0, [r5, #24]
  2ab42c:	4669      	mov	r1, sp
  2ab42e:	31d5      	adds	r1, #213
  2ab430:	31ff      	adds	r1, #255
  2ab432:	1880      	adds	r0, r0, r2
  2ab434:	9109      	str	r1, [sp, #36]
  2ab436:	491e      	ldr	r1, [pc, #120]	(2ab4b0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x998>)
  2ab438:	f7d3 eea8 	blx	27f18c <_stack+0x1ff18c>
  2ab43c:	69eb      	ldr	r3, [r5, #28]
  2ab43e:	2180      	movs	r1, #128
  2ab440:	0609      	lsls	r1, r1, #24
  2ab442:	9075      	str	r0, [sp, #468]
  2ab444:	1858      	adds	r0, r3, r1
  2ab446:	491a      	ldr	r1, [pc, #104]	(2ab4b0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x998>)
  2ab448:	f7d3 eea0 	blx	27f18c <_stack+0x1ff18c>
  2ab44c:	9a09      	ldr	r2, [sp, #36]
  2ab44e:	2380      	movs	r3, #128
  2ab450:	061b      	lsls	r3, r3, #24
  2ab452:	6050      	str	r0, [r2, #4]
  2ab454:	6093      	str	r3, [r2, #8]
  2ab456:	9b0b      	ldr	r3, [sp, #44]
  2ab458:	2000      	movs	r0, #0
  2ab45a:	4659      	mov	r1, fp
  2ab45c:	9300      	str	r3, [sp, #0]
  2ab45e:	9001      	str	r0, [sp, #4]
  2ab460:	9102      	str	r1, [sp, #8]
  2ab462:	9003      	str	r0, [sp, #12]
  2ab464:	9004      	str	r0, [sp, #16]
  2ab466:	9005      	str	r0, [sp, #20]
  2ab468:	9908      	ldr	r1, [sp, #32]
  2ab46a:	980d      	ldr	r0, [sp, #52]
  2ab46c:	9a09      	ldr	r2, [sp, #36]
  2ab46e:	2300      	movs	r3, #0
  2ab470:	f7f4 fbc0 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2ab474:	9008      	str	r0, [sp, #32]
  2ab476:	2800      	cmp	r0, #0
  2ab478:	d001      	beq.n	2ab47e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x966>
  2ab47a:	f000 fc51 	bl	2abd20 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1208>
  2ab47e:	e019      	b.n	2ab4b4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x99c>
  2ab480:	00002844 	.word	0x00002844
  2ab484:	00000459 	.word	0x00000459
  2ab488:	0000045a 	.word	0x0000045a
  2ab48c:	00000461 	.word	0x00000461
  2ab490:	43520000 	.word	0x43520000
  2ab494:	42c80000 	.word	0x42c80000
  2ab498:	42200000 	.word	0x42200000
  2ab49c:	3f34fdf4 	.word	0x3f34fdf4
  2ab4a0:	bf34fdf4 	.word	0xbf34fdf4
  2ab4a4:	7fffffff 	.word	0x7fffffff
  2ab4a8:	3e19999a 	.word	0x3e19999a
  2ab4ac:	42f00000 	.word	0x42f00000
  2ab4b0:	43200000 	.word	0x43200000
  2ab4b4:	464a      	mov	r2, r9
  2ab4b6:	4668      	mov	r0, sp
  2ab4b8:	6813      	ldr	r3, [r2, #0]
  2ab4ba:	30c9      	adds	r0, #201
  2ab4bc:	30ff      	adds	r0, #255
  2ab4be:	9009      	str	r0, [sp, #36]
  2ab4c0:	1d19      	adds	r1, r3, #4
  2ab4c2:	685b      	ldr	r3, [r3, #4]
  2ab4c4:	6ddb      	ldr	r3, [r3, #92]
  2ab4c6:	4798      	blx	r3
  2ab4c8:	2100      	movs	r1, #0
  2ab4ca:	9872      	ldr	r0, [sp, #456]
  2ab4cc:	f7d3 ed86 	blx	27efdc <_stack+0x1fefdc>
  2ab4d0:	993c      	ldr	r1, [sp, #240]
  2ab4d2:	f7d3 e9e8 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab4d6:	9909      	ldr	r1, [sp, #36]
  2ab4d8:	900b      	str	r0, [sp, #44]
  2ab4da:	6848      	ldr	r0, [r1, #4]
  2ab4dc:	2100      	movs	r1, #0
  2ab4de:	f7d3 ed7e 	blx	27efdc <_stack+0x1fefdc>
  2ab4e2:	465a      	mov	r2, fp
  2ab4e4:	6851      	ldr	r1, [r2, #4]
  2ab4e6:	f7d3 e9de 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab4ea:	9b09      	ldr	r3, [sp, #36]
  2ab4ec:	900d      	str	r0, [sp, #52]
  2ab4ee:	980c      	ldr	r0, [sp, #48]
  2ab4f0:	6899      	ldr	r1, [r3, #8]
  2ab4f2:	f7d3 ed74 	blx	27efdc <_stack+0x1fefdc>
  2ab4f6:	465a      	mov	r2, fp
  2ab4f8:	6891      	ldr	r1, [r2, #8]
  2ab4fa:	f7d3 e9d4 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab4fe:	4683      	mov	fp, r0
  2ab500:	980b      	ldr	r0, [sp, #44]
  2ab502:	1c01      	adds	r1, r0, #0
  2ab504:	f7d3 ee42 	blx	27f18c <_stack+0x1ff18c>
  2ab508:	9009      	str	r0, [sp, #36]
  2ab50a:	980d      	ldr	r0, [sp, #52]
  2ab50c:	1c01      	adds	r1, r0, #0
  2ab50e:	f7d3 ee3e 	blx	27f18c <_stack+0x1ff18c>
  2ab512:	1c01      	adds	r1, r0, #0
  2ab514:	9809      	ldr	r0, [sp, #36]
  2ab516:	f7d3 ed62 	blx	27efdc <_stack+0x1fefdc>
  2ab51a:	4659      	mov	r1, fp
  2ab51c:	9009      	str	r0, [sp, #36]
  2ab51e:	4658      	mov	r0, fp
  2ab520:	f7d3 ee34 	blx	27f18c <_stack+0x1ff18c>
  2ab524:	1c01      	adds	r1, r0, #0
  2ab526:	9809      	ldr	r0, [sp, #36]
  2ab528:	f7d3 ed58 	blx	27efdc <_stack+0x1fefdc>
  2ab52c:	493b      	ldr	r1, [pc, #236]	(2ab61c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb04>)
  2ab52e:	f7d3 e984 	blx	27e838 <_stack+0x1fe838>
  2ab532:	2800      	cmp	r0, #0
  2ab534:	d101      	bne.n	2ab53a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xa22>
  2ab536:	f7ff fb35 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab53a:	4648      	mov	r0, r9
  2ab53c:	6803      	ldr	r3, [r0, #0]
  2ab53e:	22de      	movs	r2, #222
  2ab540:	0052      	lsls	r2, r2, #1
  2ab542:	1d19      	adds	r1, r3, #4
  2ab544:	9109      	str	r1, [sp, #36]
  2ab546:	685b      	ldr	r3, [r3, #4]
  2ab548:	446a      	add	r2, sp
  2ab54a:	1c10      	adds	r0, r2, #0
  2ab54c:	6ddb      	ldr	r3, [r3, #92]
  2ab54e:	4693      	mov	fp, r2
  2ab550:	4798      	blx	r3
  2ab552:	986f      	ldr	r0, [sp, #444]
  2ab554:	2100      	movs	r1, #0
  2ab556:	f7d3 ed42 	blx	27efdc <_stack+0x1fefdc>
  2ab55a:	465b      	mov	r3, fp
  2ab55c:	900d      	str	r0, [sp, #52]
  2ab55e:	6858      	ldr	r0, [r3, #4]
  2ab560:	2100      	movs	r1, #0
  2ab562:	f7d3 ed3c 	blx	27efdc <_stack+0x1fefdc>
  2ab566:	465a      	mov	r2, fp
  2ab568:	900e      	str	r0, [sp, #56]
  2ab56a:	6891      	ldr	r1, [r2, #8]
  2ab56c:	980c      	ldr	r0, [sp, #48]
  2ab56e:	f7d3 ed36 	blx	27efdc <_stack+0x1fefdc>
  2ab572:	23d8      	movs	r3, #216
  2ab574:	005b      	lsls	r3, r3, #1
  2ab576:	446b      	add	r3, sp
  2ab578:	900c      	str	r0, [sp, #48]
  2ab57a:	4929      	ldr	r1, [pc, #164]	(2ab620 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb08>)
  2ab57c:	69a8      	ldr	r0, [r5, #24]
  2ab57e:	469b      	mov	fp, r3
  2ab580:	f7d3 ee04 	blx	27f18c <_stack+0x1ff18c>
  2ab584:	1c01      	adds	r1, r0, #0
  2ab586:	980d      	ldr	r0, [sp, #52]
  2ab588:	f7d3 e98c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab58c:	4924      	ldr	r1, [pc, #144]	(2ab620 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb08>)
  2ab58e:	906c      	str	r0, [sp, #432]
  2ab590:	69e8      	ldr	r0, [r5, #28]
  2ab592:	f7d3 edfc 	blx	27f18c <_stack+0x1ff18c>
  2ab596:	1c01      	adds	r1, r0, #0
  2ab598:	980e      	ldr	r0, [sp, #56]
  2ab59a:	f7d3 e984 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab59e:	4659      	mov	r1, fp
  2ab5a0:	6048      	str	r0, [r1, #4]
  2ab5a2:	9a0c      	ldr	r2, [sp, #48]
  2ab5a4:	4648      	mov	r0, r9
  2ab5a6:	6803      	ldr	r3, [r0, #0]
  2ab5a8:	608a      	str	r2, [r1, #8]
  2ab5aa:	685a      	ldr	r2, [r3, #4]
  2ab5ac:	1d18      	adds	r0, r3, #4
  2ab5ae:	239c      	movs	r3, #156
  2ab5b0:	58d3      	ldr	r3, [r2, r3]
  2ab5b2:	4798      	blx	r3
  2ab5b4:	1c03      	adds	r3, r0, #0
  2ab5b6:	6899      	ldr	r1, [r3, #8]
  2ab5b8:	6940      	ldr	r0, [r0, #20]
  2ab5ba:	f7d3 e974 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab5be:	2100      	movs	r1, #0
  2ab5c0:	aa69      	add	r2, sp, #420
  2ab5c2:	6051      	str	r1, [r2, #4]
  2ab5c4:	6090      	str	r0, [r2, #8]
  2ab5c6:	9b08      	ldr	r3, [sp, #32]
  2ab5c8:	9169      	str	r1, [sp, #420]
  2ab5ca:	9809      	ldr	r0, [sp, #36]
  2ab5cc:	9300      	str	r3, [sp, #0]
  2ab5ce:	9301      	str	r3, [sp, #4]
  2ab5d0:	9302      	str	r3, [sp, #8]
  2ab5d2:	9303      	str	r3, [sp, #12]
  2ab5d4:	9304      	str	r3, [sp, #16]
  2ab5d6:	9305      	str	r3, [sp, #20]
  2ab5d8:	4659      	mov	r1, fp
  2ab5da:	2300      	movs	r3, #0
  2ab5dc:	f7f4 fb0a 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2ab5e0:	2800      	cmp	r0, #0
  2ab5e2:	d101      	bne.n	2ab5e8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xad0>
  2ab5e4:	f7ff fade 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab5e8:	4649      	mov	r1, r9
  2ab5ea:	6808      	ldr	r0, [r1, #0]
  2ab5ec:	3004      	adds	r0, #4
  2ab5ee:	f062 f82b 	bl	30d648 <_ZN9Character8canClimbEv>
  2ab5f2:	2800      	cmp	r0, #0
  2ab5f4:	d101      	bne.n	2ab5fa <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xae2>
  2ab5f6:	f7ff fad5 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab5fa:	9a0a      	ldr	r2, [sp, #40]
  2ab5fc:	69a9      	ldr	r1, [r5, #24]
  2ab5fe:	58a3      	ldr	r3, [r4, r2]
  2ab600:	9166      	str	r1, [sp, #408]
  2ab602:	aa66      	add	r2, sp, #408
  2ab604:	6818      	ldr	r0, [r3, #0]
  2ab606:	69eb      	ldr	r3, [r5, #28]
  2ab608:	3004      	adds	r0, #4
  2ab60a:	6053      	str	r3, [r2, #4]
  2ab60c:	2300      	movs	r3, #0
  2ab60e:	6093      	str	r3, [r2, #8]
  2ab610:	1c31      	adds	r1, r6, #0
  2ab612:	f061 ff49 	bl	30d4a8 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE>
  2ab616:	f7ff fac5 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ab61a:	46c0      	nop			(mov r8, r8)
  2ab61c:	45c80000 	.word	0x45c80000
  2ab620:	42a00000 	.word	0x42a00000
  2ab624:	4650      	mov	r0, sl
  2ab626:	f060 ff23 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2ab62a:	2800      	cmp	r0, #0
  2ab62c:	d100      	bne.n	2ab630 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb18>
  2ab62e:	e4df      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab630:	686a      	ldr	r2, [r5, #4]
  2ab632:	2328      	movs	r3, #40
  2ab634:	5cd3      	ldrb	r3, [r2, r3]
  2ab636:	2b00      	cmp	r3, #0
  2ab638:	d000      	beq.n	2ab63c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb24>
  2ab63a:	e4d9      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab63c:	4652      	mov	r2, sl
  2ab63e:	6993      	ldr	r3, [r2, #24]
  2ab640:	2100      	movs	r1, #0
  2ab642:	6898      	ldr	r0, [r3, #8]
  2ab644:	f7d2 ef9c 	blx	27e580 <_stack+0x1fe580>
  2ab648:	2800      	cmp	r0, #0
  2ab64a:	d000      	beq.n	2ab64e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb36>
  2ab64c:	e3da      	b.n	2abe04 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x12ec>
  2ab64e:	4be5      	ldr	r3, [pc, #916]	(2ab9e4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xecc>)
  2ab650:	930a      	str	r3, [sp, #40]
  2ab652:	990a      	ldr	r1, [sp, #40]
  2ab654:	4be4      	ldr	r3, [pc, #912]	(2ab9e8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xed0>)
  2ab656:	5861      	ldr	r1, [r4, r1]
  2ab658:	6808      	ldr	r0, [r1, #0]
  2ab65a:	4689      	mov	r9, r1
  2ab65c:	5cc3      	ldrb	r3, [r0, r3]
  2ab65e:	2b00      	cmp	r3, #0
  2ab660:	d000      	beq.n	2ab664 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb4c>
  2ab662:	e4c5      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab664:	4be1      	ldr	r3, [pc, #900]	(2ab9ec <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xed4>)
  2ab666:	5cc3      	ldrb	r3, [r0, r3]
  2ab668:	2b00      	cmp	r3, #0
  2ab66a:	d000      	beq.n	2ab66e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb56>
  2ab66c:	e4c0      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab66e:	6802      	ldr	r2, [r0, #0]
  2ab670:	2388      	movs	r3, #136
  2ab672:	58d3      	ldr	r3, [r2, r3]
  2ab674:	4798      	blx	r3
  2ab676:	2800      	cmp	r0, #0
  2ab678:	d000      	beq.n	2ab67c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb64>
  2ab67a:	e4b9      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab67c:	464a      	mov	r2, r9
  2ab67e:	6810      	ldr	r0, [r2, #0]
  2ab680:	4bdb      	ldr	r3, [pc, #876]	(2ab9f0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xed8>)
  2ab682:	5cc3      	ldrb	r3, [r0, r3]
  2ab684:	2b00      	cmp	r3, #0
  2ab686:	d000      	beq.n	2ab68a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb72>
  2ab688:	e4b2      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab68a:	23b1      	movs	r3, #177
  2ab68c:	00db      	lsls	r3, r3, #3
  2ab68e:	58c3      	ldr	r3, [r0, r3]
  2ab690:	07d9      	lsls	r1, r3, #31
  2ab692:	d400      	bmi.n	2ab696 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb7e>
  2ab694:	e4ac      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab696:	3004      	adds	r0, #4
  2ab698:	f060 fd54 	bl	30c144 <_ZNK9Character9isInWaterEv>
  2ab69c:	2800      	cmp	r0, #0
  2ab69e:	d100      	bne.n	2ab6a2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb8a>
  2ab6a0:	e3cf      	b.n	2abe42 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x132a>
  2ab6a2:	4ad4      	ldr	r2, [pc, #848]	(2ab9f4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xedc>)
  2ab6a4:	4bd4      	ldr	r3, [pc, #848]	(2ab9f8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xee0>)
  2ab6a6:	9209      	str	r2, [sp, #36]
  2ab6a8:	930e      	str	r3, [sp, #56]
  2ab6aa:	9b0a      	ldr	r3, [sp, #40]
  2ab6ac:	68ba      	ldr	r2, [r7, #8]
  2ab6ae:	20de      	movs	r0, #222
  2ab6b0:	58e3      	ldr	r3, [r4, r3]
  2ab6b2:	9208      	str	r2, [sp, #32]
  2ab6b4:	0080      	lsls	r0, r0, #2
  2ab6b6:	4699      	mov	r9, r3
  2ab6b8:	681b      	ldr	r3, [r3, #0]
  2ab6ba:	4468      	add	r0, sp
  2ab6bc:	4683      	mov	fp, r0
  2ab6be:	1d19      	adds	r1, r3, #4
  2ab6c0:	685b      	ldr	r3, [r3, #4]
  2ab6c2:	6ddb      	ldr	r3, [r3, #92]
  2ab6c4:	4798      	blx	r3
  2ab6c6:	465a      	mov	r2, fp
  2ab6c8:	6891      	ldr	r1, [r2, #8]
  2ab6ca:	9808      	ldr	r0, [sp, #32]
  2ab6cc:	f7d3 e8ea 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab6d0:	1c01      	adds	r1, r0, #0
  2ab6d2:	9809      	ldr	r0, [sp, #36]
  2ab6d4:	f7d3 e952 	blx	27e97c <_stack+0x1fe97c>
  2ab6d8:	2800      	cmp	r0, #0
  2ab6da:	d100      	bne.n	2ab6de <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xbc6>
  2ab6dc:	e488      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab6de:	68bb      	ldr	r3, [r7, #8]
  2ab6e0:	4648      	mov	r0, r9
  2ab6e2:	22db      	movs	r2, #219
  2ab6e4:	9308      	str	r3, [sp, #32]
  2ab6e6:	6803      	ldr	r3, [r0, #0]
  2ab6e8:	0092      	lsls	r2, r2, #2
  2ab6ea:	446a      	add	r2, sp
  2ab6ec:	1d19      	adds	r1, r3, #4
  2ab6ee:	685b      	ldr	r3, [r3, #4]
  2ab6f0:	4693      	mov	fp, r2
  2ab6f2:	1c10      	adds	r0, r2, #0
  2ab6f4:	6ddb      	ldr	r3, [r3, #92]
  2ab6f6:	4798      	blx	r3
  2ab6f8:	465b      	mov	r3, fp
  2ab6fa:	6899      	ldr	r1, [r3, #8]
  2ab6fc:	9808      	ldr	r0, [sp, #32]
  2ab6fe:	f7d3 e8d2 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab702:	49be      	ldr	r1, [pc, #760]	(2ab9fc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xee4>)
  2ab704:	f7d3 e93a 	blx	27e97c <_stack+0x1fe97c>
  2ab708:	2800      	cmp	r0, #0
  2ab70a:	d100      	bne.n	2ab70e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xbf6>
  2ab70c:	e470      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab70e:	686b      	ldr	r3, [r5, #4]
  2ab710:	685b      	ldr	r3, [r3, #4]
  2ab712:	930b      	str	r3, [sp, #44]
  2ab714:	2b01      	cmp	r3, #1
  2ab716:	d000      	beq.n	2ab71a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xc02>
  2ab718:	e46a      	b.n	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab71a:	22fe      	movs	r2, #254
  2ab71c:	a820      	add	r0, sp, #128
  2ab71e:	2100      	movs	r1, #0
  2ab720:	0592      	lsls	r2, r2, #22
  2ab722:	6041      	str	r1, [r0, #4]
  2ab724:	6081      	str	r1, [r0, #8]
  2ab726:	60c2      	str	r2, [r0, #12]
  2ab728:	4694      	mov	ip, r2
  2ab72a:	69aa      	ldr	r2, [r5, #24]
  2ab72c:	2380      	movs	r3, #128
  2ab72e:	061b      	lsls	r3, r3, #24
  2ab730:	18d3      	adds	r3, r2, r3
  2ab732:	69ea      	ldr	r2, [r5, #28]
  2ab734:	9120      	str	r1, [sp, #128]
  2ab736:	2180      	movs	r1, #128
  2ab738:	0609      	lsls	r1, r1, #24
  2ab73a:	1851      	adds	r1, r2, r1
  2ab73c:	464a      	mov	r2, r9
  2ab73e:	910d      	str	r1, [sp, #52]
  2ab740:	6811      	ldr	r1, [r2, #0]
  2ab742:	22e3      	movs	r2, #227
  2ab744:	930f      	str	r3, [sp, #60]
  2ab746:	00d2      	lsls	r2, r2, #3
  2ab748:	5889      	ldr	r1, [r1, r2]
  2ab74a:	2380      	movs	r3, #128
  2ab74c:	061b      	lsls	r3, r3, #24
  2ab74e:	aad8      	add	r2, sp, #864
  2ab750:	18c9      	adds	r1, r1, r3
  2ab752:	2300      	movs	r3, #0
  2ab754:	6053      	str	r3, [r2, #4]
  2ab756:	93d8      	str	r3, [sp, #864]
  2ab758:	4663      	mov	r3, ip
  2ab75a:	6093      	str	r3, [r2, #8]
  2ab75c:	f7f9 fc92 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  2ab760:	900c      	str	r0, [sp, #48]
  2ab762:	f0a5 fb83 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2ab766:	f0a5 f8bf 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  2ab76a:	4683      	mov	fp, r0
  2ab76c:	f0a5 fb7e 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2ab770:	f0a5 f84c 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2ab774:	9008      	str	r0, [sp, #32]
  2ab776:	9a08      	ldr	r2, [sp, #32]
  2ab778:	4659      	mov	r1, fp
  2ab77a:	6848      	ldr	r0, [r1, #4]
  2ab77c:	6851      	ldr	r1, [r2, #4]
  2ab77e:	f7d3 e892 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab782:	9a08      	ldr	r2, [sp, #32]
  2ab784:	465b      	mov	r3, fp
  2ab786:	9010      	str	r0, [sp, #64]
  2ab788:	6891      	ldr	r1, [r2, #8]
  2ab78a:	6898      	ldr	r0, [r3, #8]
  2ab78c:	f7d3 e88a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab790:	23d5      	movs	r3, #213
  2ab792:	9a08      	ldr	r2, [sp, #32]
  2ab794:	009b      	lsls	r3, r3, #2
  2ab796:	446b      	add	r3, sp
  2ab798:	9309      	str	r3, [sp, #36]
  2ab79a:	9011      	str	r0, [sp, #68]
  2ab79c:	4659      	mov	r1, fp
  2ab79e:	6808      	ldr	r0, [r1, #0]
  2ab7a0:	6811      	ldr	r1, [r2, #0]
  2ab7a2:	f7d3 e880 	blx	27e8a4 <_stack+0x1fe8a4>
  2ab7a6:	9b09      	ldr	r3, [sp, #36]
  2ab7a8:	90d5      	str	r0, [sp, #852]
  2ab7aa:	9810      	ldr	r0, [sp, #64]
  2ab7ac:	6058      	str	r0, [r3, #4]
  2ab7ae:	9911      	ldr	r1, [sp, #68]
  2ab7b0:	6099      	str	r1, [r3, #8]
  2ab7b2:	9809      	ldr	r0, [sp, #36]
  2ab7b4:	f7e4 fb60 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2ab7b8:	23d2      	movs	r3, #210
  2ab7ba:	009b      	lsls	r3, r3, #2
  2ab7bc:	446b      	add	r3, sp
  2ab7be:	1c02      	adds	r2, r0, #0
  2ab7c0:	990c      	ldr	r1, [sp, #48]
  2ab7c2:	1c18      	adds	r0, r3, #0
  2ab7c4:	469b      	mov	fp, r3
  2ab7c6:	f7e2 febd 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  2ab7ca:	99d2      	ldr	r1, [sp, #840]
  2ab7cc:	980f      	ldr	r0, [sp, #60]
  2ab7ce:	f7d3 ecde 	blx	27f18c <_stack+0x1ff18c>
  2ab7d2:	465a      	mov	r2, fp
  2ab7d4:	9008      	str	r0, [sp, #32]
  2ab7d6:	6851      	ldr	r1, [r2, #4]
  2ab7d8:	980d      	ldr	r0, [sp, #52]
  2ab7da:	f7d3 ecd8 	blx	27f18c <_stack+0x1ff18c>
  2ab7de:	1c01      	adds	r1, r0, #0
  2ab7e0:	9808      	ldr	r0, [sp, #32]
  2ab7e2:	f7d3 ebfc 	blx	27efdc <_stack+0x1fefdc>
  2ab7e6:	465b      	mov	r3, fp
  2ab7e8:	9008      	str	r0, [sp, #32]
  2ab7ea:	6898      	ldr	r0, [r3, #8]
  2ab7ec:	2100      	movs	r1, #0
  2ab7ee:	f7d3 ecce 	blx	27f18c <_stack+0x1ff18c>
  2ab7f2:	1c01      	adds	r1, r0, #0
  2ab7f4:	9808      	ldr	r0, [sp, #32]
  2ab7f6:	f7d3 ebf2 	blx	27efdc <_stack+0x1fefdc>
  2ab7fa:	4981      	ldr	r1, [pc, #516]	(2aba00 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xee8>)
  2ab7fc:	f7d3 e81c 	blx	27e838 <_stack+0x1fe838>
  2ab800:	2800      	cmp	r0, #0
  2ab802:	d101      	bne.n	2ab808 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xcf0>
  2ab804:	f7ff fbf4 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab808:	4648      	mov	r0, r9
  2ab80a:	6803      	ldr	r3, [r0, #0]
  2ab80c:	22cf      	movs	r2, #207
  2ab80e:	0092      	lsls	r2, r2, #2
  2ab810:	1d19      	adds	r1, r3, #4
  2ab812:	685b      	ldr	r3, [r3, #4]
  2ab814:	446a      	add	r2, sp
  2ab816:	1c10      	adds	r0, r2, #0
  2ab818:	6e9b      	ldr	r3, [r3, #104]
  2ab81a:	4693      	mov	fp, r2
  2ab81c:	4798      	blx	r3
  2ab81e:	69ab      	ldr	r3, [r5, #24]
  2ab820:	69e8      	ldr	r0, [r5, #28]
  2ab822:	99cf      	ldr	r1, [sp, #828]
  2ab824:	9309      	str	r3, [sp, #36]
  2ab826:	9008      	str	r0, [sp, #32]
  2ab828:	1c18      	adds	r0, r3, #0
  2ab82a:	f7d3 ecb0 	blx	27f18c <_stack+0x1ff18c>
  2ab82e:	465a      	mov	r2, fp
  2ab830:	900c      	str	r0, [sp, #48]
  2ab832:	6851      	ldr	r1, [r2, #4]
  2ab834:	9808      	ldr	r0, [sp, #32]
  2ab836:	f7d3 ecaa 	blx	27f18c <_stack+0x1ff18c>
  2ab83a:	1c01      	adds	r1, r0, #0
  2ab83c:	980c      	ldr	r0, [sp, #48]
  2ab83e:	f7d3 ebce 	blx	27efdc <_stack+0x1fefdc>
  2ab842:	465b      	mov	r3, fp
  2ab844:	900c      	str	r0, [sp, #48]
  2ab846:	6898      	ldr	r0, [r3, #8]
  2ab848:	2100      	movs	r1, #0
  2ab84a:	f7d3 eca0 	blx	27f18c <_stack+0x1ff18c>
  2ab84e:	1c01      	adds	r1, r0, #0
  2ab850:	980c      	ldr	r0, [sp, #48]
  2ab852:	f7d3 ebc4 	blx	27efdc <_stack+0x1fefdc>
  2ab856:	496b      	ldr	r1, [pc, #428]	(2aba04 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xeec>)
  2ab858:	f7d3 eab8 	blx	27edcc <_stack+0x1fedcc>
  2ab85c:	2800      	cmp	r0, #0
  2ab85e:	d101      	bne.n	2ab864 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xd4c>
  2ab860:	f7ff fbc6 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab864:	686b      	ldr	r3, [r5, #4]
  2ab866:	6d58      	ldr	r0, [r3, #84]
  2ab868:	900d      	str	r0, [sp, #52]
  2ab86a:	6d19      	ldr	r1, [r3, #80]
  2ab86c:	910c      	str	r1, [sp, #48]
  2ab86e:	6c5a      	ldr	r2, [r3, #68]
  2ab870:	9211      	str	r2, [sp, #68]
  2ab872:	6c18      	ldr	r0, [r3, #64]
  2ab874:	900f      	str	r0, [sp, #60]
  2ab876:	6bd9      	ldr	r1, [r3, #60]
  2ab878:	9110      	str	r1, [sp, #64]
  2ab87a:	6b98      	ldr	r0, [r3, #56]
  2ab87c:	68db      	ldr	r3, [r3, #12]
  2ab87e:	990c      	ldr	r1, [sp, #48]
  2ab880:	469b      	mov	fp, r3
  2ab882:	f7d3 ec84 	blx	27f18c <_stack+0x1ff18c>
  2ab886:	990f      	ldr	r1, [sp, #60]
  2ab888:	9012      	str	r0, [sp, #72]
  2ab88a:	980d      	ldr	r0, [sp, #52]
  2ab88c:	f7d3 ec7e 	blx	27f18c <_stack+0x1ff18c>
  2ab890:	1c01      	adds	r1, r0, #0
  2ab892:	9812      	ldr	r0, [sp, #72]
  2ab894:	f7d3 eba2 	blx	27efdc <_stack+0x1fefdc>
  2ab898:	990c      	ldr	r1, [sp, #48]
  2ab89a:	900f      	str	r0, [sp, #60]
  2ab89c:	9810      	ldr	r0, [sp, #64]
  2ab89e:	f7d3 ec76 	blx	27f18c <_stack+0x1ff18c>
  2ab8a2:	9911      	ldr	r1, [sp, #68]
  2ab8a4:	900c      	str	r0, [sp, #48]
  2ab8a6:	980d      	ldr	r0, [sp, #52]
  2ab8a8:	f7d3 ec70 	blx	27f18c <_stack+0x1ff18c>
  2ab8ac:	1c01      	adds	r1, r0, #0
  2ab8ae:	980c      	ldr	r0, [sp, #48]
  2ab8b0:	f7d3 eb94 	blx	27efdc <_stack+0x1fefdc>
  2ab8b4:	465a      	mov	r2, fp
  2ab8b6:	900c      	str	r0, [sp, #48]
  2ab8b8:	68d1      	ldr	r1, [r2, #12]
  2ab8ba:	980f      	ldr	r0, [sp, #60]
  2ab8bc:	f7d3 ec66 	blx	27f18c <_stack+0x1ff18c>
  2ab8c0:	465b      	mov	r3, fp
  2ab8c2:	900d      	str	r0, [sp, #52]
  2ab8c4:	6959      	ldr	r1, [r3, #20]
  2ab8c6:	980c      	ldr	r0, [sp, #48]
  2ab8c8:	f7d3 ec60 	blx	27f18c <_stack+0x1ff18c>
  2ab8cc:	1c01      	adds	r1, r0, #0
  2ab8ce:	980d      	ldr	r0, [sp, #52]
  2ab8d0:	f7d3 eb84 	blx	27efdc <_stack+0x1fefdc>
  2ab8d4:	1c01      	adds	r1, r0, #0
  2ab8d6:	9809      	ldr	r0, [sp, #36]
  2ab8d8:	f7d3 ec58 	blx	27f18c <_stack+0x1ff18c>
  2ab8dc:	465a      	mov	r2, fp
  2ab8de:	9009      	str	r0, [sp, #36]
  2ab8e0:	6911      	ldr	r1, [r2, #16]
  2ab8e2:	980f      	ldr	r0, [sp, #60]
  2ab8e4:	f7d3 ec52 	blx	27f18c <_stack+0x1ff18c>
  2ab8e8:	465b      	mov	r3, fp
  2ab8ea:	900d      	str	r0, [sp, #52]
  2ab8ec:	6999      	ldr	r1, [r3, #24]
  2ab8ee:	980c      	ldr	r0, [sp, #48]
  2ab8f0:	f7d3 ec4c 	blx	27f18c <_stack+0x1ff18c>
  2ab8f4:	1c01      	adds	r1, r0, #0
  2ab8f6:	980d      	ldr	r0, [sp, #52]
  2ab8f8:	f7d3 eb70 	blx	27efdc <_stack+0x1fefdc>
  2ab8fc:	1c01      	adds	r1, r0, #0
  2ab8fe:	9808      	ldr	r0, [sp, #32]
  2ab900:	f7d3 ec44 	blx	27f18c <_stack+0x1ff18c>
  2ab904:	1c01      	adds	r1, r0, #0
  2ab906:	9809      	ldr	r0, [sp, #36]
  2ab908:	f7d3 eb68 	blx	27efdc <_stack+0x1fefdc>
  2ab90c:	493e      	ldr	r1, [pc, #248]	(2aba08 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xef0>)
  2ab90e:	4001      	ands	r1, r0
  2ab910:	1c08      	adds	r0, r1, #0
  2ab912:	f7d3 eb64 	blx	27efdc <_stack+0x1fefdc>
  2ab916:	493d      	ldr	r1, [pc, #244]	(2aba0c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xef4>)
  2ab918:	900f      	str	r0, [sp, #60]
  2ab91a:	f7d2 ef8e 	blx	27e838 <_stack+0x1fe838>
  2ab91e:	2800      	cmp	r0, #0
  2ab920:	d101      	bne.n	2ab926 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xe0e>
  2ab922:	f7ff fb65 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ab926:	464a      	mov	r2, r9
  2ab928:	6813      	ldr	r3, [r2, #0]
  2ab92a:	a83c      	add	r0, sp, #240
  2ab92c:	2100      	movs	r1, #0
  2ab92e:	6041      	str	r1, [r0, #4]
  2ab930:	6081      	str	r1, [r0, #8]
  2ab932:	913c      	str	r1, [sp, #240]
  2ab934:	21cc      	movs	r1, #204
  2ab936:	0089      	lsls	r1, r1, #2
  2ab938:	4469      	add	r1, sp
  2ab93a:	4683      	mov	fp, r0
  2ab93c:	1d18      	adds	r0, r3, #4
  2ab93e:	900d      	str	r0, [sp, #52]
  2ab940:	9108      	str	r1, [sp, #32]
  2ab942:	685b      	ldr	r3, [r3, #4]
  2ab944:	1c08      	adds	r0, r1, #0
  2ab946:	990d      	ldr	r1, [sp, #52]
  2ab948:	6ddb      	ldr	r3, [r3, #92]
  2ab94a:	4798      	blx	r3
  2ab94c:	980e      	ldr	r0, [sp, #56]
  2ab94e:	4930      	ldr	r1, [pc, #192]	(2aba10 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xef8>)
  2ab950:	f7d3 eb44 	blx	27efdc <_stack+0x1fefdc>
  2ab954:	9a08      	ldr	r2, [sp, #32]
  2ab956:	900c      	str	r0, [sp, #48]
  2ab958:	2100      	movs	r1, #0
  2ab95a:	6850      	ldr	r0, [r2, #4]
  2ab95c:	f7d3 eb3e 	blx	27efdc <_stack+0x1fefdc>
  2ab960:	9b08      	ldr	r3, [sp, #32]
  2ab962:	9009      	str	r0, [sp, #36]
  2ab964:	980c      	ldr	r0, [sp, #48]
  2ab966:	6899      	ldr	r1, [r3, #8]
  2ab968:	f7d3 eb38 	blx	27efdc <_stack+0x1fefdc>
  2ab96c:	900e      	str	r0, [sp, #56]
  2ab96e:	20c9      	movs	r0, #201
  2ab970:	0080      	lsls	r0, r0, #2
  2ab972:	4468      	add	r0, sp
  2ab974:	9008      	str	r0, [sp, #32]
  2ab976:	2100      	movs	r1, #0
  2ab978:	98cc      	ldr	r0, [sp, #816]
  2ab97a:	f7d3 eb30 	blx	27efdc <_stack+0x1fefdc>
  2ab97e:	9a09      	ldr	r2, [sp, #36]
  2ab980:	9908      	ldr	r1, [sp, #32]
  2ab982:	90c9      	str	r0, [sp, #804]
  2ab984:	604a      	str	r2, [r1, #4]
  2ab986:	9b0e      	ldr	r3, [sp, #56]
  2ab988:	2280      	movs	r2, #128
  2ab98a:	0612      	lsls	r2, r2, #24
  2ab98c:	608b      	str	r3, [r1, #8]
  2ab98e:	69a8      	ldr	r0, [r5, #24]
  2ab990:	21c6      	movs	r1, #198
  2ab992:	0089      	lsls	r1, r1, #2
  2ab994:	4469      	add	r1, sp
  2ab996:	1880      	adds	r0, r0, r2
  2ab998:	9109      	str	r1, [sp, #36]
  2ab99a:	491e      	ldr	r1, [pc, #120]	(2aba14 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xefc>)
  2ab99c:	f7d3 ebf6 	blx	27f18c <_stack+0x1ff18c>
  2ab9a0:	69eb      	ldr	r3, [r5, #28]
  2ab9a2:	2180      	movs	r1, #128
  2ab9a4:	0609      	lsls	r1, r1, #24
  2ab9a6:	90c6      	str	r0, [sp, #792]
  2ab9a8:	1858      	adds	r0, r3, r1
  2ab9aa:	491a      	ldr	r1, [pc, #104]	(2aba14 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xefc>)
  2ab9ac:	f7d3 ebee 	blx	27f18c <_stack+0x1ff18c>
  2ab9b0:	9a09      	ldr	r2, [sp, #36]
  2ab9b2:	2380      	movs	r3, #128
  2ab9b4:	061b      	lsls	r3, r3, #24
  2ab9b6:	6050      	str	r0, [r2, #4]
  2ab9b8:	6093      	str	r3, [r2, #8]
  2ab9ba:	9b0b      	ldr	r3, [sp, #44]
  2ab9bc:	2000      	movs	r0, #0
  2ab9be:	4659      	mov	r1, fp
  2ab9c0:	9300      	str	r3, [sp, #0]
  2ab9c2:	9001      	str	r0, [sp, #4]
  2ab9c4:	9102      	str	r1, [sp, #8]
  2ab9c6:	9003      	str	r0, [sp, #12]
  2ab9c8:	9004      	str	r0, [sp, #16]
  2ab9ca:	9005      	str	r0, [sp, #20]
  2ab9cc:	9908      	ldr	r1, [sp, #32]
  2ab9ce:	980d      	ldr	r0, [sp, #52]
  2ab9d0:	9a09      	ldr	r2, [sp, #36]
  2ab9d2:	2300      	movs	r3, #0
  2ab9d4:	f7f4 f90e 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2ab9d8:	9008      	str	r0, [sp, #32]
  2ab9da:	2800      	cmp	r0, #0
  2ab9dc:	d000      	beq.n	2ab9e0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xec8>
  2ab9de:	e126      	b.n	2abc2e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1116>
  2ab9e0:	e01a      	b.n	2aba18 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xf00>
  2ab9e2:	46c0      	nop			(mov r8, r8)
  2ab9e4:	00002844 	.word	0x00002844
  2ab9e8:	00000459 	.word	0x00000459
  2ab9ec:	0000045a 	.word	0x0000045a
  2ab9f0:	00000461 	.word	0x00000461
  2ab9f4:	43520000 	.word	0x43520000
  2ab9f8:	42c80000 	.word	0x42c80000
  2ab9fc:	42200000 	.word	0x42200000
  2aba00:	3f34fdf4 	.word	0x3f34fdf4
  2aba04:	bf34fdf4 	.word	0xbf34fdf4
  2aba08:	7fffffff 	.word	0x7fffffff
  2aba0c:	3e19999a 	.word	0x3e19999a
  2aba10:	42f00000 	.word	0x42f00000
  2aba14:	43200000 	.word	0x43200000
  2aba18:	464a      	mov	r2, r9
  2aba1a:	20c3      	movs	r0, #195
  2aba1c:	6813      	ldr	r3, [r2, #0]
  2aba1e:	0080      	lsls	r0, r0, #2
  2aba20:	4468      	add	r0, sp
  2aba22:	9009      	str	r0, [sp, #36]
  2aba24:	1d19      	adds	r1, r3, #4
  2aba26:	685b      	ldr	r3, [r3, #4]
  2aba28:	6ddb      	ldr	r3, [r3, #92]
  2aba2a:	4798      	blx	r3
  2aba2c:	2100      	movs	r1, #0
  2aba2e:	98c3      	ldr	r0, [sp, #780]
  2aba30:	f7d3 ead4 	blx	27efdc <_stack+0x1fefdc>
  2aba34:	993c      	ldr	r1, [sp, #240]
  2aba36:	f7d2 ef36 	blx	27e8a4 <_stack+0x1fe8a4>
  2aba3a:	9909      	ldr	r1, [sp, #36]
  2aba3c:	900b      	str	r0, [sp, #44]
  2aba3e:	6848      	ldr	r0, [r1, #4]
  2aba40:	2100      	movs	r1, #0
  2aba42:	f7d3 eacc 	blx	27efdc <_stack+0x1fefdc>
  2aba46:	465a      	mov	r2, fp
  2aba48:	6851      	ldr	r1, [r2, #4]
  2aba4a:	f7d2 ef2c 	blx	27e8a4 <_stack+0x1fe8a4>
  2aba4e:	9b09      	ldr	r3, [sp, #36]
  2aba50:	900d      	str	r0, [sp, #52]
  2aba52:	980c      	ldr	r0, [sp, #48]
  2aba54:	6899      	ldr	r1, [r3, #8]
  2aba56:	f7d3 eac2 	blx	27efdc <_stack+0x1fefdc>
  2aba5a:	465a      	mov	r2, fp
  2aba5c:	6891      	ldr	r1, [r2, #8]
  2aba5e:	f7d2 ef22 	blx	27e8a4 <_stack+0x1fe8a4>
  2aba62:	4683      	mov	fp, r0
  2aba64:	980b      	ldr	r0, [sp, #44]
  2aba66:	1c01      	adds	r1, r0, #0
  2aba68:	f7d3 eb90 	blx	27f18c <_stack+0x1ff18c>
  2aba6c:	9009      	str	r0, [sp, #36]
  2aba6e:	980d      	ldr	r0, [sp, #52]
  2aba70:	1c01      	adds	r1, r0, #0
  2aba72:	f7d3 eb8c 	blx	27f18c <_stack+0x1ff18c>
  2aba76:	1c01      	adds	r1, r0, #0
  2aba78:	9809      	ldr	r0, [sp, #36]
  2aba7a:	f7d3 eab0 	blx	27efdc <_stack+0x1fefdc>
  2aba7e:	4659      	mov	r1, fp
  2aba80:	9009      	str	r0, [sp, #36]
  2aba82:	4658      	mov	r0, fp
  2aba84:	f7d3 eb82 	blx	27f18c <_stack+0x1ff18c>
  2aba88:	1c01      	adds	r1, r0, #0
  2aba8a:	9809      	ldr	r0, [sp, #36]
  2aba8c:	f7d3 eaa6 	blx	27efdc <_stack+0x1fefdc>
  2aba90:	49ee      	ldr	r1, [pc, #952]	(2abe4c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1334>)
  2aba92:	f7d2 eed2 	blx	27e838 <_stack+0x1fe838>
  2aba96:	2800      	cmp	r0, #0
  2aba98:	d101      	bne.n	2aba9e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xf86>
  2aba9a:	f7ff faa9 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2aba9e:	4648      	mov	r0, r9
  2abaa0:	6803      	ldr	r3, [r0, #0]
  2abaa2:	22c0      	movs	r2, #192
  2abaa4:	0092      	lsls	r2, r2, #2
  2abaa6:	1d19      	adds	r1, r3, #4
  2abaa8:	9109      	str	r1, [sp, #36]
  2abaaa:	685b      	ldr	r3, [r3, #4]
  2abaac:	446a      	add	r2, sp
  2abaae:	1c10      	adds	r0, r2, #0
  2abab0:	6ddb      	ldr	r3, [r3, #92]
  2abab2:	4693      	mov	fp, r2
  2abab4:	4798      	blx	r3
  2abab6:	98c0      	ldr	r0, [sp, #768]
  2abab8:	2100      	movs	r1, #0
  2ababa:	f7d3 ea90 	blx	27efdc <_stack+0x1fefdc>
  2ababe:	465b      	mov	r3, fp
  2abac0:	900d      	str	r0, [sp, #52]
  2abac2:	6858      	ldr	r0, [r3, #4]
  2abac4:	2100      	movs	r1, #0
  2abac6:	f7d3 ea8a 	blx	27efdc <_stack+0x1fefdc>
  2abaca:	465a      	mov	r2, fp
  2abacc:	900e      	str	r0, [sp, #56]
  2abace:	6891      	ldr	r1, [r2, #8]
  2abad0:	980c      	ldr	r0, [sp, #48]
  2abad2:	f7d3 ea84 	blx	27efdc <_stack+0x1fefdc>
  2abad6:	23bd      	movs	r3, #189
  2abad8:	009b      	lsls	r3, r3, #2
  2abada:	446b      	add	r3, sp
  2abadc:	900c      	str	r0, [sp, #48]
  2abade:	49dc      	ldr	r1, [pc, #880]	(2abe50 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1338>)
  2abae0:	69a8      	ldr	r0, [r5, #24]
  2abae2:	469b      	mov	fp, r3
  2abae4:	f7d3 eb52 	blx	27f18c <_stack+0x1ff18c>
  2abae8:	1c01      	adds	r1, r0, #0
  2abaea:	980d      	ldr	r0, [sp, #52]
  2abaec:	f7d2 eeda 	blx	27e8a4 <_stack+0x1fe8a4>
  2abaf0:	49d7      	ldr	r1, [pc, #860]	(2abe50 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1338>)
  2abaf2:	90bd      	str	r0, [sp, #756]
  2abaf4:	69e8      	ldr	r0, [r5, #28]
  2abaf6:	f7d3 eb4a 	blx	27f18c <_stack+0x1ff18c>
  2abafa:	1c01      	adds	r1, r0, #0
  2abafc:	980e      	ldr	r0, [sp, #56]
  2abafe:	f7d2 eed2 	blx	27e8a4 <_stack+0x1fe8a4>
  2abb02:	4659      	mov	r1, fp
  2abb04:	6048      	str	r0, [r1, #4]
  2abb06:	9a0c      	ldr	r2, [sp, #48]
  2abb08:	4648      	mov	r0, r9
  2abb0a:	6803      	ldr	r3, [r0, #0]
  2abb0c:	608a      	str	r2, [r1, #8]
  2abb0e:	685a      	ldr	r2, [r3, #4]
  2abb10:	1d18      	adds	r0, r3, #4
  2abb12:	239c      	movs	r3, #156
  2abb14:	58d3      	ldr	r3, [r2, r3]
  2abb16:	4798      	blx	r3
  2abb18:	1c03      	adds	r3, r0, #0
  2abb1a:	6899      	ldr	r1, [r3, #8]
  2abb1c:	6940      	ldr	r0, [r0, #20]
  2abb1e:	f7d2 eec2 	blx	27e8a4 <_stack+0x1fe8a4>
  2abb22:	2100      	movs	r1, #0
  2abb24:	aaba      	add	r2, sp, #744
  2abb26:	6051      	str	r1, [r2, #4]
  2abb28:	6090      	str	r0, [r2, #8]
  2abb2a:	9b08      	ldr	r3, [sp, #32]
  2abb2c:	91ba      	str	r1, [sp, #744]
  2abb2e:	9809      	ldr	r0, [sp, #36]
  2abb30:	9300      	str	r3, [sp, #0]
  2abb32:	9301      	str	r3, [sp, #4]
  2abb34:	9302      	str	r3, [sp, #8]
  2abb36:	9303      	str	r3, [sp, #12]
  2abb38:	9304      	str	r3, [sp, #16]
  2abb3a:	9305      	str	r3, [sp, #20]
  2abb3c:	4659      	mov	r1, fp
  2abb3e:	2300      	movs	r3, #0
  2abb40:	f7f4 f858 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2abb44:	2800      	cmp	r0, #0
  2abb46:	d101      	bne.n	2abb4c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1034>
  2abb48:	f7ff fa52 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2abb4c:	4649      	mov	r1, r9
  2abb4e:	6808      	ldr	r0, [r1, #0]
  2abb50:	3004      	adds	r0, #4
  2abb52:	f061 fd79 	bl	30d648 <_ZN9Character8canClimbEv>
  2abb56:	2800      	cmp	r0, #0
  2abb58:	d101      	bne.n	2abb5e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1046>
  2abb5a:	f7ff fa49 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2abb5e:	9a0a      	ldr	r2, [sp, #40]
  2abb60:	69a9      	ldr	r1, [r5, #24]
  2abb62:	58a3      	ldr	r3, [r4, r2]
  2abb64:	aab7      	add	r2, sp, #732
  2abb66:	91b7      	str	r1, [sp, #732]
  2abb68:	6818      	ldr	r0, [r3, #0]
  2abb6a:	69eb      	ldr	r3, [r5, #28]
  2abb6c:	1c39      	adds	r1, r7, #0
  2abb6e:	3004      	adds	r0, #4
  2abb70:	6053      	str	r3, [r2, #4]
  2abb72:	2300      	movs	r3, #0
  2abb74:	6093      	str	r3, [r2, #8]
  2abb76:	f061 fc97 	bl	30d4a8 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE>
  2abb7a:	4bb6      	ldr	r3, [pc, #728]	(2abe54 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x133c>)
  2abb7c:	f7ff fa39 	bl	2aaff2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4da>
  2abb80:	2a00      	cmp	r2, #0
  2abb82:	d101      	bne.n	2abb88 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1070>
  2abb84:	f7ff f9c5 	bl	2aaf12 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3fa>
  2abb88:	4bb2      	ldr	r3, [pc, #712]	(2abe54 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x133c>)
  2abb8a:	4650      	mov	r0, sl
  2abb8c:	58e2      	ldr	r2, [r4, r3]
  2abb8e:	2324      	movs	r3, #36
  2abb90:	5cc3      	ldrb	r3, [r0, r3]
  2abb92:	56d3      	ldrsb	r3, [r2, r3]
  2abb94:	2b08      	cmp	r3, #8
  2abb96:	d001      	beq.n	2abb9c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1084>
  2abb98:	f7ff f9bb 	bl	2aaf12 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3fa>
  2abb9c:	4bae      	ldr	r3, [pc, #696]	(2abe58 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1340>)
  2abb9e:	5cc3      	ldrb	r3, [r0, r3]
  2abba0:	2b00      	cmp	r3, #0
  2abba2:	d101      	bne.n	2abba8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1090>
  2abba4:	f7ff f9b5 	bl	2aaf12 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3fa>
  2abba8:	69eb      	ldr	r3, [r5, #28]
  2abbaa:	69aa      	ldr	r2, [r5, #24]
  2abbac:	a927      	add	r1, sp, #156
  2abbae:	604b      	str	r3, [r1, #4]
  2abbb0:	2300      	movs	r3, #0
  2abbb2:	608b      	str	r3, [r1, #8]
  2abbb4:	9227      	str	r2, [sp, #156]
  2abbb6:	f060 fddb 	bl	30c770 <_ZN9Character11roundCornerERKN6glitch4core8vector3dIfEE>
  2abbba:	f7ff f9aa 	bl	2aaf12 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x3fa>
  2abbbe:	4ba7      	ldr	r3, [pc, #668]	(2abe5c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1344>)
  2abbc0:	18e4      	adds	r4, r4, r3
  2abbc2:	6a63      	ldr	r3, [r4, #36]
  2abbc4:	3301      	adds	r3, #1
  2abbc6:	6263      	str	r3, [r4, #36]
  2abbc8:	f7ff f9c0 	bl	2aaf4c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x434>
  2abbcc:	4640      	mov	r0, r8
  2abbce:	2101      	movs	r1, #1
  2abbd0:	f09c f97a 	bl	347ec8 <_ZN7Vehicle16persistCollisionEi>
  2abbd4:	f7ff f9f2 	bl	2aafbc <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4a4>
  2abbd8:	6830      	ldr	r0, [r6, #0]
  2abbda:	f060 fc49 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2abbde:	2800      	cmp	r0, #0
  2abbe0:	d101      	bne.n	2abbe6 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10ce>
  2abbe2:	f7ff f802 	bl	2aabea <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xd2>
  2abbe6:	6838      	ldr	r0, [r7, #0]
  2abbe8:	f7f1 fdc4 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2abbec:	2800      	cmp	r0, #0
  2abbee:	d101      	bne.n	2abbf4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x10dc>
  2abbf0:	f7fe fffb 	bl	2aabea <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xd2>
  2abbf4:	6832      	ldr	r2, [r6, #0]
  2abbf6:	980a      	ldr	r0, [sp, #40]
  2abbf8:	2180      	movs	r1, #128
  2abbfa:	4693      	mov	fp, r2
  2abbfc:	9a08      	ldr	r2, [sp, #32]
  2abbfe:	683f      	ldr	r7, [r7, #0]
  2abc00:	0609      	lsls	r1, r1, #24
  2abc02:	1843      	adds	r3, r0, r1
  2abc04:	930a      	str	r3, [sp, #40]
  2abc06:	1853      	adds	r3, r2, r1
  2abc08:	9308      	str	r3, [sp, #32]
  2abc0a:	46b9      	mov	r9, r7
  2abc0c:	9b09      	ldr	r3, [sp, #36]
  2abc0e:	f7ff f803 	bl	2aac18 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x100>
  2abc12:	4640      	mov	r0, r8
  2abc14:	f7f1 fe14 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2abc18:	2800      	cmp	r0, #0
  2abc1a:	d103      	bne.n	2abc24 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x110c>
  2abc1c:	686b      	ldr	r3, [r5, #4]
  2abc1e:	5d1b      	ldrb	r3, [r3, r4]
  2abc20:	f7ff f9f3 	bl	2ab00a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4f2>
  2abc24:	4650      	mov	r0, sl
  2abc26:	2102      	movs	r1, #2
  2abc28:	f09c f94e 	bl	347ec8 <_ZN7Vehicle16persistCollisionEi>
  2abc2c:	e7f6      	b.n	2abc1c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1104>
  2abc2e:	464b      	mov	r3, r9
  2abc30:	6818      	ldr	r0, [r3, #0]
  2abc32:	3004      	adds	r0, #4
  2abc34:	f061 fd08 	bl	30d648 <_ZN9Character8canClimbEv>
  2abc38:	2800      	cmp	r0, #0
  2abc3a:	d101      	bne.n	2abc40 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1128>
  2abc3c:	f7ff f9d8 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2abc40:	980f      	ldr	r0, [sp, #60]
  2abc42:	4987      	ldr	r1, [pc, #540]	(2abe60 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1348>)
  2abc44:	f7d3 e8c2 	blx	27edcc <_stack+0x1fedcc>
  2abc48:	2800      	cmp	r0, #0
  2abc4a:	d000      	beq.n	2abc4e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1136>
  2abc4c:	e10e      	b.n	2abe6c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1354>
  2abc4e:	9a0a      	ldr	r2, [sp, #40]
  2abc50:	2199      	movs	r1, #153
  2abc52:	0089      	lsls	r1, r1, #2
  2abc54:	58a2      	ldr	r2, [r4, r2]
  2abc56:	4469      	add	r1, sp
  2abc58:	468b      	mov	fp, r1
  2abc5a:	6813      	ldr	r3, [r2, #0]
  2abc5c:	4691      	mov	r9, r2
  2abc5e:	1d18      	adds	r0, r3, #4
  2abc60:	9008      	str	r0, [sp, #32]
  2abc62:	685b      	ldr	r3, [r3, #4]
  2abc64:	1c08      	adds	r0, r1, #0
  2abc66:	9908      	ldr	r1, [sp, #32]
  2abc68:	6ddb      	ldr	r3, [r3, #92]
  2abc6a:	4798      	blx	r3
  2abc6c:	9899      	ldr	r0, [sp, #612]
  2abc6e:	2100      	movs	r1, #0
  2abc70:	f7d3 e9b4 	blx	27efdc <_stack+0x1fefdc>
  2abc74:	465a      	mov	r2, fp
  2abc76:	900b      	str	r0, [sp, #44]
  2abc78:	6850      	ldr	r0, [r2, #4]
  2abc7a:	2100      	movs	r1, #0
  2abc7c:	f7d3 e9ae 	blx	27efdc <_stack+0x1fefdc>
  2abc80:	465b      	mov	r3, fp
  2abc82:	900d      	str	r0, [sp, #52]
  2abc84:	6899      	ldr	r1, [r3, #8]
  2abc86:	980c      	ldr	r0, [sp, #48]
  2abc88:	f7d3 e9a8 	blx	27efdc <_stack+0x1fefdc>
  2abc8c:	2196      	movs	r1, #150
  2abc8e:	0089      	lsls	r1, r1, #2
  2abc90:	4469      	add	r1, sp
  2abc92:	4683      	mov	fp, r0
  2abc94:	910a      	str	r1, [sp, #40]
  2abc96:	69a8      	ldr	r0, [r5, #24]
  2abc98:	496d      	ldr	r1, [pc, #436]	(2abe50 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1338>)
  2abc9a:	f7d3 ea78 	blx	27f18c <_stack+0x1ff18c>
  2abc9e:	1c01      	adds	r1, r0, #0
  2abca0:	980b      	ldr	r0, [sp, #44]
  2abca2:	f7d2 ee00 	blx	27e8a4 <_stack+0x1fe8a4>
  2abca6:	496a      	ldr	r1, [pc, #424]	(2abe50 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1338>)
  2abca8:	9096      	str	r0, [sp, #600]
  2abcaa:	69e8      	ldr	r0, [r5, #28]
  2abcac:	f7d3 ea6e 	blx	27f18c <_stack+0x1ff18c>
  2abcb0:	1c01      	adds	r1, r0, #0
  2abcb2:	980d      	ldr	r0, [sp, #52]
  2abcb4:	f7d2 edf6 	blx	27e8a4 <_stack+0x1fe8a4>
  2abcb8:	9a0a      	ldr	r2, [sp, #40]
  2abcba:	465b      	mov	r3, fp
  2abcbc:	6050      	str	r0, [r2, #4]
  2abcbe:	4648      	mov	r0, r9
  2abcc0:	6093      	str	r3, [r2, #8]
  2abcc2:	6803      	ldr	r3, [r0, #0]
  2abcc4:	685a      	ldr	r2, [r3, #4]
  2abcc6:	1d18      	adds	r0, r3, #4
  2abcc8:	239c      	movs	r3, #156
  2abcca:	58d3      	ldr	r3, [r2, r3]
  2abccc:	4798      	blx	r3
  2abcce:	1c03      	adds	r3, r0, #0
  2abcd0:	6899      	ldr	r1, [r3, #8]
  2abcd2:	6940      	ldr	r0, [r0, #20]
  2abcd4:	f7d2 ede6 	blx	27e8a4 <_stack+0x1fe8a4>
  2abcd8:	2100      	movs	r1, #0
  2abcda:	aa93      	add	r2, sp, #588
  2abcdc:	6051      	str	r1, [r2, #4]
  2abcde:	6090      	str	r0, [r2, #8]
  2abce0:	2300      	movs	r3, #0
  2abce2:	468b      	mov	fp, r1
  2abce4:	9193      	str	r1, [sp, #588]
  2abce6:	9808      	ldr	r0, [sp, #32]
  2abce8:	990a      	ldr	r1, [sp, #40]
  2abcea:	9300      	str	r3, [sp, #0]
  2abcec:	9301      	str	r3, [sp, #4]
  2abcee:	9302      	str	r3, [sp, #8]
  2abcf0:	9303      	str	r3, [sp, #12]
  2abcf2:	9304      	str	r3, [sp, #16]
  2abcf4:	9305      	str	r3, [sp, #20]
  2abcf6:	f7f3 ff7d 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2abcfa:	2800      	cmp	r0, #0
  2abcfc:	d101      	bne.n	2abd02 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x11ea>
  2abcfe:	f7ff f977 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2abd02:	69eb      	ldr	r3, [r5, #28]
  2abd04:	4649      	mov	r1, r9
  2abd06:	6808      	ldr	r0, [r1, #0]
  2abd08:	69a9      	ldr	r1, [r5, #24]
  2abd0a:	aa90      	add	r2, sp, #576
  2abd0c:	6053      	str	r3, [r2, #4]
  2abd0e:	465b      	mov	r3, fp
  2abd10:	9190      	str	r1, [sp, #576]
  2abd12:	3004      	adds	r0, #4
  2abd14:	6093      	str	r3, [r2, #8]
  2abd16:	1c39      	adds	r1, r7, #0
  2abd18:	f061 fbc6 	bl	30d4a8 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE>
  2abd1c:	f7ff f968 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2abd20:	464b      	mov	r3, r9
  2abd22:	6818      	ldr	r0, [r3, #0]
  2abd24:	3004      	adds	r0, #4
  2abd26:	f061 fc8f 	bl	30d648 <_ZN9Character8canClimbEv>
  2abd2a:	2800      	cmp	r0, #0
  2abd2c:	d101      	bne.n	2abd32 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x121a>
  2abd2e:	f7fe ff39 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2abd32:	980f      	ldr	r0, [sp, #60]
  2abd34:	494a      	ldr	r1, [pc, #296]	(2abe60 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1348>)
  2abd36:	f7d3 e84a 	blx	27edcc <_stack+0x1fedcc>
  2abd3a:	2800      	cmp	r0, #0
  2abd3c:	d000      	beq.n	2abd40 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1228>
  2abd3e:	e14f      	b.n	2abfe0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x14c8>
  2abd40:	9a0a      	ldr	r2, [sp, #40]
  2abd42:	2190      	movs	r1, #144
  2abd44:	0049      	lsls	r1, r1, #1
  2abd46:	58a2      	ldr	r2, [r4, r2]
  2abd48:	4469      	add	r1, sp
  2abd4a:	468b      	mov	fp, r1
  2abd4c:	6813      	ldr	r3, [r2, #0]
  2abd4e:	4691      	mov	r9, r2
  2abd50:	1d18      	adds	r0, r3, #4
  2abd52:	900a      	str	r0, [sp, #40]
  2abd54:	685b      	ldr	r3, [r3, #4]
  2abd56:	1c08      	adds	r0, r1, #0
  2abd58:	990a      	ldr	r1, [sp, #40]
  2abd5a:	6ddb      	ldr	r3, [r3, #92]
  2abd5c:	4798      	blx	r3
  2abd5e:	9848      	ldr	r0, [sp, #288]
  2abd60:	2100      	movs	r1, #0
  2abd62:	f7d3 e93c 	blx	27efdc <_stack+0x1fefdc>
  2abd66:	465a      	mov	r2, fp
  2abd68:	9009      	str	r0, [sp, #36]
  2abd6a:	6850      	ldr	r0, [r2, #4]
  2abd6c:	2100      	movs	r1, #0
  2abd6e:	f7d3 e936 	blx	27efdc <_stack+0x1fefdc>
  2abd72:	465b      	mov	r3, fp
  2abd74:	900b      	str	r0, [sp, #44]
  2abd76:	6899      	ldr	r1, [r3, #8]
  2abd78:	980c      	ldr	r0, [sp, #48]
  2abd7a:	f7d3 e930 	blx	27efdc <_stack+0x1fefdc>
  2abd7e:	218a      	movs	r1, #138
  2abd80:	0049      	lsls	r1, r1, #1
  2abd82:	4469      	add	r1, sp
  2abd84:	468b      	mov	fp, r1
  2abd86:	900c      	str	r0, [sp, #48]
  2abd88:	4931      	ldr	r1, [pc, #196]	(2abe50 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1338>)
  2abd8a:	69a8      	ldr	r0, [r5, #24]
  2abd8c:	f7d3 e9fe 	blx	27f18c <_stack+0x1ff18c>
  2abd90:	1c01      	adds	r1, r0, #0
  2abd92:	9809      	ldr	r0, [sp, #36]
  2abd94:	f7d2 ed86 	blx	27e8a4 <_stack+0x1fe8a4>
  2abd98:	492d      	ldr	r1, [pc, #180]	(2abe50 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1338>)
  2abd9a:	9045      	str	r0, [sp, #276]
  2abd9c:	69e8      	ldr	r0, [r5, #28]
  2abd9e:	f7d3 e9f6 	blx	27f18c <_stack+0x1ff18c>
  2abda2:	1c01      	adds	r1, r0, #0
  2abda4:	980b      	ldr	r0, [sp, #44]
  2abda6:	f7d2 ed7e 	blx	27e8a4 <_stack+0x1fe8a4>
  2abdaa:	465a      	mov	r2, fp
  2abdac:	6050      	str	r0, [r2, #4]
  2abdae:	9b0c      	ldr	r3, [sp, #48]
  2abdb0:	4648      	mov	r0, r9
  2abdb2:	6093      	str	r3, [r2, #8]
  2abdb4:	6803      	ldr	r3, [r0, #0]
  2abdb6:	685a      	ldr	r2, [r3, #4]
  2abdb8:	1d18      	adds	r0, r3, #4
  2abdba:	239c      	movs	r3, #156
  2abdbc:	58d3      	ldr	r3, [r2, r3]
  2abdbe:	4798      	blx	r3
  2abdc0:	1c03      	adds	r3, r0, #0
  2abdc2:	6899      	ldr	r1, [r3, #8]
  2abdc4:	6940      	ldr	r0, [r0, #20]
  2abdc6:	f7d2 ed6e 	blx	27e8a4 <_stack+0x1fe8a4>
  2abdca:	2100      	movs	r1, #0
  2abdcc:	aa42      	add	r2, sp, #264
  2abdce:	6051      	str	r1, [r2, #4]
  2abdd0:	6090      	str	r0, [r2, #8]
  2abdd2:	2300      	movs	r3, #0
  2abdd4:	9142      	str	r1, [sp, #264]
  2abdd6:	980a      	ldr	r0, [sp, #40]
  2abdd8:	4659      	mov	r1, fp
  2abdda:	9300      	str	r3, [sp, #0]
  2abddc:	9301      	str	r3, [sp, #4]
  2abdde:	9302      	str	r3, [sp, #8]
  2abde0:	9303      	str	r3, [sp, #12]
  2abde2:	9304      	str	r3, [sp, #16]
  2abde4:	9305      	str	r3, [sp, #20]
  2abde6:	f7f3 ff05 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2abdea:	2800      	cmp	r0, #0
  2abdec:	d101      	bne.n	2abdf2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x12da>
  2abdee:	f7fe fed9 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2abdf2:	4649      	mov	r1, r9
  2abdf4:	6808      	ldr	r0, [r1, #0]
  2abdf6:	69a9      	ldr	r1, [r5, #24]
  2abdf8:	69eb      	ldr	r3, [r5, #28]
  2abdfa:	3004      	adds	r0, #4
  2abdfc:	aa3f      	add	r2, sp, #252
  2abdfe:	913f      	str	r1, [sp, #252]
  2abe00:	f7ff fc03 	bl	2ab60a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xaf2>
  2abe04:	4817      	ldr	r0, [pc, #92]	(2abe64 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x134c>)
  2abe06:	5823      	ldr	r3, [r4, r0]
  2abe08:	900a      	str	r0, [sp, #40]
  2abe0a:	6818      	ldr	r0, [r3, #0]
  2abe0c:	3004      	adds	r0, #4
  2abe0e:	f060 f999 	bl	30c144 <_ZNK9Character9isInWaterEv>
  2abe12:	2800      	cmp	r0, #0
  2abe14:	d100      	bne.n	2abe18 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1300>
  2abe16:	e41c      	b.n	2ab652 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb3a>
  2abe18:	f7ff f8ea 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2abe1c:	4811      	ldr	r0, [pc, #68]	(2abe64 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x134c>)
  2abe1e:	5823      	ldr	r3, [r4, r0]
  2abe20:	900a      	str	r0, [sp, #40]
  2abe22:	6818      	ldr	r0, [r3, #0]
  2abe24:	3004      	adds	r0, #4
  2abe26:	f060 f98d 	bl	30c144 <_ZNK9Character9isInWaterEv>
  2abe2a:	2800      	cmp	r0, #0
  2abe2c:	d001      	beq.n	2abe32 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x131a>
  2abe2e:	f7fe feb9 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2abe32:	f7ff f95d 	bl	2ab0f0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x5d8>
  2abe36:	480c      	ldr	r0, [pc, #48]	(2abe68 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1350>)
  2abe38:	2100      	movs	r1, #0
  2abe3a:	910e      	str	r1, [sp, #56]
  2abe3c:	9009      	str	r0, [sp, #36]
  2abe3e:	f7ff f984 	bl	2ab14a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x632>
  2abe42:	4809      	ldr	r0, [pc, #36]	(2abe68 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1350>)
  2abe44:	2100      	movs	r1, #0
  2abe46:	910e      	str	r1, [sp, #56]
  2abe48:	9009      	str	r0, [sp, #36]
  2abe4a:	e42e      	b.n	2ab6aa <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xb92>
  2abe4c:	45c80000 	.word	0x45c80000
  2abe50:	42a00000 	.word	0x42a00000
  2abe54:	000005a4 	.word	0x000005a4
  2abe58:	00000452 	.word	0x00000452
  2abe5c:	0042dde0 	.word	0x0042dde0
  2abe60:	3f8ccccd 	.word	0x3f8ccccd
  2abe64:	00002844 	.word	0x00002844
  2abe68:	42dc0000 	.word	0x42dc0000
  2abe6c:	4648      	mov	r0, r9
  2abe6e:	6803      	ldr	r3, [r0, #0]
  2abe70:	22b4      	movs	r2, #180
  2abe72:	0092      	lsls	r2, r2, #2
  2abe74:	1d19      	adds	r1, r3, #4
  2abe76:	9108      	str	r1, [sp, #32]
  2abe78:	685b      	ldr	r3, [r3, #4]
  2abe7a:	446a      	add	r2, sp
  2abe7c:	1c10      	adds	r0, r2, #0
  2abe7e:	6ddb      	ldr	r3, [r3, #92]
  2abe80:	4691      	mov	r9, r2
  2abe82:	4798      	blx	r3
  2abe84:	2100      	movs	r1, #0
  2abe86:	98b4      	ldr	r0, [sp, #720]
  2abe88:	f7d3 e8a8 	blx	27efdc <_stack+0x1fefdc>
  2abe8c:	464b      	mov	r3, r9
  2abe8e:	900d      	str	r0, [sp, #52]
  2abe90:	6858      	ldr	r0, [r3, #4]
  2abe92:	2100      	movs	r1, #0
  2abe94:	f7d3 e8a2 	blx	27efdc <_stack+0x1fefdc>
  2abe98:	4649      	mov	r1, r9
  2abe9a:	900e      	str	r0, [sp, #56]
  2abe9c:	6888      	ldr	r0, [r1, #8]
  2abe9e:	49e0      	ldr	r1, [pc, #896]	(2ac220 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1708>)
  2abea0:	f7d3 e89c 	blx	27efdc <_stack+0x1fefdc>
  2abea4:	22b1      	movs	r2, #177
  2abea6:	0092      	lsls	r2, r2, #2
  2abea8:	446a      	add	r2, sp
  2abeaa:	900f      	str	r0, [sp, #60]
  2abeac:	49dd      	ldr	r1, [pc, #884]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2abeae:	69a8      	ldr	r0, [r5, #24]
  2abeb0:	4691      	mov	r9, r2
  2abeb2:	f7d3 e96c 	blx	27f18c <_stack+0x1ff18c>
  2abeb6:	1c01      	adds	r1, r0, #0
  2abeb8:	980d      	ldr	r0, [sp, #52]
  2abeba:	f7d2 ecf4 	blx	27e8a4 <_stack+0x1fe8a4>
  2abebe:	49d9      	ldr	r1, [pc, #868]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2abec0:	90b1      	str	r0, [sp, #708]
  2abec2:	69e8      	ldr	r0, [r5, #28]
  2abec4:	f7d3 e962 	blx	27f18c <_stack+0x1ff18c>
  2abec8:	1c01      	adds	r1, r0, #0
  2abeca:	980e      	ldr	r0, [sp, #56]
  2abecc:	f7d2 ecea 	blx	27e8a4 <_stack+0x1fe8a4>
  2abed0:	464b      	mov	r3, r9
  2abed2:	6058      	str	r0, [r3, #4]
  2abed4:	980f      	ldr	r0, [sp, #60]
  2abed6:	aaae      	add	r2, sp, #696
  2abed8:	2100      	movs	r1, #0
  2abeda:	6098      	str	r0, [r3, #8]
  2abedc:	4bd2      	ldr	r3, [pc, #840]	(2ac228 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1710>)
  2abede:	6051      	str	r1, [r2, #4]
  2abee0:	2000      	movs	r0, #0
  2abee2:	93ae      	str	r3, [sp, #696]
  2abee4:	4bd1      	ldr	r3, [pc, #836]	(2ac22c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1714>)
  2abee6:	4659      	mov	r1, fp
  2abee8:	6093      	str	r3, [r2, #8]
  2abeea:	9b0b      	ldr	r3, [sp, #44]
  2abeec:	9001      	str	r0, [sp, #4]
  2abeee:	9102      	str	r1, [sp, #8]
  2abef0:	9300      	str	r3, [sp, #0]
  2abef2:	9003      	str	r0, [sp, #12]
  2abef4:	9004      	str	r0, [sp, #16]
  2abef6:	9005      	str	r0, [sp, #20]
  2abef8:	4649      	mov	r1, r9
  2abefa:	9808      	ldr	r0, [sp, #32]
  2abefc:	2300      	movs	r3, #0
  2abefe:	f7f3 fe79 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2abf02:	2800      	cmp	r0, #0
  2abf04:	d000      	beq.n	2abf08 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x13f0>
  2abf06:	e6a2      	b.n	2abc4e <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1136>
  2abf08:	9a0a      	ldr	r2, [sp, #40]
  2abf0a:	20ab      	movs	r0, #171
  2abf0c:	0080      	lsls	r0, r0, #2
  2abf0e:	58a2      	ldr	r2, [r4, r2]
  2abf10:	4468      	add	r0, sp
  2abf12:	900a      	str	r0, [sp, #40]
  2abf14:	6813      	ldr	r3, [r2, #0]
  2abf16:	4691      	mov	r9, r2
  2abf18:	1d19      	adds	r1, r3, #4
  2abf1a:	685b      	ldr	r3, [r3, #4]
  2abf1c:	6ddb      	ldr	r3, [r3, #92]
  2abf1e:	4798      	blx	r3
  2abf20:	2100      	movs	r1, #0
  2abf22:	98ab      	ldr	r0, [sp, #684]
  2abf24:	f7d3 e85a 	blx	27efdc <_stack+0x1fefdc>
  2abf28:	990a      	ldr	r1, [sp, #40]
  2abf2a:	9009      	str	r0, [sp, #36]
  2abf2c:	6848      	ldr	r0, [r1, #4]
  2abf2e:	2100      	movs	r1, #0
  2abf30:	f7d3 e854 	blx	27efdc <_stack+0x1fefdc>
  2abf34:	9a0a      	ldr	r2, [sp, #40]
  2abf36:	900b      	str	r0, [sp, #44]
  2abf38:	49b9      	ldr	r1, [pc, #740]	(2ac220 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1708>)
  2abf3a:	6890      	ldr	r0, [r2, #8]
  2abf3c:	f7d3 e84e 	blx	27efdc <_stack+0x1fefdc>
  2abf40:	69ab      	ldr	r3, [r5, #24]
  2abf42:	900d      	str	r0, [sp, #52]
  2abf44:	69e8      	ldr	r0, [r5, #28]
  2abf46:	49b7      	ldr	r1, [pc, #732]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2abf48:	9308      	str	r3, [sp, #32]
  2abf4a:	900a      	str	r0, [sp, #40]
  2abf4c:	1c18      	adds	r0, r3, #0
  2abf4e:	f7d3 e91e 	blx	27f18c <_stack+0x1ff18c>
  2abf52:	1c01      	adds	r1, r0, #0
  2abf54:	9809      	ldr	r0, [sp, #36]
  2abf56:	f7d2 eca6 	blx	27e8a4 <_stack+0x1fe8a4>
  2abf5a:	993c      	ldr	r1, [sp, #240]
  2abf5c:	f7d2 eca2 	blx	27e8a4 <_stack+0x1fe8a4>
  2abf60:	49b0      	ldr	r1, [pc, #704]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2abf62:	9009      	str	r0, [sp, #36]
  2abf64:	980a      	ldr	r0, [sp, #40]
  2abf66:	f7d3 e912 	blx	27f18c <_stack+0x1ff18c>
  2abf6a:	1c01      	adds	r1, r0, #0
  2abf6c:	980b      	ldr	r0, [sp, #44]
  2abf6e:	f7d2 ec9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2abf72:	465a      	mov	r2, fp
  2abf74:	6851      	ldr	r1, [r2, #4]
  2abf76:	f7d2 ec96 	blx	27e8a4 <_stack+0x1fe8a4>
  2abf7a:	465b      	mov	r3, fp
  2abf7c:	6899      	ldr	r1, [r3, #8]
  2abf7e:	900b      	str	r0, [sp, #44]
  2abf80:	980d      	ldr	r0, [sp, #52]
  2abf82:	f7d2 ec90 	blx	27e8a4 <_stack+0x1fe8a4>
  2abf86:	4683      	mov	fp, r0
  2abf88:	9809      	ldr	r0, [sp, #36]
  2abf8a:	1c01      	adds	r1, r0, #0
  2abf8c:	f7d3 e8fe 	blx	27f18c <_stack+0x1ff18c>
  2abf90:	9009      	str	r0, [sp, #36]
  2abf92:	980b      	ldr	r0, [sp, #44]
  2abf94:	1c01      	adds	r1, r0, #0
  2abf96:	f7d3 e8fa 	blx	27f18c <_stack+0x1ff18c>
  2abf9a:	1c01      	adds	r1, r0, #0
  2abf9c:	9809      	ldr	r0, [sp, #36]
  2abf9e:	f7d3 e81e 	blx	27efdc <_stack+0x1fefdc>
  2abfa2:	4659      	mov	r1, fp
  2abfa4:	9009      	str	r0, [sp, #36]
  2abfa6:	4658      	mov	r0, fp
  2abfa8:	f7d3 e8f0 	blx	27f18c <_stack+0x1ff18c>
  2abfac:	1c01      	adds	r1, r0, #0
  2abfae:	9809      	ldr	r0, [sp, #36]
  2abfb0:	f7d3 e814 	blx	27efdc <_stack+0x1fefdc>
  2abfb4:	2100      	movs	r1, #0
  2abfb6:	468b      	mov	fp, r1
  2abfb8:	f7d2 ec3e 	blx	27e838 <_stack+0x1fe838>
  2abfbc:	2800      	cmp	r0, #0
  2abfbe:	d100      	bne.n	2abfc2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x14aa>
  2abfc0:	e0c7      	b.n	2ac152 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x163a>
  2abfc2:	9b08      	ldr	r3, [sp, #32]
  2abfc4:	464a      	mov	r2, r9
  2abfc6:	6810      	ldr	r0, [r2, #0]
  2abfc8:	9a0a      	ldr	r2, [sp, #40]
  2abfca:	a9a8      	add	r1, sp, #672
  2abfcc:	93a8      	str	r3, [sp, #672]
  2abfce:	465b      	mov	r3, fp
  2abfd0:	608b      	str	r3, [r1, #8]
  2abfd2:	3004      	adds	r0, #4
  2abfd4:	604a      	str	r2, [r1, #4]
  2abfd6:	f061 fabd 	bl	30d554 <_ZN9Character6hurdleEN6glitch4core8vector3dIfEE>
  2abfda:	4b95      	ldr	r3, [pc, #596]	(2ac230 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1718>)
  2abfdc:	f7ff f809 	bl	2aaff2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4da>
  2abfe0:	4648      	mov	r0, r9
  2abfe2:	6803      	ldr	r3, [r0, #0]
  2abfe4:	22c6      	movs	r2, #198
  2abfe6:	0052      	lsls	r2, r2, #1
  2abfe8:	1d19      	adds	r1, r3, #4
  2abfea:	9108      	str	r1, [sp, #32]
  2abfec:	685b      	ldr	r3, [r3, #4]
  2abfee:	446a      	add	r2, sp
  2abff0:	1c10      	adds	r0, r2, #0
  2abff2:	6ddb      	ldr	r3, [r3, #92]
  2abff4:	4691      	mov	r9, r2
  2abff6:	4798      	blx	r3
  2abff8:	2100      	movs	r1, #0
  2abffa:	9863      	ldr	r0, [sp, #396]
  2abffc:	f7d2 efee 	blx	27efdc <_stack+0x1fefdc>
  2ac000:	464b      	mov	r3, r9
  2ac002:	900d      	str	r0, [sp, #52]
  2ac004:	6858      	ldr	r0, [r3, #4]
  2ac006:	2100      	movs	r1, #0
  2ac008:	f7d2 efe8 	blx	27efdc <_stack+0x1fefdc>
  2ac00c:	4649      	mov	r1, r9
  2ac00e:	900e      	str	r0, [sp, #56]
  2ac010:	6888      	ldr	r0, [r1, #8]
  2ac012:	4983      	ldr	r1, [pc, #524]	(2ac220 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1708>)
  2ac014:	f7d2 efe2 	blx	27efdc <_stack+0x1fefdc>
  2ac018:	22c0      	movs	r2, #192
  2ac01a:	0052      	lsls	r2, r2, #1
  2ac01c:	446a      	add	r2, sp
  2ac01e:	900f      	str	r0, [sp, #60]
  2ac020:	4980      	ldr	r1, [pc, #512]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2ac022:	69a8      	ldr	r0, [r5, #24]
  2ac024:	4691      	mov	r9, r2
  2ac026:	f7d3 e8b2 	blx	27f18c <_stack+0x1ff18c>
  2ac02a:	1c01      	adds	r1, r0, #0
  2ac02c:	980d      	ldr	r0, [sp, #52]
  2ac02e:	f7d2 ec3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac032:	497c      	ldr	r1, [pc, #496]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2ac034:	9060      	str	r0, [sp, #384]
  2ac036:	69e8      	ldr	r0, [r5, #28]
  2ac038:	f7d3 e8a8 	blx	27f18c <_stack+0x1ff18c>
  2ac03c:	1c01      	adds	r1, r0, #0
  2ac03e:	980e      	ldr	r0, [sp, #56]
  2ac040:	f7d2 ec30 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac044:	464b      	mov	r3, r9
  2ac046:	6058      	str	r0, [r3, #4]
  2ac048:	980f      	ldr	r0, [sp, #60]
  2ac04a:	aa5d      	add	r2, sp, #372
  2ac04c:	2100      	movs	r1, #0
  2ac04e:	6098      	str	r0, [r3, #8]
  2ac050:	4b75      	ldr	r3, [pc, #468]	(2ac228 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1710>)
  2ac052:	6051      	str	r1, [r2, #4]
  2ac054:	2000      	movs	r0, #0
  2ac056:	935d      	str	r3, [sp, #372]
  2ac058:	4b74      	ldr	r3, [pc, #464]	(2ac22c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1714>)
  2ac05a:	4659      	mov	r1, fp
  2ac05c:	6093      	str	r3, [r2, #8]
  2ac05e:	9b0b      	ldr	r3, [sp, #44]
  2ac060:	9001      	str	r0, [sp, #4]
  2ac062:	9102      	str	r1, [sp, #8]
  2ac064:	9300      	str	r3, [sp, #0]
  2ac066:	9003      	str	r0, [sp, #12]
  2ac068:	9004      	str	r0, [sp, #16]
  2ac06a:	9005      	str	r0, [sp, #20]
  2ac06c:	4649      	mov	r1, r9
  2ac06e:	9808      	ldr	r0, [sp, #32]
  2ac070:	2300      	movs	r3, #0
  2ac072:	f7f3 fdbf 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2ac076:	2800      	cmp	r0, #0
  2ac078:	d000      	beq.n	2ac07c <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1564>
  2ac07a:	e661      	b.n	2abd40 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1228>
  2ac07c:	9a0a      	ldr	r2, [sp, #40]
  2ac07e:	4668      	mov	r0, sp
  2ac080:	3069      	adds	r0, #105
  2ac082:	58a2      	ldr	r2, [r4, r2]
  2ac084:	30ff      	adds	r0, #255
  2ac086:	900a      	str	r0, [sp, #40]
  2ac088:	6813      	ldr	r3, [r2, #0]
  2ac08a:	4691      	mov	r9, r2
  2ac08c:	1d19      	adds	r1, r3, #4
  2ac08e:	685b      	ldr	r3, [r3, #4]
  2ac090:	6ddb      	ldr	r3, [r3, #92]
  2ac092:	4798      	blx	r3
  2ac094:	2100      	movs	r1, #0
  2ac096:	985a      	ldr	r0, [sp, #360]
  2ac098:	f7d2 efa0 	blx	27efdc <_stack+0x1fefdc>
  2ac09c:	990a      	ldr	r1, [sp, #40]
  2ac09e:	9009      	str	r0, [sp, #36]
  2ac0a0:	6848      	ldr	r0, [r1, #4]
  2ac0a2:	2100      	movs	r1, #0
  2ac0a4:	f7d2 ef9a 	blx	27efdc <_stack+0x1fefdc>
  2ac0a8:	9a0a      	ldr	r2, [sp, #40]
  2ac0aa:	900b      	str	r0, [sp, #44]
  2ac0ac:	495c      	ldr	r1, [pc, #368]	(2ac220 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1708>)
  2ac0ae:	6890      	ldr	r0, [r2, #8]
  2ac0b0:	f7d2 ef94 	blx	27efdc <_stack+0x1fefdc>
  2ac0b4:	69ab      	ldr	r3, [r5, #24]
  2ac0b6:	900d      	str	r0, [sp, #52]
  2ac0b8:	69e8      	ldr	r0, [r5, #28]
  2ac0ba:	495a      	ldr	r1, [pc, #360]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2ac0bc:	9308      	str	r3, [sp, #32]
  2ac0be:	900a      	str	r0, [sp, #40]
  2ac0c0:	1c18      	adds	r0, r3, #0
  2ac0c2:	f7d3 e864 	blx	27f18c <_stack+0x1ff18c>
  2ac0c6:	1c01      	adds	r1, r0, #0
  2ac0c8:	9809      	ldr	r0, [sp, #36]
  2ac0ca:	f7d2 ebec 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac0ce:	993c      	ldr	r1, [sp, #240]
  2ac0d0:	f7d2 ebe8 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac0d4:	4953      	ldr	r1, [pc, #332]	(2ac224 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x170c>)
  2ac0d6:	9009      	str	r0, [sp, #36]
  2ac0d8:	980a      	ldr	r0, [sp, #40]
  2ac0da:	f7d3 e858 	blx	27f18c <_stack+0x1ff18c>
  2ac0de:	1c01      	adds	r1, r0, #0
  2ac0e0:	980b      	ldr	r0, [sp, #44]
  2ac0e2:	f7d2 ebe0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac0e6:	465a      	mov	r2, fp
  2ac0e8:	6851      	ldr	r1, [r2, #4]
  2ac0ea:	f7d2 ebdc 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac0ee:	465b      	mov	r3, fp
  2ac0f0:	6899      	ldr	r1, [r3, #8]
  2ac0f2:	900b      	str	r0, [sp, #44]
  2ac0f4:	980d      	ldr	r0, [sp, #52]
  2ac0f6:	f7d2 ebd6 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac0fa:	4683      	mov	fp, r0
  2ac0fc:	9809      	ldr	r0, [sp, #36]
  2ac0fe:	1c01      	adds	r1, r0, #0
  2ac100:	f7d3 e844 	blx	27f18c <_stack+0x1ff18c>
  2ac104:	9009      	str	r0, [sp, #36]
  2ac106:	980b      	ldr	r0, [sp, #44]
  2ac108:	1c01      	adds	r1, r0, #0
  2ac10a:	f7d3 e840 	blx	27f18c <_stack+0x1ff18c>
  2ac10e:	1c01      	adds	r1, r0, #0
  2ac110:	9809      	ldr	r0, [sp, #36]
  2ac112:	f7d2 ef64 	blx	27efdc <_stack+0x1fefdc>
  2ac116:	4659      	mov	r1, fp
  2ac118:	9009      	str	r0, [sp, #36]
  2ac11a:	4658      	mov	r0, fp
  2ac11c:	f7d3 e836 	blx	27f18c <_stack+0x1ff18c>
  2ac120:	1c01      	adds	r1, r0, #0
  2ac122:	9809      	ldr	r0, [sp, #36]
  2ac124:	f7d2 ef5a 	blx	27efdc <_stack+0x1fefdc>
  2ac128:	21fe      	movs	r1, #254
  2ac12a:	0589      	lsls	r1, r1, #22
  2ac12c:	f7d2 eb84 	blx	27e838 <_stack+0x1fe838>
  2ac130:	2800      	cmp	r0, #0
  2ac132:	d100      	bne.n	2ac136 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x161e>
  2ac134:	e080      	b.n	2ac238 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1720>
  2ac136:	9b0a      	ldr	r3, [sp, #40]
  2ac138:	4649      	mov	r1, r9
  2ac13a:	6808      	ldr	r0, [r1, #0]
  2ac13c:	9a08      	ldr	r2, [sp, #32]
  2ac13e:	a957      	add	r1, sp, #348
  2ac140:	604b      	str	r3, [r1, #4]
  2ac142:	2300      	movs	r3, #0
  2ac144:	3004      	adds	r0, #4
  2ac146:	608b      	str	r3, [r1, #8]
  2ac148:	9257      	str	r2, [sp, #348]
  2ac14a:	f061 fa03 	bl	30d554 <_ZN9Character6hurdleEN6glitch4core8vector3dIfEE>
  2ac14e:	f7fe fd29 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ac152:	4648      	mov	r0, r9
  2ac154:	6803      	ldr	r3, [r0, #0]
  2ac156:	22a5      	movs	r2, #165
  2ac158:	0092      	lsls	r2, r2, #2
  2ac15a:	446a      	add	r2, sp
  2ac15c:	1d19      	adds	r1, r3, #4
  2ac15e:	920a      	str	r2, [sp, #40]
  2ac160:	9108      	str	r1, [sp, #32]
  2ac162:	685b      	ldr	r3, [r3, #4]
  2ac164:	1c10      	adds	r0, r2, #0
  2ac166:	6ddb      	ldr	r3, [r3, #92]
  2ac168:	4798      	blx	r3
  2ac16a:	98a5      	ldr	r0, [sp, #660]
  2ac16c:	4659      	mov	r1, fp
  2ac16e:	f7d2 ef36 	blx	27efdc <_stack+0x1fefdc>
  2ac172:	9b0a      	ldr	r3, [sp, #40]
  2ac174:	900b      	str	r0, [sp, #44]
  2ac176:	4659      	mov	r1, fp
  2ac178:	6858      	ldr	r0, [r3, #4]
  2ac17a:	f7d2 ef30 	blx	27efdc <_stack+0x1fefdc>
  2ac17e:	9a0a      	ldr	r2, [sp, #40]
  2ac180:	900d      	str	r0, [sp, #52]
  2ac182:	980c      	ldr	r0, [sp, #48]
  2ac184:	6891      	ldr	r1, [r2, #8]
  2ac186:	f7d2 ef2a 	blx	27efdc <_stack+0x1fefdc>
  2ac18a:	23a2      	movs	r3, #162
  2ac18c:	009b      	lsls	r3, r3, #2
  2ac18e:	446b      	add	r3, sp
  2ac190:	900c      	str	r0, [sp, #48]
  2ac192:	4928      	ldr	r1, [pc, #160]	(2ac234 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x171c>)
  2ac194:	69a8      	ldr	r0, [r5, #24]
  2ac196:	930a      	str	r3, [sp, #40]
  2ac198:	f7d2 eff8 	blx	27f18c <_stack+0x1ff18c>
  2ac19c:	1c01      	adds	r1, r0, #0
  2ac19e:	980b      	ldr	r0, [sp, #44]
  2ac1a0:	f7d2 eb80 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac1a4:	4923      	ldr	r1, [pc, #140]	(2ac234 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x171c>)
  2ac1a6:	90a2      	str	r0, [sp, #648]
  2ac1a8:	69e8      	ldr	r0, [r5, #28]
  2ac1aa:	f7d2 eff0 	blx	27f18c <_stack+0x1ff18c>
  2ac1ae:	1c01      	adds	r1, r0, #0
  2ac1b0:	980d      	ldr	r0, [sp, #52]
  2ac1b2:	f7d2 eb78 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac1b6:	990a      	ldr	r1, [sp, #40]
  2ac1b8:	6048      	str	r0, [r1, #4]
  2ac1ba:	9a0c      	ldr	r2, [sp, #48]
  2ac1bc:	4648      	mov	r0, r9
  2ac1be:	6803      	ldr	r3, [r0, #0]
  2ac1c0:	608a      	str	r2, [r1, #8]
  2ac1c2:	685a      	ldr	r2, [r3, #4]
  2ac1c4:	1d18      	adds	r0, r3, #4
  2ac1c6:	239c      	movs	r3, #156
  2ac1c8:	58d3      	ldr	r3, [r2, r3]
  2ac1ca:	4798      	blx	r3
  2ac1cc:	1c03      	adds	r3, r0, #0
  2ac1ce:	6899      	ldr	r1, [r3, #8]
  2ac1d0:	6940      	ldr	r0, [r0, #20]
  2ac1d2:	f7d2 eb68 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac1d6:	4659      	mov	r1, fp
  2ac1d8:	aa9f      	add	r2, sp, #636
  2ac1da:	6051      	str	r1, [r2, #4]
  2ac1dc:	6090      	str	r0, [r2, #8]
  2ac1de:	2300      	movs	r3, #0
  2ac1e0:	919f      	str	r1, [sp, #636]
  2ac1e2:	9808      	ldr	r0, [sp, #32]
  2ac1e4:	990a      	ldr	r1, [sp, #40]
  2ac1e6:	9300      	str	r3, [sp, #0]
  2ac1e8:	9301      	str	r3, [sp, #4]
  2ac1ea:	9302      	str	r3, [sp, #8]
  2ac1ec:	9303      	str	r3, [sp, #12]
  2ac1ee:	9304      	str	r3, [sp, #16]
  2ac1f0:	9305      	str	r3, [sp, #20]
  2ac1f2:	f7f3 fcff 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2ac1f6:	2800      	cmp	r0, #0
  2ac1f8:	d101      	bne.n	2ac1fe <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x16e6>
  2ac1fa:	f7fe fef9 	bl	2aaff0 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4d8>
  2ac1fe:	69eb      	ldr	r3, [r5, #28]
  2ac200:	464a      	mov	r2, r9
  2ac202:	69a9      	ldr	r1, [r5, #24]
  2ac204:	6810      	ldr	r0, [r2, #0]
  2ac206:	aa9c      	add	r2, sp, #624
  2ac208:	6053      	str	r3, [r2, #4]
  2ac20a:	465b      	mov	r3, fp
  2ac20c:	919c      	str	r1, [sp, #624]
  2ac20e:	3004      	adds	r0, #4
  2ac210:	6093      	str	r3, [r2, #8]
  2ac212:	1c39      	adds	r1, r7, #0
  2ac214:	f061 f948 	bl	30d4a8 <_ZN9Character5climbEP13Box2DUserInfoN6glitch4core8vector3dIfEE>
  2ac218:	4b05      	ldr	r3, [pc, #20]	(2ac230 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x1718>)
  2ac21a:	f7fe feea 	bl	2aaff2 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x4da>
  2ac21e:	46c0      	nop			(mov r8, r8)
  2ac220:	42700000 	.word	0x42700000
  2ac224:	43200000 	.word	0x43200000
  2ac228:	41f00000 	.word	0x41f00000
  2ac22c:	c2f00000 	.word	0xc2f00000
  2ac230:	000005a4 	.word	0x000005a4
  2ac234:	42a00000 	.word	0x42a00000
  2ac238:	4648      	mov	r0, r9
  2ac23a:	6803      	ldr	r3, [r0, #0]
  2ac23c:	22a8      	movs	r2, #168
  2ac23e:	0052      	lsls	r2, r2, #1
  2ac240:	1d19      	adds	r1, r3, #4
  2ac242:	910a      	str	r1, [sp, #40]
  2ac244:	685b      	ldr	r3, [r3, #4]
  2ac246:	446a      	add	r2, sp
  2ac248:	1c10      	adds	r0, r2, #0
  2ac24a:	6ddb      	ldr	r3, [r3, #92]
  2ac24c:	4693      	mov	fp, r2
  2ac24e:	4798      	blx	r3
  2ac250:	9854      	ldr	r0, [sp, #336]
  2ac252:	2100      	movs	r1, #0
  2ac254:	f7d2 eec2 	blx	27efdc <_stack+0x1fefdc>
  2ac258:	465b      	mov	r3, fp
  2ac25a:	9009      	str	r0, [sp, #36]
  2ac25c:	6858      	ldr	r0, [r3, #4]
  2ac25e:	2100      	movs	r1, #0
  2ac260:	f7d2 eebc 	blx	27efdc <_stack+0x1fefdc>
  2ac264:	465a      	mov	r2, fp
  2ac266:	900b      	str	r0, [sp, #44]
  2ac268:	6891      	ldr	r1, [r2, #8]
  2ac26a:	980c      	ldr	r0, [sp, #48]
  2ac26c:	f7d2 eeb6 	blx	27efdc <_stack+0x1fefdc>
  2ac270:	23a2      	movs	r3, #162
  2ac272:	005b      	lsls	r3, r3, #1
  2ac274:	446b      	add	r3, sp
  2ac276:	900c      	str	r0, [sp, #48]
  2ac278:	491f      	ldr	r1, [pc, #124]	(2ac2f8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x17e0>)
  2ac27a:	69a8      	ldr	r0, [r5, #24]
  2ac27c:	469b      	mov	fp, r3
  2ac27e:	f7d2 ef86 	blx	27f18c <_stack+0x1ff18c>
  2ac282:	1c01      	adds	r1, r0, #0
  2ac284:	9809      	ldr	r0, [sp, #36]
  2ac286:	f7d2 eb0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac28a:	491b      	ldr	r1, [pc, #108]	(2ac2f8 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x17e0>)
  2ac28c:	9051      	str	r0, [sp, #324]
  2ac28e:	69e8      	ldr	r0, [r5, #28]
  2ac290:	f7d2 ef7c 	blx	27f18c <_stack+0x1ff18c>
  2ac294:	1c01      	adds	r1, r0, #0
  2ac296:	980b      	ldr	r0, [sp, #44]
  2ac298:	f7d2 eb04 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac29c:	4659      	mov	r1, fp
  2ac29e:	6048      	str	r0, [r1, #4]
  2ac2a0:	9a0c      	ldr	r2, [sp, #48]
  2ac2a2:	4648      	mov	r0, r9
  2ac2a4:	6803      	ldr	r3, [r0, #0]
  2ac2a6:	608a      	str	r2, [r1, #8]
  2ac2a8:	685a      	ldr	r2, [r3, #4]
  2ac2aa:	1d18      	adds	r0, r3, #4
  2ac2ac:	239c      	movs	r3, #156
  2ac2ae:	58d3      	ldr	r3, [r2, r3]
  2ac2b0:	4798      	blx	r3
  2ac2b2:	1c03      	adds	r3, r0, #0
  2ac2b4:	6899      	ldr	r1, [r3, #8]
  2ac2b6:	6940      	ldr	r0, [r0, #20]
  2ac2b8:	f7d2 eaf4 	blx	27e8a4 <_stack+0x1fe8a4>
  2ac2bc:	2100      	movs	r1, #0
  2ac2be:	aa4e      	add	r2, sp, #312
  2ac2c0:	6051      	str	r1, [r2, #4]
  2ac2c2:	6090      	str	r0, [r2, #8]
  2ac2c4:	2300      	movs	r3, #0
  2ac2c6:	914e      	str	r1, [sp, #312]
  2ac2c8:	980a      	ldr	r0, [sp, #40]
  2ac2ca:	4659      	mov	r1, fp
  2ac2cc:	9300      	str	r3, [sp, #0]
  2ac2ce:	9301      	str	r3, [sp, #4]
  2ac2d0:	9302      	str	r3, [sp, #8]
  2ac2d2:	9303      	str	r3, [sp, #12]
  2ac2d4:	9304      	str	r3, [sp, #16]
  2ac2d6:	9305      	str	r3, [sp, #20]
  2ac2d8:	f7f3 fc8c 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2ac2dc:	2800      	cmp	r0, #0
  2ac2de:	d101      	bne.n	2ac2e4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x17cc>
  2ac2e0:	f7fe fc60 	bl	2aaba4 <_ZN15ContactListener7PersistEPK14b2ContactPoint+0x8c>
  2ac2e4:	464a      	mov	r2, r9
  2ac2e6:	6810      	ldr	r0, [r2, #0]
  2ac2e8:	69a9      	ldr	r1, [r5, #24]
  2ac2ea:	69eb      	ldr	r3, [r5, #28]
  2ac2ec:	3004      	adds	r0, #4
  2ac2ee:	aa4b      	add	r2, sp, #300
  2ac2f0:	914b      	str	r1, [sp, #300]
  2ac2f2:	f7ff f98a 	bl	2ab60a <_ZN15ContactListener7PersistEPK14b2ContactPoint+0xaf2>
  2ac2f6:	46c0      	nop			(mov r8, r8)
  2ac2f8:	42a00000 	.word	0x42a00000
