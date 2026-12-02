/* _ZN14ScriptCommands15VehicleSetSpeedD1Ev
 * ScriptCommands::VehicleSetSpeed::~VehicleSetSpeed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46486
 * Address: 0x002ef901  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46486
 * Status: analysis listing
 */

002ef900 <_ZN14ScriptCommands15VehicleSetSpeedD1Ev>:
  2ef900:	b510      	push	{r4, lr}
  2ef902:	4b09      	ldr	r3, [pc, #36]	(2ef928 <_ZN14ScriptCommands15VehicleSetSpeedD1Ev+0x28>)
  2ef904:	4a09      	ldr	r2, [pc, #36]	(2ef92c <_ZN14ScriptCommands15VehicleSetSpeedD1Ev+0x2c>)
  2ef906:	1c04      	adds	r4, r0, #0
  2ef908:	447b      	add	r3, pc
  2ef90a:	589a      	ldr	r2, [r3, r2]
  2ef90c:	3208      	adds	r2, #8
  2ef90e:	6002      	str	r2, [r0, #0]
  2ef910:	4a07      	ldr	r2, [pc, #28]	(2ef930 <_ZN14ScriptCommands15VehicleSetSpeedD1Ev+0x30>)
  2ef912:	589a      	ldr	r2, [r3, r2]
  2ef914:	3208      	adds	r2, #8
  2ef916:	6082      	str	r2, [r0, #8]
  2ef918:	6980      	ldr	r0, [r0, #24]
  2ef91a:	2800      	cmp	r0, #0
  2ef91c:	d001      	beq.n	2ef922 <_ZN14ScriptCommands15VehicleSetSpeedD1Ev+0x22>
  2ef91e:	f791 fd7b 	bl	281418 <_ZdaPv>
  2ef922:	1c20      	adds	r0, r4, #0
  2ef924:	bd10      	pop	{r4, pc}
  2ef926:	46c0      	nop			(mov r8, r8)
  2ef928:	0038427c 	.word	0x0038427c
  2ef92c:	00003300 	.word	0x00003300
  2ef930:	00001904 	.word	0x00001904
