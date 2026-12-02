/* _ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED0Ev
 * ScriptCommand<Data::ActorSetTargetDestination>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59518
 * Address: 0x002f6f45  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59518
 * Status: analysis listing
 */

002f6f44 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED0Ev>:
  2f6f44:	b510      	push	{r4, lr}
  2f6f46:	4b0a      	ldr	r3, [pc, #40]	(2f6f70 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED0Ev+0x2c>)
  2f6f48:	4a0a      	ldr	r2, [pc, #40]	(2f6f74 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED0Ev+0x30>)
  2f6f4a:	1c04      	adds	r4, r0, #0
  2f6f4c:	447b      	add	r3, pc
  2f6f4e:	589a      	ldr	r2, [r3, r2]
  2f6f50:	3208      	adds	r2, #8
  2f6f52:	6002      	str	r2, [r0, #0]
  2f6f54:	4a08      	ldr	r2, [pc, #32]	(2f6f78 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED0Ev+0x34>)
  2f6f56:	589a      	ldr	r2, [r3, r2]
  2f6f58:	3208      	adds	r2, #8
  2f6f5a:	6082      	str	r2, [r0, #8]
  2f6f5c:	6940      	ldr	r0, [r0, #20]
  2f6f5e:	2800      	cmp	r0, #0
  2f6f60:	d001      	beq.n	2f6f66 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED0Ev+0x22>
  2f6f62:	f78a fa59 	bl	281418 <_ZdaPv>
  2f6f66:	1c20      	adds	r0, r4, #0
  2f6f68:	f78a fa5c 	bl	281424 <_ZdlPv>
  2f6f6c:	1c20      	adds	r0, r4, #0
  2f6f6e:	bd10      	pop	{r4, pc}
  2f6f70:	0037cc38 	.word	0x0037cc38
  2f6f74:	000006bc 	.word	0x000006bc
  2f6f78:	00001bd0 	.word	0x00001bd0
