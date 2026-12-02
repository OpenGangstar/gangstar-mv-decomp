/* _ZN4Data16ActorStartHurdleD1Ev
 * Data::ActorStartHurdle::~ActorStartHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57218
 * Address: 0x002ec4bd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57218
 * Status: analysis listing
 */

002ec4bc <_ZN4Data16ActorStartHurdleD1Ev>:
  2ec4bc:	b510      	push	{r4, lr}
  2ec4be:	4b07      	ldr	r3, [pc, #28]	(2ec4dc <_ZN4Data16ActorStartHurdleD1Ev+0x20>)
  2ec4c0:	4a07      	ldr	r2, [pc, #28]	(2ec4e0 <_ZN4Data16ActorStartHurdleD1Ev+0x24>)
  2ec4c2:	1c04      	adds	r4, r0, #0
  2ec4c4:	447b      	add	r3, pc
  2ec4c6:	589a      	ldr	r2, [r3, r2]
  2ec4c8:	3208      	adds	r2, #8
  2ec4ca:	6002      	str	r2, [r0, #0]
  2ec4cc:	68c0      	ldr	r0, [r0, #12]
  2ec4ce:	2800      	cmp	r0, #0
  2ec4d0:	d001      	beq.n	2ec4d6 <_ZN4Data16ActorStartHurdleD1Ev+0x1a>
  2ec4d2:	f794 ffa1 	bl	281418 <_ZdaPv>
  2ec4d6:	1c20      	adds	r0, r4, #0
  2ec4d8:	bd10      	pop	{r4, pc}
  2ec4da:	46c0      	nop			(mov r8, r8)
  2ec4dc:	003876c0 	.word	0x003876c0
  2ec4e0:	00001520 	.word	0x00001520
