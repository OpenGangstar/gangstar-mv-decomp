/* _ZN14ScriptCommands14ActorExitClimbD1Ev
 * ScriptCommands::ActorExitClimb::~ActorExitClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60376
 * Address: 0x002ec669  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60376
 * Status: analysis listing
 */

002ec668 <_ZN14ScriptCommands14ActorExitClimbD1Ev>:
  2ec668:	b510      	push	{r4, lr}
  2ec66a:	4b09      	ldr	r3, [pc, #36]	(2ec690 <_ZN14ScriptCommands14ActorExitClimbD1Ev+0x28>)
  2ec66c:	4a09      	ldr	r2, [pc, #36]	(2ec694 <_ZN14ScriptCommands14ActorExitClimbD1Ev+0x2c>)
  2ec66e:	1c04      	adds	r4, r0, #0
  2ec670:	447b      	add	r3, pc
  2ec672:	589a      	ldr	r2, [r3, r2]
  2ec674:	3208      	adds	r2, #8
  2ec676:	6002      	str	r2, [r0, #0]
  2ec678:	4a07      	ldr	r2, [pc, #28]	(2ec698 <_ZN14ScriptCommands14ActorExitClimbD1Ev+0x30>)
  2ec67a:	589a      	ldr	r2, [r3, r2]
  2ec67c:	3208      	adds	r2, #8
  2ec67e:	6082      	str	r2, [r0, #8]
  2ec680:	6940      	ldr	r0, [r0, #20]
  2ec682:	2800      	cmp	r0, #0
  2ec684:	d001      	beq.n	2ec68a <_ZN14ScriptCommands14ActorExitClimbD1Ev+0x22>
  2ec686:	f794 fec7 	bl	281418 <_ZdaPv>
  2ec68a:	1c20      	adds	r0, r4, #0
  2ec68c:	bd10      	pop	{r4, pc}
  2ec68e:	46c0      	nop			(mov r8, r8)
  2ec690:	00387514 	.word	0x00387514
  2ec694:	0000130c 	.word	0x0000130c
  2ec698:	00000530 	.word	0x00000530
