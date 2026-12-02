/* _ZN4Data12ActorDriveToD2Ev
 * Data::ActorDriveTo::~ActorDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57505
 * Address: 0x002eca0d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57505
 * Status: analysis listing
 */

002eca0c <_ZN4Data12ActorDriveToD2Ev>:
  2eca0c:	b510      	push	{r4, lr}
  2eca0e:	4b09      	ldr	r3, [pc, #36]	(2eca34 <_ZN4Data12ActorDriveToD2Ev+0x28>)
  2eca10:	4a09      	ldr	r2, [pc, #36]	(2eca38 <_ZN4Data12ActorDriveToD2Ev+0x2c>)
  2eca12:	1c04      	adds	r4, r0, #0
  2eca14:	447b      	add	r3, pc
  2eca16:	589a      	ldr	r2, [r3, r2]
  2eca18:	3208      	adds	r2, #8
  2eca1a:	6002      	str	r2, [r0, #0]
  2eca1c:	68c0      	ldr	r0, [r0, #12]
  2eca1e:	2800      	cmp	r0, #0
  2eca20:	d001      	beq.n	2eca26 <_ZN4Data12ActorDriveToD2Ev+0x1a>
  2eca22:	f794 fcf9 	bl	281418 <_ZdaPv>
  2eca26:	6960      	ldr	r0, [r4, #20]
  2eca28:	2800      	cmp	r0, #0
  2eca2a:	d001      	beq.n	2eca30 <_ZN4Data12ActorDriveToD2Ev+0x24>
  2eca2c:	f794 fcf4 	bl	281418 <_ZdaPv>
  2eca30:	1c20      	adds	r0, r4, #0
  2eca32:	bd10      	pop	{r4, pc}
  2eca34:	00387170 	.word	0x00387170
  2eca38:	000031b0 	.word	0x000031b0
