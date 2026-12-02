/* _ZN4Data20ActorDriveRecklesslyD1Ev
 * Data::ActorDriveRecklessly::~ActorDriveRecklessly()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55466
 * Address: 0x002ec9e5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveRecklessly
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55466
 * Status: analysis listing
 */

002ec9e4 <_ZN4Data20ActorDriveRecklesslyD1Ev>:
  2ec9e4:	b510      	push	{r4, lr}
  2ec9e6:	4b07      	ldr	r3, [pc, #28]	(2eca04 <_ZN4Data20ActorDriveRecklesslyD1Ev+0x20>)
  2ec9e8:	4a07      	ldr	r2, [pc, #28]	(2eca08 <_ZN4Data20ActorDriveRecklesslyD1Ev+0x24>)
  2ec9ea:	1c04      	adds	r4, r0, #0
  2ec9ec:	447b      	add	r3, pc
  2ec9ee:	589a      	ldr	r2, [r3, r2]
  2ec9f0:	3208      	adds	r2, #8
  2ec9f2:	6002      	str	r2, [r0, #0]
  2ec9f4:	6900      	ldr	r0, [r0, #16]
  2ec9f6:	2800      	cmp	r0, #0
  2ec9f8:	d001      	beq.n	2ec9fe <_ZN4Data20ActorDriveRecklesslyD1Ev+0x1a>
  2ec9fa:	f794 fd0d 	bl	281418 <_ZdaPv>
  2ec9fe:	1c20      	adds	r0, r4, #0
  2eca00:	bd10      	pop	{r4, pc}
  2eca02:	46c0      	nop			(mov r8, r8)
  2eca04:	00387198 	.word	0x00387198
  2eca08:	00002d54 	.word	0x00002d54
