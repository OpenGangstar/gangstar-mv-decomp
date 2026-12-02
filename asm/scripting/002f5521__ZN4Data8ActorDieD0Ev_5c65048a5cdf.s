/* _ZN4Data8ActorDieD0Ev
 * Data::ActorDie::~ActorDie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69166
 * Address: 0x002f5521  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDie
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69166
 * Status: analysis listing
 */

002f5520 <_ZN4Data8ActorDieD0Ev>:
  2f5520:	b510      	push	{r4, lr}
  2f5522:	4b08      	ldr	r3, [pc, #32]	(2f5544 <_ZN4Data8ActorDieD0Ev+0x24>)
  2f5524:	4a08      	ldr	r2, [pc, #32]	(2f5548 <_ZN4Data8ActorDieD0Ev+0x28>)
  2f5526:	1c04      	adds	r4, r0, #0
  2f5528:	447b      	add	r3, pc
  2f552a:	589a      	ldr	r2, [r3, r2]
  2f552c:	3208      	adds	r2, #8
  2f552e:	6002      	str	r2, [r0, #0]
  2f5530:	6900      	ldr	r0, [r0, #16]
  2f5532:	2800      	cmp	r0, #0
  2f5534:	d001      	beq.n	2f553a <_ZN4Data8ActorDieD0Ev+0x1a>
  2f5536:	f78b ff6f 	bl	281418 <_ZdaPv>
  2f553a:	1c20      	adds	r0, r4, #0
  2f553c:	f78b ff72 	bl	281424 <_ZdlPv>
  2f5540:	1c20      	adds	r0, r4, #0
  2f5542:	bd10      	pop	{r4, pc}
  2f5544:	0037e65c 	.word	0x0037e65c
  2f5548:	00000648 	.word	0x00000648
