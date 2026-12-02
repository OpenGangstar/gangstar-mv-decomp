/* _ZN4Data14ActorExitClimbD1Ev
 * Data::ActorExitClimb::~ActorExitClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62911
 * Address: 0x002ec6e5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorExitClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62911
 * Status: analysis listing
 */

002ec6e4 <_ZN4Data14ActorExitClimbD1Ev>:
  2ec6e4:	b510      	push	{r4, lr}
  2ec6e6:	4b07      	ldr	r3, [pc, #28]	(2ec704 <_ZN4Data14ActorExitClimbD1Ev+0x20>)
  2ec6e8:	4a07      	ldr	r2, [pc, #28]	(2ec708 <_ZN4Data14ActorExitClimbD1Ev+0x24>)
  2ec6ea:	1c04      	adds	r4, r0, #0
  2ec6ec:	447b      	add	r3, pc
  2ec6ee:	589a      	ldr	r2, [r3, r2]
  2ec6f0:	3208      	adds	r2, #8
  2ec6f2:	6002      	str	r2, [r0, #0]
  2ec6f4:	68c0      	ldr	r0, [r0, #12]
  2ec6f6:	2800      	cmp	r0, #0
  2ec6f8:	d001      	beq.n	2ec6fe <_ZN4Data14ActorExitClimbD1Ev+0x1a>
  2ec6fa:	f794 fe8d 	bl	281418 <_ZdaPv>
  2ec6fe:	1c20      	adds	r0, r4, #0
  2ec700:	bd10      	pop	{r4, pc}
  2ec702:	46c0      	nop			(mov r8, r8)
  2ec704:	00387498 	.word	0x00387498
  2ec708:	00000530 	.word	0x00000530
