/* _ZN14ScriptCommands15ActorRepositionD0Ev
 * ScriptCommands::ActorReposition::~ActorReposition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71356
 * Address: 0x002f9545  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71356
 * Status: analysis listing
 */

002f9544 <_ZN14ScriptCommands15ActorRepositionD0Ev>:
  2f9544:	b510      	push	{r4, lr}
  2f9546:	4b0a      	ldr	r3, [pc, #40]	(2f9570 <_ZN14ScriptCommands15ActorRepositionD0Ev+0x2c>)
  2f9548:	4a0a      	ldr	r2, [pc, #40]	(2f9574 <_ZN14ScriptCommands15ActorRepositionD0Ev+0x30>)
  2f954a:	1c04      	adds	r4, r0, #0
  2f954c:	447b      	add	r3, pc
  2f954e:	589a      	ldr	r2, [r3, r2]
  2f9550:	3208      	adds	r2, #8
  2f9552:	6002      	str	r2, [r0, #0]
  2f9554:	4a08      	ldr	r2, [pc, #32]	(2f9578 <_ZN14ScriptCommands15ActorRepositionD0Ev+0x34>)
  2f9556:	589a      	ldr	r2, [r3, r2]
  2f9558:	3208      	adds	r2, #8
  2f955a:	6082      	str	r2, [r0, #8]
  2f955c:	6940      	ldr	r0, [r0, #20]
  2f955e:	2800      	cmp	r0, #0
  2f9560:	d001      	beq.n	2f9566 <_ZN14ScriptCommands15ActorRepositionD0Ev+0x22>
  2f9562:	f787 ff59 	bl	281418 <_ZdaPv>
  2f9566:	1c20      	adds	r0, r4, #0
  2f9568:	f787 ff5c 	bl	281424 <_ZdlPv>
  2f956c:	1c20      	adds	r0, r4, #0
  2f956e:	bd10      	pop	{r4, pc}
  2f9570:	0037a638 	.word	0x0037a638
  2f9574:	00002d94 	.word	0x00002d94
  2f9578:	000035b8 	.word	0x000035b8
