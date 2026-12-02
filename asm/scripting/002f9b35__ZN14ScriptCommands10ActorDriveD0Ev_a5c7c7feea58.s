/* _ZN14ScriptCommands10ActorDriveD0Ev
 * ScriptCommands::ActorDrive::~ActorDrive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49495
 * Address: 0x002f9b35  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49495
 * Status: analysis listing
 */

002f9b34 <_ZN14ScriptCommands10ActorDriveD0Ev>:
  2f9b34:	b510      	push	{r4, lr}
  2f9b36:	4b0a      	ldr	r3, [pc, #40]	(2f9b60 <_ZN14ScriptCommands10ActorDriveD0Ev+0x2c>)
  2f9b38:	4a0a      	ldr	r2, [pc, #40]	(2f9b64 <_ZN14ScriptCommands10ActorDriveD0Ev+0x30>)
  2f9b3a:	1c04      	adds	r4, r0, #0
  2f9b3c:	447b      	add	r3, pc
  2f9b3e:	589a      	ldr	r2, [r3, r2]
  2f9b40:	3208      	adds	r2, #8
  2f9b42:	6002      	str	r2, [r0, #0]
  2f9b44:	4a08      	ldr	r2, [pc, #32]	(2f9b68 <_ZN14ScriptCommands10ActorDriveD0Ev+0x34>)
  2f9b46:	589a      	ldr	r2, [r3, r2]
  2f9b48:	3208      	adds	r2, #8
  2f9b4a:	6082      	str	r2, [r0, #8]
  2f9b4c:	6940      	ldr	r0, [r0, #20]
  2f9b4e:	2800      	cmp	r0, #0
  2f9b50:	d001      	beq.n	2f9b56 <_ZN14ScriptCommands10ActorDriveD0Ev+0x22>
  2f9b52:	f787 fc61 	bl	281418 <_ZdaPv>
  2f9b56:	1c20      	adds	r0, r4, #0
  2f9b58:	f787 fc64 	bl	281424 <_ZdlPv>
  2f9b5c:	1c20      	adds	r0, r4, #0
  2f9b5e:	bd10      	pop	{r4, pc}
  2f9b60:	0037a048 	.word	0x0037a048
  2f9b64:	00003374 	.word	0x00003374
  2f9b68:	00001cf0 	.word	0x00001cf0
