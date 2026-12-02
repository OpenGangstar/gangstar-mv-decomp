/* _ZN4Data13ActorWaitStopD1Ev
 * Data::ActorWaitStop::~ActorWaitStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71390
 * Address: 0x002ef455  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71390
 * Status: analysis listing
 */

002ef454 <_ZN4Data13ActorWaitStopD1Ev>:
  2ef454:	b510      	push	{r4, lr}
  2ef456:	4b07      	ldr	r3, [pc, #28]	(2ef474 <_ZN4Data13ActorWaitStopD1Ev+0x20>)
  2ef458:	4a07      	ldr	r2, [pc, #28]	(2ef478 <_ZN4Data13ActorWaitStopD1Ev+0x24>)
  2ef45a:	1c04      	adds	r4, r0, #0
  2ef45c:	447b      	add	r3, pc
  2ef45e:	589a      	ldr	r2, [r3, r2]
  2ef460:	3208      	adds	r2, #8
  2ef462:	6002      	str	r2, [r0, #0]
  2ef464:	68c0      	ldr	r0, [r0, #12]
  2ef466:	2800      	cmp	r0, #0
  2ef468:	d001      	beq.n	2ef46e <_ZN4Data13ActorWaitStopD1Ev+0x1a>
  2ef46a:	f791 ffd5 	bl	281418 <_ZdaPv>
  2ef46e:	1c20      	adds	r0, r4, #0
  2ef470:	bd10      	pop	{r4, pc}
  2ef472:	46c0      	nop			(mov r8, r8)
  2ef474:	00384728 	.word	0x00384728
  2ef478:	00003058 	.word	0x00003058
