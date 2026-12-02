/* _ZN4Data12ActorDriveToD1Ev
 * Data::ActorDriveTo::~ActorDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52767
 * Address: 0x002ecab5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52767
 * Status: analysis listing
 */

002ecab4 <_ZN4Data12ActorDriveToD1Ev>:
  2ecab4:	b510      	push	{r4, lr}
  2ecab6:	4b09      	ldr	r3, [pc, #36]	(2ecadc <_ZN4Data12ActorDriveToD1Ev+0x28>)
  2ecab8:	4a09      	ldr	r2, [pc, #36]	(2ecae0 <_ZN4Data12ActorDriveToD1Ev+0x2c>)
  2ecaba:	1c04      	adds	r4, r0, #0
  2ecabc:	447b      	add	r3, pc
  2ecabe:	589a      	ldr	r2, [r3, r2]
  2ecac0:	3208      	adds	r2, #8
  2ecac2:	6002      	str	r2, [r0, #0]
  2ecac4:	68c0      	ldr	r0, [r0, #12]
  2ecac6:	2800      	cmp	r0, #0
  2ecac8:	d001      	beq.n	2ecace <_ZN4Data12ActorDriveToD1Ev+0x1a>
  2ecaca:	f794 fca5 	bl	281418 <_ZdaPv>
  2ecace:	6960      	ldr	r0, [r4, #20]
  2ecad0:	2800      	cmp	r0, #0
  2ecad2:	d001      	beq.n	2ecad8 <_ZN4Data12ActorDriveToD1Ev+0x24>
  2ecad4:	f794 fca0 	bl	281418 <_ZdaPv>
  2ecad8:	1c20      	adds	r0, r4, #0
  2ecada:	bd10      	pop	{r4, pc}
  2ecadc:	003870c8 	.word	0x003870c8
  2ecae0:	000031b0 	.word	0x000031b0
