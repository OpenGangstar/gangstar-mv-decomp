/* _ZN4Data20ActorDriveRecklesslyD0Ev
 * Data::ActorDriveRecklessly::~ActorDriveRecklessly()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58397
 * Address: 0x002f55a5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveRecklessly
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58397
 * Status: analysis listing
 */

002f55a4 <_ZN4Data20ActorDriveRecklesslyD0Ev>:
  2f55a4:	b510      	push	{r4, lr}
  2f55a6:	4b08      	ldr	r3, [pc, #32]	(2f55c8 <_ZN4Data20ActorDriveRecklesslyD0Ev+0x24>)
  2f55a8:	4a08      	ldr	r2, [pc, #32]	(2f55cc <_ZN4Data20ActorDriveRecklesslyD0Ev+0x28>)
  2f55aa:	1c04      	adds	r4, r0, #0
  2f55ac:	447b      	add	r3, pc
  2f55ae:	589a      	ldr	r2, [r3, r2]
  2f55b0:	3208      	adds	r2, #8
  2f55b2:	6002      	str	r2, [r0, #0]
  2f55b4:	6900      	ldr	r0, [r0, #16]
  2f55b6:	2800      	cmp	r0, #0
  2f55b8:	d001      	beq.n	2f55be <_ZN4Data20ActorDriveRecklesslyD0Ev+0x1a>
  2f55ba:	f78b ff2d 	bl	281418 <_ZdaPv>
  2f55be:	1c20      	adds	r0, r4, #0
  2f55c0:	f78b ff30 	bl	281424 <_ZdlPv>
  2f55c4:	1c20      	adds	r0, r4, #0
  2f55c6:	bd10      	pop	{r4, pc}
  2f55c8:	0037e5d8 	.word	0x0037e5d8
  2f55cc:	00002d54 	.word	0x00002d54
