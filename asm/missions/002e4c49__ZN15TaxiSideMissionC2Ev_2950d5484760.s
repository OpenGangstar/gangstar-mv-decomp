/* _ZN15TaxiSideMissionC2Ev
 * TaxiSideMission::TaxiSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53518
 * Address: 0x002e4c49  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: TaxiSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53518
 * Status: analysis listing
 */

002e4c48 <_ZN15TaxiSideMissionC2Ev>:
  2e4c48:	b570      	push	{r4, r5, r6, lr}
  2e4c4a:	2200      	movs	r2, #0
  2e4c4c:	4b0b      	ldr	r3, [pc, #44]	(2e4c7c <_ZN15TaxiSideMissionC2Ev+0x34>)
  2e4c4e:	6102      	str	r2, [r0, #16]
  2e4c50:	4a0b      	ldr	r2, [pc, #44]	(2e4c80 <_ZN15TaxiSideMissionC2Ev+0x38>)
  2e4c52:	447b      	add	r3, pc
  2e4c54:	2500      	movs	r5, #0
  2e4c56:	589a      	ldr	r2, [r3, r2]
  2e4c58:	6045      	str	r5, [r0, #4]
  2e4c5a:	6085      	str	r5, [r0, #8]
  2e4c5c:	3208      	adds	r2, #8
  2e4c5e:	60c5      	str	r5, [r0, #12]
  2e4c60:	6145      	str	r5, [r0, #20]
  2e4c62:	6185      	str	r5, [r0, #24]
  2e4c64:	7705      	strb	r5, [r0, #28]
  2e4c66:	6002      	str	r2, [r0, #0]
  2e4c68:	1c04      	adds	r4, r0, #0
  2e4c6a:	f7fe fd45 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e4c6e:	2328      	movs	r3, #40
  2e4c70:	6225      	str	r5, [r4, #32]
  2e4c72:	6265      	str	r5, [r4, #36]
  2e4c74:	54e5      	strb	r5, [r4, r3]
  2e4c76:	7725      	strb	r5, [r4, #28]
  2e4c78:	1c20      	adds	r0, r4, #0
  2e4c7a:	bd70      	pop	{r4, r5, r6, pc}
  2e4c7c:	0038ef32 	.word	0x0038ef32
  2e4c80:	00001bf8 	.word	0x00001bf8
