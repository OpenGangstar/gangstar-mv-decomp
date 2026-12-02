/* _ZN4Data15VehicleSetSpeedD1Ev
 * Data::VehicleSetSpeed::~VehicleSetSpeed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53315
 * Address: 0x002ef97d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetSpeed
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53315
 * Status: analysis listing
 */

002ef97c <_ZN4Data15VehicleSetSpeedD1Ev>:
  2ef97c:	b510      	push	{r4, lr}
  2ef97e:	4b07      	ldr	r3, [pc, #28]	(2ef99c <_ZN4Data15VehicleSetSpeedD1Ev+0x20>)
  2ef980:	4a07      	ldr	r2, [pc, #28]	(2ef9a0 <_ZN4Data15VehicleSetSpeedD1Ev+0x24>)
  2ef982:	1c04      	adds	r4, r0, #0
  2ef984:	447b      	add	r3, pc
  2ef986:	589a      	ldr	r2, [r3, r2]
  2ef988:	3208      	adds	r2, #8
  2ef98a:	6002      	str	r2, [r0, #0]
  2ef98c:	6900      	ldr	r0, [r0, #16]
  2ef98e:	2800      	cmp	r0, #0
  2ef990:	d001      	beq.n	2ef996 <_ZN4Data15VehicleSetSpeedD1Ev+0x1a>
  2ef992:	f791 fd41 	bl	281418 <_ZdaPv>
  2ef996:	1c20      	adds	r0, r4, #0
  2ef998:	bd10      	pop	{r4, pc}
  2ef99a:	46c0      	nop			(mov r8, r8)
  2ef99c:	00384200 	.word	0x00384200
  2ef9a0:	00001904 	.word	0x00001904
