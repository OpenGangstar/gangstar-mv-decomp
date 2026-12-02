/* _ZN26MissionConditionProtectCarC2EP7Vehiclei
 * MissionConditionProtectCar::MissionConditionProtectCar(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66674
 * Address: 0x002e63cd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: MissionConditionProtectCar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66674
 * Status: analysis listing
 */

002e63cc <_ZN26MissionConditionProtectCarC2EP7Vehiclei>:
  2e63cc:	b510      	push	{r4, lr}
  2e63ce:	4b08      	ldr	r3, [pc, #32]	(2e63f0 <_ZN26MissionConditionProtectCarC2EP7Vehiclei+0x24>)
  2e63d0:	1c04      	adds	r4, r0, #0
  2e63d2:	4808      	ldr	r0, [pc, #32]	(2e63f4 <_ZN26MissionConditionProtectCarC2EP7Vehiclei+0x28>)
  2e63d4:	60a2      	str	r2, [r4, #8]
  2e63d6:	4a08      	ldr	r2, [pc, #32]	(2e63f8 <_ZN26MissionConditionProtectCarC2EP7Vehiclei+0x2c>)
  2e63d8:	447b      	add	r3, pc
  2e63da:	5818      	ldr	r0, [r3, r0]
  2e63dc:	589b      	ldr	r3, [r3, r2]
  2e63de:	6061      	str	r1, [r4, #4]
  2e63e0:	3008      	adds	r0, #8
  2e63e2:	6020      	str	r0, [r4, #0]
  2e63e4:	6818      	ldr	r0, [r3, #0]
  2e63e6:	f7cf fc9f 	bl	2b5d28 <_ZN11CHudManager23useDriveBadBGInSpyGaugeEv>
  2e63ea:	1c20      	adds	r0, r4, #0
  2e63ec:	bd10      	pop	{r4, pc}
  2e63ee:	46c0      	nop			(mov r8, r8)
  2e63f0:	0038d7ac 	.word	0x0038d7ac
  2e63f4:	00001be4 	.word	0x00001be4
  2e63f8:	000034a4 	.word	0x000034a4
