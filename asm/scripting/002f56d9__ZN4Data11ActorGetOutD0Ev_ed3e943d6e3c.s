/* _ZN4Data11ActorGetOutD0Ev
 * Data::ActorGetOut::~ActorGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71964
 * Address: 0x002f56d9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71964
 * Status: analysis listing
 */

002f56d8 <_ZN4Data11ActorGetOutD0Ev>:
  2f56d8:	b510      	push	{r4, lr}
  2f56da:	4b08      	ldr	r3, [pc, #32]	(2f56fc <_ZN4Data11ActorGetOutD0Ev+0x24>)
  2f56dc:	4a08      	ldr	r2, [pc, #32]	(2f5700 <_ZN4Data11ActorGetOutD0Ev+0x28>)
  2f56de:	1c04      	adds	r4, r0, #0
  2f56e0:	447b      	add	r3, pc
  2f56e2:	589a      	ldr	r2, [r3, r2]
  2f56e4:	3208      	adds	r2, #8
  2f56e6:	6002      	str	r2, [r0, #0]
  2f56e8:	6900      	ldr	r0, [r0, #16]
  2f56ea:	2800      	cmp	r0, #0
  2f56ec:	d001      	beq.n	2f56f2 <_ZN4Data11ActorGetOutD0Ev+0x1a>
  2f56ee:	f78b fe93 	bl	281418 <_ZdaPv>
  2f56f2:	1c20      	adds	r0, r4, #0
  2f56f4:	f78b fe96 	bl	281424 <_ZdlPv>
  2f56f8:	1c20      	adds	r0, r4, #0
  2f56fa:	bd10      	pop	{r4, pc}
  2f56fc:	0037e4a4 	.word	0x0037e4a4
  2f5700:	00001ffc 	.word	0x00001ffc
