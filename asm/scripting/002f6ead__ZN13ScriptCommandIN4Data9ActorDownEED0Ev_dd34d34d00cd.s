/* _ZN13ScriptCommandIN4Data9ActorDownEED0Ev
 * ScriptCommand<Data::ActorDown>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69521
 * Address: 0x002f6ead  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69521
 * Status: analysis listing
 */

002f6eac <_ZN13ScriptCommandIN4Data9ActorDownEED0Ev>:
  2f6eac:	b510      	push	{r4, lr}
  2f6eae:	4b0a      	ldr	r3, [pc, #40]	(2f6ed8 <_ZN13ScriptCommandIN4Data9ActorDownEED0Ev+0x2c>)
  2f6eb0:	4a0a      	ldr	r2, [pc, #40]	(2f6edc <_ZN13ScriptCommandIN4Data9ActorDownEED0Ev+0x30>)
  2f6eb2:	1c04      	adds	r4, r0, #0
  2f6eb4:	447b      	add	r3, pc
  2f6eb6:	589a      	ldr	r2, [r3, r2]
  2f6eb8:	3208      	adds	r2, #8
  2f6eba:	6002      	str	r2, [r0, #0]
  2f6ebc:	4a08      	ldr	r2, [pc, #32]	(2f6ee0 <_ZN13ScriptCommandIN4Data9ActorDownEED0Ev+0x34>)
  2f6ebe:	589a      	ldr	r2, [r3, r2]
  2f6ec0:	3208      	adds	r2, #8
  2f6ec2:	6082      	str	r2, [r0, #8]
  2f6ec4:	6940      	ldr	r0, [r0, #20]
  2f6ec6:	2800      	cmp	r0, #0
  2f6ec8:	d001      	beq.n	2f6ece <_ZN13ScriptCommandIN4Data9ActorDownEED0Ev+0x22>
  2f6eca:	f78a faa5 	bl	281418 <_ZdaPv>
  2f6ece:	1c20      	adds	r0, r4, #0
  2f6ed0:	f78a faa8 	bl	281424 <_ZdlPv>
  2f6ed4:	1c20      	adds	r0, r4, #0
  2f6ed6:	bd10      	pop	{r4, pc}
  2f6ed8:	0037ccd0 	.word	0x0037ccd0
  2f6edc:	00000650 	.word	0x00000650
  2f6ee0:	000016d8 	.word	0x000016d8
