/* _ZN4Data13ActorShutdownD1Ev
 * Data::ActorShutdown::~ActorShutdown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51468
 * Address: 0x002ed8a5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShutdown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51468
 * Status: analysis listing
 */

002ed8a4 <_ZN4Data13ActorShutdownD1Ev>:
  2ed8a4:	b510      	push	{r4, lr}
  2ed8a6:	4b07      	ldr	r3, [pc, #28]	(2ed8c4 <_ZN4Data13ActorShutdownD1Ev+0x20>)
  2ed8a8:	4a07      	ldr	r2, [pc, #28]	(2ed8c8 <_ZN4Data13ActorShutdownD1Ev+0x24>)
  2ed8aa:	1c04      	adds	r4, r0, #0
  2ed8ac:	447b      	add	r3, pc
  2ed8ae:	589a      	ldr	r2, [r3, r2]
  2ed8b0:	3208      	adds	r2, #8
  2ed8b2:	6002      	str	r2, [r0, #0]
  2ed8b4:	68c0      	ldr	r0, [r0, #12]
  2ed8b6:	2800      	cmp	r0, #0
  2ed8b8:	d001      	beq.n	2ed8be <_ZN4Data13ActorShutdownD1Ev+0x1a>
  2ed8ba:	f793 fdad 	bl	281418 <_ZdaPv>
  2ed8be:	1c20      	adds	r0, r4, #0
  2ed8c0:	bd10      	pop	{r4, pc}
  2ed8c2:	46c0      	nop			(mov r8, r8)
  2ed8c4:	003862d8 	.word	0x003862d8
  2ed8c8:	000029ac 	.word	0x000029ac
