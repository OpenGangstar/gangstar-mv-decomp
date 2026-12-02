/* _ZN15TaxiSideMissionC1Ev
 * TaxiSideMission::TaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71415
 * Address: 0x002e4c0d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: TaxiSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71415
 * Status: analysis listing
 */

002e4c0c <_ZN15TaxiSideMissionC1Ev>:
  2e4c0c:	b570      	push	{r4, r5, r6, lr}
  2e4c0e:	2200      	movs	r2, #0
  2e4c10:	4b0b      	ldr	r3, [pc, #44]	(2e4c40 <_ZN15TaxiSideMissionC1Ev+0x34>)
  2e4c12:	6102      	str	r2, [r0, #16]
  2e4c14:	4a0b      	ldr	r2, [pc, #44]	(2e4c44 <_ZN15TaxiSideMissionC1Ev+0x38>)
  2e4c16:	447b      	add	r3, pc
  2e4c18:	2500      	movs	r5, #0
  2e4c1a:	589a      	ldr	r2, [r3, r2]
  2e4c1c:	6045      	str	r5, [r0, #4]
  2e4c1e:	6085      	str	r5, [r0, #8]
  2e4c20:	3208      	adds	r2, #8
  2e4c22:	60c5      	str	r5, [r0, #12]
  2e4c24:	6145      	str	r5, [r0, #20]
  2e4c26:	6185      	str	r5, [r0, #24]
  2e4c28:	7705      	strb	r5, [r0, #28]
  2e4c2a:	6002      	str	r2, [r0, #0]
  2e4c2c:	1c04      	adds	r4, r0, #0
  2e4c2e:	f7fe fd63 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e4c32:	2328      	movs	r3, #40
  2e4c34:	6225      	str	r5, [r4, #32]
  2e4c36:	6265      	str	r5, [r4, #36]
  2e4c38:	54e5      	strb	r5, [r4, r3]
  2e4c3a:	7725      	strb	r5, [r4, #28]
  2e4c3c:	1c20      	adds	r0, r4, #0
  2e4c3e:	bd70      	pop	{r4, r5, r6, pc}
  2e4c40:	0038ef6e 	.word	0x0038ef6e
  2e4c44:	00001bf8 	.word	0x00001bf8
