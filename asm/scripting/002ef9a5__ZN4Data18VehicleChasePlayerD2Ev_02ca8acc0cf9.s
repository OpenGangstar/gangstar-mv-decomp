/* _ZN4Data18VehicleChasePlayerD2Ev
 * Data::VehicleChasePlayer::~VehicleChasePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65313
 * Address: 0x002ef9a5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleChasePlayer
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65313
 * Status: analysis listing
 */

002ef9a4 <_ZN4Data18VehicleChasePlayerD2Ev>:
  2ef9a4:	b510      	push	{r4, lr}
  2ef9a6:	4b09      	ldr	r3, [pc, #36]	(2ef9cc <_ZN4Data18VehicleChasePlayerD2Ev+0x28>)
  2ef9a8:	4a09      	ldr	r2, [pc, #36]	(2ef9d0 <_ZN4Data18VehicleChasePlayerD2Ev+0x2c>)
  2ef9aa:	1c04      	adds	r4, r0, #0
  2ef9ac:	447b      	add	r3, pc
  2ef9ae:	589a      	ldr	r2, [r3, r2]
  2ef9b0:	3208      	adds	r2, #8
  2ef9b2:	6002      	str	r2, [r0, #0]
  2ef9b4:	68c0      	ldr	r0, [r0, #12]
  2ef9b6:	2800      	cmp	r0, #0
  2ef9b8:	d001      	beq.n	2ef9be <_ZN4Data18VehicleChasePlayerD2Ev+0x1a>
  2ef9ba:	f791 fd2d 	bl	281418 <_ZdaPv>
  2ef9be:	6960      	ldr	r0, [r4, #20]
  2ef9c0:	2800      	cmp	r0, #0
  2ef9c2:	d001      	beq.n	2ef9c8 <_ZN4Data18VehicleChasePlayerD2Ev+0x24>
  2ef9c4:	f791 fd28 	bl	281418 <_ZdaPv>
  2ef9c8:	1c20      	adds	r0, r4, #0
  2ef9ca:	bd10      	pop	{r4, pc}
  2ef9cc:	003841d8 	.word	0x003841d8
  2ef9d0:	0000153c 	.word	0x0000153c
