/* _ZN4Data18VehicleChasePlayerD1Ev
 * Data::VehicleChasePlayer::~VehicleChasePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56858
 * Address: 0x002efa4d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleChasePlayer
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56858
 * Status: analysis listing
 */

002efa4c <_ZN4Data18VehicleChasePlayerD1Ev>:
  2efa4c:	b510      	push	{r4, lr}
  2efa4e:	4b09      	ldr	r3, [pc, #36]	(2efa74 <_ZN4Data18VehicleChasePlayerD1Ev+0x28>)
  2efa50:	4a09      	ldr	r2, [pc, #36]	(2efa78 <_ZN4Data18VehicleChasePlayerD1Ev+0x2c>)
  2efa52:	1c04      	adds	r4, r0, #0
  2efa54:	447b      	add	r3, pc
  2efa56:	589a      	ldr	r2, [r3, r2]
  2efa58:	3208      	adds	r2, #8
  2efa5a:	6002      	str	r2, [r0, #0]
  2efa5c:	68c0      	ldr	r0, [r0, #12]
  2efa5e:	2800      	cmp	r0, #0
  2efa60:	d001      	beq.n	2efa66 <_ZN4Data18VehicleChasePlayerD1Ev+0x1a>
  2efa62:	f791 fcd9 	bl	281418 <_ZdaPv>
  2efa66:	6960      	ldr	r0, [r4, #20]
  2efa68:	2800      	cmp	r0, #0
  2efa6a:	d001      	beq.n	2efa70 <_ZN4Data18VehicleChasePlayerD1Ev+0x24>
  2efa6c:	f791 fcd4 	bl	281418 <_ZdaPv>
  2efa70:	1c20      	adds	r0, r4, #0
  2efa72:	bd10      	pop	{r4, pc}
  2efa74:	00384130 	.word	0x00384130
  2efa78:	0000153c 	.word	0x0000153c
