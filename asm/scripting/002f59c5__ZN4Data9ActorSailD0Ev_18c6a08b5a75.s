/* _ZN4Data9ActorSailD0Ev
 * Data::ActorSail::~ActorSail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46054
 * Address: 0x002f59c5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSail
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46054
 * Status: analysis listing
 */

002f59c4 <_ZN4Data9ActorSailD0Ev>:
  2f59c4:	b510      	push	{r4, lr}
  2f59c6:	4b08      	ldr	r3, [pc, #32]	(2f59e8 <_ZN4Data9ActorSailD0Ev+0x24>)
  2f59c8:	4a08      	ldr	r2, [pc, #32]	(2f59ec <_ZN4Data9ActorSailD0Ev+0x28>)
  2f59ca:	1c04      	adds	r4, r0, #0
  2f59cc:	447b      	add	r3, pc
  2f59ce:	589a      	ldr	r2, [r3, r2]
  2f59d0:	3208      	adds	r2, #8
  2f59d2:	6002      	str	r2, [r0, #0]
  2f59d4:	68c0      	ldr	r0, [r0, #12]
  2f59d6:	2800      	cmp	r0, #0
  2f59d8:	d001      	beq.n	2f59de <_ZN4Data9ActorSailD0Ev+0x1a>
  2f59da:	f78b fd1d 	bl	281418 <_ZdaPv>
  2f59de:	1c20      	adds	r0, r4, #0
  2f59e0:	f78b fd20 	bl	281424 <_ZdlPv>
  2f59e4:	1c20      	adds	r0, r4, #0
  2f59e6:	bd10      	pop	{r4, pc}
  2f59e8:	0037e1b8 	.word	0x0037e1b8
  2f59ec:	00001fdc 	.word	0x00001fdc
