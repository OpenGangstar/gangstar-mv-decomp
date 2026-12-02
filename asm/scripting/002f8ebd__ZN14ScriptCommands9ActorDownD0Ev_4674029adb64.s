/* _ZN14ScriptCommands9ActorDownD0Ev
 * ScriptCommands::ActorDown::~ActorDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69637
 * Address: 0x002f8ebd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69637
 * Status: analysis listing
 */

002f8ebc <_ZN14ScriptCommands9ActorDownD0Ev>:
  2f8ebc:	b510      	push	{r4, lr}
  2f8ebe:	4b0a      	ldr	r3, [pc, #40]	(2f8ee8 <_ZN14ScriptCommands9ActorDownD0Ev+0x2c>)
  2f8ec0:	4a0a      	ldr	r2, [pc, #40]	(2f8eec <_ZN14ScriptCommands9ActorDownD0Ev+0x30>)
  2f8ec2:	1c04      	adds	r4, r0, #0
  2f8ec4:	447b      	add	r3, pc
  2f8ec6:	589a      	ldr	r2, [r3, r2]
  2f8ec8:	3208      	adds	r2, #8
  2f8eca:	6002      	str	r2, [r0, #0]
  2f8ecc:	4a08      	ldr	r2, [pc, #32]	(2f8ef0 <_ZN14ScriptCommands9ActorDownD0Ev+0x34>)
  2f8ece:	589a      	ldr	r2, [r3, r2]
  2f8ed0:	3208      	adds	r2, #8
  2f8ed2:	6082      	str	r2, [r0, #8]
  2f8ed4:	6940      	ldr	r0, [r0, #20]
  2f8ed6:	2800      	cmp	r0, #0
  2f8ed8:	d001      	beq.n	2f8ede <_ZN14ScriptCommands9ActorDownD0Ev+0x22>
  2f8eda:	f788 fa9d 	bl	281418 <_ZdaPv>
  2f8ede:	1c20      	adds	r0, r4, #0
  2f8ee0:	f788 faa0 	bl	281424 <_ZdlPv>
  2f8ee4:	1c20      	adds	r0, r4, #0
  2f8ee6:	bd10      	pop	{r4, pc}
  2f8ee8:	0037acc0 	.word	0x0037acc0
  2f8eec:	00000650 	.word	0x00000650
  2f8ef0:	000016d8 	.word	0x000016d8
