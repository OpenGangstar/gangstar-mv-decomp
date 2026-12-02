/* _ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED1Ev
 * ScriptCommand<Data::ActorSetTargetDestination>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57673
 * Address: 0x002ee099  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57673
 * Status: analysis listing
 */

002ee098 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED1Ev>:
  2ee098:	b510      	push	{r4, lr}
  2ee09a:	4b09      	ldr	r3, [pc, #36]	(2ee0c0 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED1Ev+0x28>)
  2ee09c:	4a09      	ldr	r2, [pc, #36]	(2ee0c4 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED1Ev+0x2c>)
  2ee09e:	1c04      	adds	r4, r0, #0
  2ee0a0:	447b      	add	r3, pc
  2ee0a2:	589a      	ldr	r2, [r3, r2]
  2ee0a4:	3208      	adds	r2, #8
  2ee0a6:	6002      	str	r2, [r0, #0]
  2ee0a8:	4a07      	ldr	r2, [pc, #28]	(2ee0c8 <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED1Ev+0x30>)
  2ee0aa:	589a      	ldr	r2, [r3, r2]
  2ee0ac:	3208      	adds	r2, #8
  2ee0ae:	6082      	str	r2, [r0, #8]
  2ee0b0:	6940      	ldr	r0, [r0, #20]
  2ee0b2:	2800      	cmp	r0, #0
  2ee0b4:	d001      	beq.n	2ee0ba <_ZN13ScriptCommandIN4Data25ActorSetTargetDestinationEED1Ev+0x22>
  2ee0b6:	f793 f9af 	bl	281418 <_ZdaPv>
  2ee0ba:	1c20      	adds	r0, r4, #0
  2ee0bc:	bd10      	pop	{r4, pc}
  2ee0be:	46c0      	nop			(mov r8, r8)
  2ee0c0:	00385ae4 	.word	0x00385ae4
  2ee0c4:	000006bc 	.word	0x000006bc
  2ee0c8:	00001bd0 	.word	0x00001bd0
