/* _ZN4Data9ActorGoToD1Ev
 * Data::ActorGoTo::~ActorGoTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57405
 * Address: 0x002ec405  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGoTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57405
 * Status: analysis listing
 */

002ec404 <_ZN4Data9ActorGoToD1Ev>:
  2ec404:	b510      	push	{r4, lr}
  2ec406:	4b07      	ldr	r3, [pc, #28]	(2ec424 <_ZN4Data9ActorGoToD1Ev+0x20>)
  2ec408:	4a07      	ldr	r2, [pc, #28]	(2ec428 <_ZN4Data9ActorGoToD1Ev+0x24>)
  2ec40a:	1c04      	adds	r4, r0, #0
  2ec40c:	447b      	add	r3, pc
  2ec40e:	589a      	ldr	r2, [r3, r2]
  2ec410:	3208      	adds	r2, #8
  2ec412:	6002      	str	r2, [r0, #0]
  2ec414:	68c0      	ldr	r0, [r0, #12]
  2ec416:	2800      	cmp	r0, #0
  2ec418:	d001      	beq.n	2ec41e <_ZN4Data9ActorGoToD1Ev+0x1a>
  2ec41a:	f794 fffd 	bl	281418 <_ZdaPv>
  2ec41e:	1c20      	adds	r0, r4, #0
  2ec420:	bd10      	pop	{r4, pc}
  2ec422:	46c0      	nop			(mov r8, r8)
  2ec424:	00387778 	.word	0x00387778
  2ec428:	00002488 	.word	0x00002488
