/* _ZN4Data11ActorFollowD1Ev
 * Data::ActorFollow::~ActorFollow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68126
 * Address: 0x002ed2bd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollow
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68126
 * Status: analysis listing
 */

002ed2bc <_ZN4Data11ActorFollowD1Ev>:
  2ed2bc:	b510      	push	{r4, lr}
  2ed2be:	4b09      	ldr	r3, [pc, #36]	(2ed2e4 <_ZN4Data11ActorFollowD1Ev+0x28>)
  2ed2c0:	4a09      	ldr	r2, [pc, #36]	(2ed2e8 <_ZN4Data11ActorFollowD1Ev+0x2c>)
  2ed2c2:	1c04      	adds	r4, r0, #0
  2ed2c4:	447b      	add	r3, pc
  2ed2c6:	589a      	ldr	r2, [r3, r2]
  2ed2c8:	3208      	adds	r2, #8
  2ed2ca:	6002      	str	r2, [r0, #0]
  2ed2cc:	68c0      	ldr	r0, [r0, #12]
  2ed2ce:	2800      	cmp	r0, #0
  2ed2d0:	d001      	beq.n	2ed2d6 <_ZN4Data11ActorFollowD1Ev+0x1a>
  2ed2d2:	f794 f8a1 	bl	281418 <_ZdaPv>
  2ed2d6:	6960      	ldr	r0, [r4, #20]
  2ed2d8:	2800      	cmp	r0, #0
  2ed2da:	d001      	beq.n	2ed2e0 <_ZN4Data11ActorFollowD1Ev+0x24>
  2ed2dc:	f794 f89c 	bl	281418 <_ZdaPv>
  2ed2e0:	1c20      	adds	r0, r4, #0
  2ed2e2:	bd10      	pop	{r4, pc}
  2ed2e4:	003868c0 	.word	0x003868c0
  2ed2e8:	000011dc 	.word	0x000011dc
