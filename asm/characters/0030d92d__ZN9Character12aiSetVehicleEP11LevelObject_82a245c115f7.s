/* _ZN9Character12aiSetVehicleEP11LevelObject
 * Character::aiSetVehicle(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55576
 * Address: 0x0030d92d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55576
 * Status: analysis listing
 */

0030d92c <_ZN9Character12aiSetVehicleEP11LevelObject>:
  30d92c:	b570      	push	{r4, r5, r6, lr}
  30d92e:	1c05      	adds	r5, r0, #0
  30d930:	1e0c      	subs	r4, r1, #0
  30d932:	d004      	beq.n	30d93e <_ZN9Character12aiSetVehicleEP11LevelObject+0x12>
  30d934:	1c20      	adds	r0, r4, #0
  30d936:	f78f ff83 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  30d93a:	2800      	cmp	r0, #0
  30d93c:	d102      	bne.n	30d944 <_ZN9Character12aiSetVehicleEP11LevelObject+0x18>
  30d93e:	4b06      	ldr	r3, [pc, #24]	(30d958 <_ZN9Character12aiSetVehicleEP11LevelObject+0x2c>)
  30d940:	50ec      	str	r4, [r5, r3]
  30d942:	bd70      	pop	{r4, r5, r6, pc}
  30d944:	6822      	ldr	r2, [r4, #0]
  30d946:	2386      	movs	r3, #134
  30d948:	005b      	lsls	r3, r3, #1
  30d94a:	58d3      	ldr	r3, [r2, r3]
  30d94c:	1c20      	adds	r0, r4, #0
  30d94e:	4798      	blx	r3
  30d950:	4b01      	ldr	r3, [pc, #4]	(30d958 <_ZN9Character12aiSetVehicleEP11LevelObject+0x2c>)
  30d952:	50e8      	str	r0, [r5, r3]
  30d954:	e7f5      	b.n	30d942 <_ZN9Character12aiSetVehicleEP11LevelObject+0x16>
  30d956:	46c0      	nop			(mov r8, r8)
  30d958:	000004dc 	.word	0x000004dc
