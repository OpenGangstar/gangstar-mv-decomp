/* _ZN14ScriptCommands13ObjectPlayVFXD0Ev
 * ScriptCommands::ObjectPlayVFX::~ObjectPlayVFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56716
 * Address: 0x002f8fed  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56716
 * Status: analysis listing
 */

002f8fec <_ZN14ScriptCommands13ObjectPlayVFXD0Ev>:
  2f8fec:	b510      	push	{r4, lr}
  2f8fee:	4b0a      	ldr	r3, [pc, #40]	(2f9018 <_ZN14ScriptCommands13ObjectPlayVFXD0Ev+0x2c>)
  2f8ff0:	4a0a      	ldr	r2, [pc, #40]	(2f901c <_ZN14ScriptCommands13ObjectPlayVFXD0Ev+0x30>)
  2f8ff2:	1c04      	adds	r4, r0, #0
  2f8ff4:	447b      	add	r3, pc
  2f8ff6:	589a      	ldr	r2, [r3, r2]
  2f8ff8:	3208      	adds	r2, #8
  2f8ffa:	6002      	str	r2, [r0, #0]
  2f8ffc:	4a08      	ldr	r2, [pc, #32]	(2f9020 <_ZN14ScriptCommands13ObjectPlayVFXD0Ev+0x34>)
  2f8ffe:	589a      	ldr	r2, [r3, r2]
  2f9000:	3208      	adds	r2, #8
  2f9002:	6082      	str	r2, [r0, #8]
  2f9004:	6980      	ldr	r0, [r0, #24]
  2f9006:	2800      	cmp	r0, #0
  2f9008:	d001      	beq.n	2f900e <_ZN14ScriptCommands13ObjectPlayVFXD0Ev+0x22>
  2f900a:	f788 fa05 	bl	281418 <_ZdaPv>
  2f900e:	1c20      	adds	r0, r4, #0
  2f9010:	f788 fa08 	bl	281424 <_ZdlPv>
  2f9014:	1c20      	adds	r0, r4, #0
  2f9016:	bd10      	pop	{r4, pc}
  2f9018:	0037ab90 	.word	0x0037ab90
  2f901c:	00002bdc 	.word	0x00002bdc
  2f9020:	000010e0 	.word	0x000010e0
