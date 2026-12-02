/* _ZN4Data17ActorAllowCatchupD0Ev
 * Data::ActorAllowCatchup::~ActorAllowCatchup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53195
 * Address: 0x002f5395  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAllowCatchup
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53195
 * Status: analysis listing
 */

002f5394 <_ZN4Data17ActorAllowCatchupD0Ev>:
  2f5394:	b510      	push	{r4, lr}
  2f5396:	4b08      	ldr	r3, [pc, #32]	(2f53b8 <_ZN4Data17ActorAllowCatchupD0Ev+0x24>)
  2f5398:	4a08      	ldr	r2, [pc, #32]	(2f53bc <_ZN4Data17ActorAllowCatchupD0Ev+0x28>)
  2f539a:	1c04      	adds	r4, r0, #0
  2f539c:	447b      	add	r3, pc
  2f539e:	589a      	ldr	r2, [r3, r2]
  2f53a0:	3208      	adds	r2, #8
  2f53a2:	6002      	str	r2, [r0, #0]
  2f53a4:	68c0      	ldr	r0, [r0, #12]
  2f53a6:	2800      	cmp	r0, #0
  2f53a8:	d001      	beq.n	2f53ae <_ZN4Data17ActorAllowCatchupD0Ev+0x1a>
  2f53aa:	f78c f835 	bl	281418 <_ZdaPv>
  2f53ae:	1c20      	adds	r0, r4, #0
  2f53b0:	f78c f838 	bl	281424 <_ZdlPv>
  2f53b4:	1c20      	adds	r0, r4, #0
  2f53b6:	bd10      	pop	{r4, pc}
  2f53b8:	0037e7e8 	.word	0x0037e7e8
  2f53bc:	00002fbc 	.word	0x00002fbc
