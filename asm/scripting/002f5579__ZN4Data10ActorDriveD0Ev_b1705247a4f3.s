/* _ZN4Data10ActorDriveD0Ev
 * Data::ActorDrive::~ActorDrive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68738
 * Address: 0x002f5579  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDrive
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68738
 * Status: analysis listing
 */

002f5578 <_ZN4Data10ActorDriveD0Ev>:
  2f5578:	b510      	push	{r4, lr}
  2f557a:	4b08      	ldr	r3, [pc, #32]	(2f559c <_ZN4Data10ActorDriveD0Ev+0x24>)
  2f557c:	4a08      	ldr	r2, [pc, #32]	(2f55a0 <_ZN4Data10ActorDriveD0Ev+0x28>)
  2f557e:	1c04      	adds	r4, r0, #0
  2f5580:	447b      	add	r3, pc
  2f5582:	589a      	ldr	r2, [r3, r2]
  2f5584:	3208      	adds	r2, #8
  2f5586:	6002      	str	r2, [r0, #0]
  2f5588:	68c0      	ldr	r0, [r0, #12]
  2f558a:	2800      	cmp	r0, #0
  2f558c:	d001      	beq.n	2f5592 <_ZN4Data10ActorDriveD0Ev+0x1a>
  2f558e:	f78b ff43 	bl	281418 <_ZdaPv>
  2f5592:	1c20      	adds	r0, r4, #0
  2f5594:	f78b ff46 	bl	281424 <_ZdlPv>
  2f5598:	1c20      	adds	r0, r4, #0
  2f559a:	bd10      	pop	{r4, pc}
  2f559c:	0037e604 	.word	0x0037e604
  2f55a0:	00001cf0 	.word	0x00001cf0
