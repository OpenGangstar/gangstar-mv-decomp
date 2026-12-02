/* _ZN13ScriptCommandIN4Data9ActorWalkEED0Ev
 * ScriptCommand<Data::ActorWalk>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47366
 * Address: 0x002f7ad9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47366
 * Status: analysis listing
 */

002f7ad8 <_ZN13ScriptCommandIN4Data9ActorWalkEED0Ev>:
  2f7ad8:	b510      	push	{r4, lr}
  2f7ada:	4b0a      	ldr	r3, [pc, #40]	(2f7b04 <_ZN13ScriptCommandIN4Data9ActorWalkEED0Ev+0x2c>)
  2f7adc:	4a0a      	ldr	r2, [pc, #40]	(2f7b08 <_ZN13ScriptCommandIN4Data9ActorWalkEED0Ev+0x30>)
  2f7ade:	1c04      	adds	r4, r0, #0
  2f7ae0:	447b      	add	r3, pc
  2f7ae2:	589a      	ldr	r2, [r3, r2]
  2f7ae4:	3208      	adds	r2, #8
  2f7ae6:	6002      	str	r2, [r0, #0]
  2f7ae8:	4a08      	ldr	r2, [pc, #32]	(2f7b0c <_ZN13ScriptCommandIN4Data9ActorWalkEED0Ev+0x34>)
  2f7aea:	589a      	ldr	r2, [r3, r2]
  2f7aec:	3208      	adds	r2, #8
  2f7aee:	6082      	str	r2, [r0, #8]
  2f7af0:	6980      	ldr	r0, [r0, #24]
  2f7af2:	2800      	cmp	r0, #0
  2f7af4:	d001      	beq.n	2f7afa <_ZN13ScriptCommandIN4Data9ActorWalkEED0Ev+0x22>
  2f7af6:	f789 fc8f 	bl	281418 <_ZdaPv>
  2f7afa:	1c20      	adds	r0, r4, #0
  2f7afc:	f789 fc92 	bl	281424 <_ZdlPv>
  2f7b00:	1c20      	adds	r0, r4, #0
  2f7b02:	bd10      	pop	{r4, pc}
  2f7b04:	0037c0a4 	.word	0x0037c0a4
  2f7b08:	00001c60 	.word	0x00001c60
  2f7b0c:	00002e34 	.word	0x00002e34
