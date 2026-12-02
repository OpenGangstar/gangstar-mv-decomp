/* _ZN7Vehicle10startChaseEP11LevelObject
 * Vehicle::startChase(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65789
 * Address: 0x0034bef9  Size: 0x7a
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65789
 * Status: analysis listing
 */

0034bef8 <_ZN7Vehicle10startChaseEP11LevelObject>:
  34bef8:	b570      	push	{r4, r5, r6, lr}
  34befa:	1c04      	adds	r4, r0, #0
  34befc:	1e0d      	subs	r5, r1, #0
  34befe:	d004      	beq.n	34bf0a <_ZN7Vehicle10startChaseEP11LevelObject+0x12>
  34bf00:	1c28      	adds	r0, r5, #0
  34bf02:	f751 fc9d 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  34bf06:	2800      	cmp	r0, #0
  34bf08:	d126      	bne.n	34bf58 <_ZN7Vehicle10startChaseEP11LevelObject+0x60>
  34bf0a:	6765      	str	r5, [r4, #116]
  34bf0c:	23c0      	movs	r3, #192
  34bf0e:	005b      	lsls	r3, r3, #1
  34bf10:	58e5      	ldr	r5, [r4, r3]
  34bf12:	2280      	movs	r2, #128
  34bf14:	03d2      	lsls	r2, r2, #15
  34bf16:	4315      	orrs	r5, r2
  34bf18:	50e5      	str	r5, [r4, r3]
  34bf1a:	f733 e956 	blx	27f1c8 <_stack+0x1ff1c8>
  34bf1e:	07c3      	lsls	r3, r0, #31
  34bf20:	d517      	bpl.n	34bf52 <_ZN7Vehicle10startChaseEP11LevelObject+0x5a>
  34bf22:	2280      	movs	r2, #128
  34bf24:	0352      	lsls	r2, r2, #13
  34bf26:	23c0      	movs	r3, #192
  34bf28:	4315      	orrs	r5, r2
  34bf2a:	005b      	lsls	r3, r3, #1
  34bf2c:	50e5      	str	r5, [r4, r3]
  34bf2e:	23a8      	movs	r3, #168
  34bf30:	009b      	lsls	r3, r3, #2
  34bf32:	58e2      	ldr	r2, [r4, r3]
  34bf34:	00ab      	lsls	r3, r5, #2
  34bf36:	d402      	bmi.n	34bf3e <_ZN7Vehicle10startChaseEP11LevelObject+0x46>
  34bf38:	23a7      	movs	r3, #167
  34bf3a:	009b      	lsls	r3, r3, #2
  34bf3c:	50e2      	str	r2, [r4, r3]
  34bf3e:	2280      	movs	r2, #128
  34bf40:	0152      	lsls	r2, r2, #5
  34bf42:	23c0      	movs	r3, #192
  34bf44:	4315      	orrs	r5, r2
  34bf46:	005b      	lsls	r3, r3, #1
  34bf48:	50e5      	str	r5, [r4, r3]
  34bf4a:	1c20      	adds	r0, r4, #0
  34bf4c:	f7fb fd1c 	bl	347988 <_ZN7Vehicle8setSpeedEv>
  34bf50:	bd70      	pop	{r4, r5, r6, pc}
  34bf52:	2280      	movs	r2, #128
  34bf54:	0392      	lsls	r2, r2, #14
  34bf56:	e7e6      	b.n	34bf26 <_ZN7Vehicle10startChaseEP11LevelObject+0x2e>
  34bf58:	1c28      	adds	r0, r5, #0
  34bf5a:	f742 fbf9 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  34bf5e:	2800      	cmp	r0, #0
  34bf60:	d0d3      	beq.n	34bf0a <_ZN7Vehicle10startChaseEP11LevelObject+0x12>
  34bf62:	682a      	ldr	r2, [r5, #0]
  34bf64:	2386      	movs	r3, #134
  34bf66:	005b      	lsls	r3, r3, #1
  34bf68:	58d3      	ldr	r3, [r2, r3]
  34bf6a:	1c28      	adds	r0, r5, #0
  34bf6c:	4798      	blx	r3
  34bf6e:	6760      	str	r0, [r4, #116]
  34bf70:	e7cc      	b.n	34bf0c <_ZN7Vehicle10startChaseEP11LevelObject+0x14>
