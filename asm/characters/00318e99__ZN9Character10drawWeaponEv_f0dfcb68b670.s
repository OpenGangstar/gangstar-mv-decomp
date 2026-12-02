/* _ZN9Character10drawWeaponEv
 * Character::drawWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61236
 * Address: 0x00318e99  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61236
 * Status: analysis listing
 */

00318e98 <_ZN9Character10drawWeaponEv>:
  318e98:	b5f0      	push	{r4, r5, r6, r7, lr}
  318e9a:	6803      	ldr	r3, [r0, #0]
  318e9c:	2588      	movs	r5, #136
  318e9e:	006d      	lsls	r5, r5, #1
  318ea0:	b085      	sub	sp, #20
  318ea2:	595b      	ldr	r3, [r3, r5]
  318ea4:	1c07      	adds	r7, r0, #0
  318ea6:	1c04      	adds	r4, r0, #0
  318ea8:	4798      	blx	r3
  318eaa:	4e52      	ldr	r6, [pc, #328]	(318ff4 <_ZN9Character10drawWeaponEv+0x15c>)
  318eac:	372c      	adds	r7, #44
  318eae:	1c02      	adds	r2, r0, #0
  318eb0:	2179      	movs	r1, #121
  318eb2:	1c38      	adds	r0, r7, #0
  318eb4:	447e      	add	r6, pc
  318eb6:	f01c fbc7 	bl	335648 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  318eba:	2800      	cmp	r0, #0
  318ebc:	d009      	beq.n	318ed2 <_ZN9Character10drawWeaponEv+0x3a>
  318ebe:	6823      	ldr	r3, [r4, #0]
  318ec0:	1c20      	adds	r0, r4, #0
  318ec2:	595b      	ldr	r3, [r3, r5]
  318ec4:	4798      	blx	r3
  318ec6:	1c01      	adds	r1, r0, #0
  318ec8:	1c38      	adds	r0, r7, #0
  318eca:	f01b fe89 	bl	334be0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  318ece:	2800      	cmp	r0, #0
  318ed0:	d036      	beq.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318ed2:	1c38      	adds	r0, r7, #0
  318ed4:	2167      	movs	r1, #103
  318ed6:	f01c fb9f 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  318eda:	2800      	cmp	r0, #0
  318edc:	d132      	bne.n	318f44 <_ZN9Character10drawWeaponEv+0xac>
  318ede:	6822      	ldr	r2, [r4, #0]
  318ee0:	2388      	movs	r3, #136
  318ee2:	005b      	lsls	r3, r3, #1
  318ee4:	58d3      	ldr	r3, [r2, r3]
  318ee6:	1c20      	adds	r0, r4, #0
  318ee8:	4798      	blx	r3
  318eea:	2800      	cmp	r0, #0
  318eec:	d030      	beq.n	318f50 <_ZN9Character10drawWeaponEv+0xb8>
  318eee:	1c20      	adds	r0, r4, #0
  318ef0:	f7f4 fd66 	bl	30d9c0 <_ZNK9Character13isBehindCoverEv>
  318ef4:	2800      	cmp	r0, #0
  318ef6:	d023      	beq.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318ef8:	4b3f      	ldr	r3, [pc, #252]	(318ff8 <_ZN9Character10drawWeaponEv+0x160>)
  318efa:	2555      	movs	r5, #85
  318efc:	5ce3      	ldrb	r3, [r4, r3]
  318efe:	2b00      	cmp	r3, #0
  318f00:	d100      	bne.n	318f04 <_ZN9Character10drawWeaponEv+0x6c>
  318f02:	2557      	movs	r5, #87
  318f04:	23de      	movs	r3, #222
  318f06:	00db      	lsls	r3, r3, #3
  318f08:	5ce3      	ldrb	r3, [r4, r3]
  318f0a:	2b00      	cmp	r3, #0
  318f0c:	d161      	bne.n	318fd2 <_ZN9Character10drawWeaponEv+0x13a>
  318f0e:	6822      	ldr	r2, [r4, #0]
  318f10:	2106      	movs	r1, #6
  318f12:	9100      	str	r1, [sp, #0]
  318f14:	267d      	movs	r6, #125
  318f16:	2100      	movs	r1, #0
  318f18:	23c4      	movs	r3, #196
  318f1a:	9102      	str	r1, [sp, #8]
  318f1c:	005b      	lsls	r3, r3, #1
  318f1e:	9601      	str	r6, [sp, #4]
  318f20:	58d7      	ldr	r7, [r2, r3]
  318f22:	22fe      	movs	r2, #254
  318f24:	1c29      	adds	r1, r5, #0
  318f26:	0592      	lsls	r2, r2, #22
  318f28:	2300      	movs	r3, #0
  318f2a:	1c20      	adds	r0, r4, #0
  318f2c:	47b8      	blx	r7
  318f2e:	22fe      	movs	r2, #254
  318f30:	2301      	movs	r3, #1
  318f32:	1c20      	adds	r0, r4, #0
  318f34:	2101      	movs	r1, #1
  318f36:	0592      	lsls	r2, r2, #22
  318f38:	9300      	str	r3, [sp, #0]
  318f3a:	9601      	str	r6, [sp, #4]
  318f3c:	f7f6 fa7a 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  318f40:	b005      	add	sp, #20
  318f42:	bdf0      	pop	{r4, r5, r6, r7, pc}
  318f44:	1c38      	adds	r0, r7, #0
  318f46:	f01b fe3f 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  318f4a:	2800      	cmp	r0, #0
  318f4c:	d0f8      	beq.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318f4e:	e7c6      	b.n	318ede <_ZN9Character10drawWeaponEv+0x46>
  318f50:	1c20      	adds	r0, r4, #0
  318f52:	f775 fbfd 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  318f56:	2800      	cmp	r0, #0
  318f58:	d113      	bne.n	318f82 <_ZN9Character10drawWeaponEv+0xea>
  318f5a:	4b28      	ldr	r3, [pc, #160]	(318ffc <_ZN9Character10drawWeaponEv+0x164>)
  318f5c:	58e3      	ldr	r3, [r4, r3]
  318f5e:	03da      	lsls	r2, r3, #15
  318f60:	d4ee      	bmi.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318f62:	6822      	ldr	r2, [r4, #0]
  318f64:	2106      	movs	r1, #6
  318f66:	9100      	str	r1, [sp, #0]
  318f68:	23c4      	movs	r3, #196
  318f6a:	217d      	movs	r1, #125
  318f6c:	9101      	str	r1, [sp, #4]
  318f6e:	9002      	str	r0, [sp, #8]
  318f70:	005b      	lsls	r3, r3, #1
  318f72:	58d5      	ldr	r5, [r2, r3]
  318f74:	22fe      	movs	r2, #254
  318f76:	1c20      	adds	r0, r4, #0
  318f78:	2101      	movs	r1, #1
  318f7a:	0592      	lsls	r2, r2, #22
  318f7c:	2300      	movs	r3, #0
  318f7e:	47a8      	blx	r5
  318f80:	e7de      	b.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318f82:	4b1f      	ldr	r3, [pc, #124]	(319000 <_ZN9Character10drawWeaponEv+0x168>)
  318f84:	6822      	ldr	r2, [r4, #0]
  318f86:	1c20      	adds	r0, r4, #0
  318f88:	58f3      	ldr	r3, [r6, r3]
  318f8a:	681d      	ldr	r5, [r3, #0]
  318f8c:	239e      	movs	r3, #158
  318f8e:	005b      	lsls	r3, r3, #1
  318f90:	58d3      	ldr	r3, [r2, r3]
  318f92:	4798      	blx	r3
  318f94:	1c21      	adds	r1, r4, #0
  318f96:	1c02      	adds	r2, r0, #0
  318f98:	1c28      	adds	r0, r5, #0
  318f9a:	f7ae fded 	bl	2c7b78 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon>
  318f9e:	2800      	cmp	r0, #0
  318fa0:	d0ce      	beq.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318fa2:	25ab      	movs	r5, #171
  318fa4:	00ed      	lsls	r5, r5, #3
  318fa6:	5960      	ldr	r0, [r4, r5]
  318fa8:	f785 fab8 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  318fac:	2800      	cmp	r0, #0
  318fae:	d01b      	beq.n	318fe8 <_ZN9Character10drawWeaponEv+0x150>
  318fb0:	2106      	movs	r1, #6
  318fb2:	6822      	ldr	r2, [r4, #0]
  318fb4:	9100      	str	r1, [sp, #0]
  318fb6:	217d      	movs	r1, #125
  318fb8:	9101      	str	r1, [sp, #4]
  318fba:	23c4      	movs	r3, #196
  318fbc:	2100      	movs	r1, #0
  318fbe:	9102      	str	r1, [sp, #8]
  318fc0:	005b      	lsls	r3, r3, #1
  318fc2:	58d5      	ldr	r5, [r2, r3]
  318fc4:	22fe      	movs	r2, #254
  318fc6:	1c20      	adds	r0, r4, #0
  318fc8:	2102      	movs	r1, #2
  318fca:	0592      	lsls	r2, r2, #22
  318fcc:	2300      	movs	r3, #0
  318fce:	47a8      	blx	r5
  318fd0:	e7b6      	b.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318fd2:	6822      	ldr	r2, [r4, #0]
  318fd4:	239e      	movs	r3, #158
  318fd6:	005b      	lsls	r3, r3, #1
  318fd8:	58d3      	ldr	r3, [r2, r3]
  318fda:	1c20      	adds	r0, r4, #0
  318fdc:	4798      	blx	r3
  318fde:	f7ac fb0f 	bl	2c5600 <_ZNK6Weapon9isGrenadeEv>
  318fe2:	2800      	cmp	r0, #0
  318fe4:	d1ac      	bne.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318fe6:	e792      	b.n	318f0e <_ZN9Character10drawWeaponEv+0x76>
  318fe8:	5960      	ldr	r0, [r4, r5]
  318fea:	f785 fa8b 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  318fee:	2800      	cmp	r0, #0
  318ff0:	d0a6      	beq.n	318f40 <_ZN9Character10drawWeaponEv+0xa8>
  318ff2:	e7dd      	b.n	318fb0 <_ZN9Character10drawWeaponEv+0x118>
  318ff4:	0035acd0 	.word	0x0035acd0
  318ff8:	000003d6 	.word	0x000003d6
  318ffc:	00000584 	.word	0x00000584
  319000:	00001224 	.word	0x00001224
