/* _ZN14ScriptCommands15ObjectToProtectD0Ev
 * ScriptCommands::ObjectToProtect::~ObjectToProtect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48584
 * Address: 0x002f911d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48584
 * Status: analysis listing
 */

002f911c <_ZN14ScriptCommands15ObjectToProtectD0Ev>:
  2f911c:	b510      	push	{r4, lr}
  2f911e:	4b0a      	ldr	r3, [pc, #40]	(2f9148 <_ZN14ScriptCommands15ObjectToProtectD0Ev+0x2c>)
  2f9120:	4a0a      	ldr	r2, [pc, #40]	(2f914c <_ZN14ScriptCommands15ObjectToProtectD0Ev+0x30>)
  2f9122:	1c04      	adds	r4, r0, #0
  2f9124:	447b      	add	r3, pc
  2f9126:	589a      	ldr	r2, [r3, r2]
  2f9128:	3208      	adds	r2, #8
  2f912a:	6002      	str	r2, [r0, #0]
  2f912c:	4a08      	ldr	r2, [pc, #32]	(2f9150 <_ZN14ScriptCommands15ObjectToProtectD0Ev+0x34>)
  2f912e:	589a      	ldr	r2, [r3, r2]
  2f9130:	3208      	adds	r2, #8
  2f9132:	6082      	str	r2, [r0, #8]
  2f9134:	6980      	ldr	r0, [r0, #24]
  2f9136:	2800      	cmp	r0, #0
  2f9138:	d001      	beq.n	2f913e <_ZN14ScriptCommands15ObjectToProtectD0Ev+0x22>
  2f913a:	f788 f96d 	bl	281418 <_ZdaPv>
  2f913e:	1c20      	adds	r0, r4, #0
  2f9140:	f788 f970 	bl	281424 <_ZdlPv>
  2f9144:	1c20      	adds	r0, r4, #0
  2f9146:	bd10      	pop	{r4, pc}
  2f9148:	0037aa60 	.word	0x0037aa60
  2f914c:	00001294 	.word	0x00001294
  2f9150:	00001a6c 	.word	0x00001a6c
