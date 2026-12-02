/* _ZN14ScriptCommands13ObjectPlaySFXD0Ev
 * ScriptCommands::ObjectPlaySFX::~ObjectPlaySFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62893
 * Address: 0x002f9039  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62893
 * Status: analysis listing
 */

002f9038 <_ZN14ScriptCommands13ObjectPlaySFXD0Ev>:
  2f9038:	b510      	push	{r4, lr}
  2f903a:	4b0a      	ldr	r3, [pc, #40]	(2f9064 <_ZN14ScriptCommands13ObjectPlaySFXD0Ev+0x2c>)
  2f903c:	4a0a      	ldr	r2, [pc, #40]	(2f9068 <_ZN14ScriptCommands13ObjectPlaySFXD0Ev+0x30>)
  2f903e:	1c04      	adds	r4, r0, #0
  2f9040:	447b      	add	r3, pc
  2f9042:	589a      	ldr	r2, [r3, r2]
  2f9044:	3208      	adds	r2, #8
  2f9046:	6002      	str	r2, [r0, #0]
  2f9048:	4a08      	ldr	r2, [pc, #32]	(2f906c <_ZN14ScriptCommands13ObjectPlaySFXD0Ev+0x34>)
  2f904a:	589a      	ldr	r2, [r3, r2]
  2f904c:	3208      	adds	r2, #8
  2f904e:	6082      	str	r2, [r0, #8]
  2f9050:	6980      	ldr	r0, [r0, #24]
  2f9052:	2800      	cmp	r0, #0
  2f9054:	d001      	beq.n	2f905a <_ZN14ScriptCommands13ObjectPlaySFXD0Ev+0x22>
  2f9056:	f788 f9df 	bl	281418 <_ZdaPv>
  2f905a:	1c20      	adds	r0, r4, #0
  2f905c:	f788 f9e2 	bl	281424 <_ZdlPv>
  2f9060:	1c20      	adds	r0, r4, #0
  2f9062:	bd10      	pop	{r4, pc}
  2f9064:	0037ab44 	.word	0x0037ab44
  2f9068:	000026f8 	.word	0x000026f8
  2f906c:	00001a8c 	.word	0x00001a8c
