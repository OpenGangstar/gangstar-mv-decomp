/* _ZN26MissionConditionProtectCarC1EP7Vehiclei
 * MissionConditionProtectCar::MissionConditionProtectCar(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51054
 * Address: 0x002e639d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectCar
 * Source file candidate: MissionConditionProtectCar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51054
 * Status: analysis listing
 */

002e639c <_ZN26MissionConditionProtectCarC1EP7Vehiclei>:
  2e639c:	b510      	push	{r4, lr}
  2e639e:	4b08      	ldr	r3, [pc, #32]	(2e63c0 <_ZN26MissionConditionProtectCarC1EP7Vehiclei+0x24>)
  2e63a0:	1c04      	adds	r4, r0, #0
  2e63a2:	4808      	ldr	r0, [pc, #32]	(2e63c4 <_ZN26MissionConditionProtectCarC1EP7Vehiclei+0x28>)
  2e63a4:	60a2      	str	r2, [r4, #8]
  2e63a6:	4a08      	ldr	r2, [pc, #32]	(2e63c8 <_ZN26MissionConditionProtectCarC1EP7Vehiclei+0x2c>)
  2e63a8:	447b      	add	r3, pc
  2e63aa:	5818      	ldr	r0, [r3, r0]
  2e63ac:	589b      	ldr	r3, [r3, r2]
  2e63ae:	6061      	str	r1, [r4, #4]
  2e63b0:	3008      	adds	r0, #8
  2e63b2:	6020      	str	r0, [r4, #0]
  2e63b4:	6818      	ldr	r0, [r3, #0]
  2e63b6:	f7cf fcb7 	bl	2b5d28 <_ZN11CHudManager23useDriveBadBGInSpyGaugeEv>
  2e63ba:	1c20      	adds	r0, r4, #0
  2e63bc:	bd10      	pop	{r4, pc}
  2e63be:	46c0      	nop			(mov r8, r8)
  2e63c0:	0038d7dc 	.word	0x0038d7dc
  2e63c4:	00001be4 	.word	0x00001be4
  2e63c8:	000034a4 	.word	0x000034a4
