/* _ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi
 * DeliverySideMission::dropOff(glitch::core::vector3d<float>, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68573
 * Address: 0x002e33bd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: DeliverySideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68573
 * Status: analysis listing
 */

002e33bc <_ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi>:
  2e33bc:	b510      	push	{r4, lr}
  2e33be:	680b      	ldr	r3, [r1, #0]
  2e33c0:	b084      	sub	sp, #16
  2e33c2:	1c04      	adds	r4, r0, #0
  2e33c4:	9301      	str	r3, [sp, #4]
  2e33c6:	684b      	ldr	r3, [r1, #4]
  2e33c8:	a801      	add	r0, sp, #4
  2e33ca:	6043      	str	r3, [r0, #4]
  2e33cc:	688b      	ldr	r3, [r1, #8]
  2e33ce:	6083      	str	r3, [r0, #8]
  2e33d0:	6ae1      	ldr	r1, [r4, #44]
  2e33d2:	f000 fe23 	bl	2e401c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  2e33d6:	2300      	movs	r3, #0
  2e33d8:	2800      	cmp	r0, #0
  2e33da:	d004      	beq.n	2e33e6 <_ZN19DeliverySideMission7dropOffEN6glitch4core8vector3dIfEEi+0x2a>
  2e33dc:	1c20      	adds	r0, r4, #0
  2e33de:	302c      	adds	r0, #44
  2e33e0:	f000 fd38 	bl	2e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  2e33e4:	2301      	movs	r3, #1
  2e33e6:	b004      	add	sp, #16
  2e33e8:	1c18      	adds	r0, r3, #0
  2e33ea:	bd10      	pop	{r4, pc}
