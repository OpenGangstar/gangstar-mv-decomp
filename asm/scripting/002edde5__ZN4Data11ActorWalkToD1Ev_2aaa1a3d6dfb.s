/* _ZN4Data11ActorWalkToD1Ev
 * Data::ActorWalkTo::~ActorWalkTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67985
 * Address: 0x002edde5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWalkTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67985
 * Status: analysis listing
 */

002edde4 <_ZN4Data11ActorWalkToD1Ev>:
  2edde4:	b510      	push	{r4, lr}
  2edde6:	4b09      	ldr	r3, [pc, #36]	(2ede0c <_ZN4Data11ActorWalkToD1Ev+0x28>)
  2edde8:	4a09      	ldr	r2, [pc, #36]	(2ede10 <_ZN4Data11ActorWalkToD1Ev+0x2c>)
  2eddea:	1c04      	adds	r4, r0, #0
  2eddec:	447b      	add	r3, pc
  2eddee:	589a      	ldr	r2, [r3, r2]
  2eddf0:	3208      	adds	r2, #8
  2eddf2:	6002      	str	r2, [r0, #0]
  2eddf4:	68c0      	ldr	r0, [r0, #12]
  2eddf6:	2800      	cmp	r0, #0
  2eddf8:	d001      	beq.n	2eddfe <_ZN4Data11ActorWalkToD1Ev+0x1a>
  2eddfa:	f793 fb0d 	bl	281418 <_ZdaPv>
  2eddfe:	6960      	ldr	r0, [r4, #20]
  2ede00:	2800      	cmp	r0, #0
  2ede02:	d001      	beq.n	2ede08 <_ZN4Data11ActorWalkToD1Ev+0x24>
  2ede04:	f793 fb08 	bl	281418 <_ZdaPv>
  2ede08:	1c20      	adds	r0, r4, #0
  2ede0a:	bd10      	pop	{r4, pc}
  2ede0c:	00385d98 	.word	0x00385d98
  2ede10:	000029dc 	.word	0x000029dc
