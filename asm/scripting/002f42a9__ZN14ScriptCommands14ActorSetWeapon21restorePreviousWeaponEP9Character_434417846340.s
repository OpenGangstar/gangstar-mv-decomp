/* _ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri
 * ScriptCommands::ActorSetWeapon::restorePreviousWeapon(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71978
 * Address: 0x002f42a9  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71978
 * Status: analysis listing
 */

002f42a8 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri>:
  2f42a8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f42aa:	1c07      	adds	r7, r0, #0
  2f42ac:	1c08      	adds	r0, r1, #0
  2f42ae:	1c0c      	adds	r4, r1, #0
  2f42b0:	1c16      	adds	r6, r2, #0
  2f42b2:	f018 fd05 	bl	30ccc0 <_ZNK9Character17getPreviousWeaponEv>
  2f42b6:	1c05      	adds	r5, r0, #0
  2f42b8:	1c43      	adds	r3, r0, #1
  2f42ba:	d00f      	beq.n	2f42dc <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x34>
  2f42bc:	6822      	ldr	r2, [r4, #0]
  2f42be:	239e      	movs	r3, #158
  2f42c0:	005b      	lsls	r3, r3, #1
  2f42c2:	58d3      	ldr	r3, [r2, r3]
  2f42c4:	1c20      	adds	r0, r4, #0
  2f42c6:	4798      	blx	r3
  2f42c8:	f7d1 f92c 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2f42cc:	42b0      	cmp	r0, r6
  2f42ce:	d00c      	beq.n	2f42ea <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x42>
  2f42d0:	2101      	movs	r1, #1
  2f42d2:	1c20      	adds	r0, r4, #0
  2f42d4:	4249      	negs	r1, r1
  2f42d6:	f018 fcf9 	bl	30cccc <_ZN9Character17setPreviousWeaponEi>
  2f42da:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f42dc:	1c38      	adds	r0, r7, #0
  2f42de:	1c21      	adds	r1, r4, #0
  2f42e0:	2201      	movs	r2, #1
  2f42e2:	2301      	movs	r3, #1
  2f42e4:	f7ff ff3e 	bl	2f4164 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib>
  2f42e8:	e7f2      	b.n	2f42d0 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x28>
  2f42ea:	1c38      	adds	r0, r7, #0
  2f42ec:	1c21      	adds	r1, r4, #0
  2f42ee:	1c2a      	adds	r2, r5, #0
  2f42f0:	2300      	movs	r3, #0
  2f42f2:	f7ff ff37 	bl	2f4164 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib>
  2f42f6:	e7eb      	b.n	2f42d0 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x28>
