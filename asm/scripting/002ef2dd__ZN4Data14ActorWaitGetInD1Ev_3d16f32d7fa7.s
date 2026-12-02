/* _ZN4Data14ActorWaitGetInD1Ev
 * Data::ActorWaitGetIn::~ActorWaitGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50087
 * Address: 0x002ef2dd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50087
 * Status: analysis listing
 */

002ef2dc <_ZN4Data14ActorWaitGetInD1Ev>:
  2ef2dc:	b510      	push	{r4, lr}
  2ef2de:	4b09      	ldr	r3, [pc, #36]	(2ef304 <_ZN4Data14ActorWaitGetInD1Ev+0x28>)
  2ef2e0:	4a09      	ldr	r2, [pc, #36]	(2ef308 <_ZN4Data14ActorWaitGetInD1Ev+0x2c>)
  2ef2e2:	1c04      	adds	r4, r0, #0
  2ef2e4:	447b      	add	r3, pc
  2ef2e6:	589a      	ldr	r2, [r3, r2]
  2ef2e8:	3208      	adds	r2, #8
  2ef2ea:	6002      	str	r2, [r0, #0]
  2ef2ec:	68c0      	ldr	r0, [r0, #12]
  2ef2ee:	2800      	cmp	r0, #0
  2ef2f0:	d001      	beq.n	2ef2f6 <_ZN4Data14ActorWaitGetInD1Ev+0x1a>
  2ef2f2:	f792 f891 	bl	281418 <_ZdaPv>
  2ef2f6:	6960      	ldr	r0, [r4, #20]
  2ef2f8:	2800      	cmp	r0, #0
  2ef2fa:	d001      	beq.n	2ef300 <_ZN4Data14ActorWaitGetInD1Ev+0x24>
  2ef2fc:	f792 f88c 	bl	281418 <_ZdaPv>
  2ef300:	1c20      	adds	r0, r4, #0
  2ef302:	bd10      	pop	{r4, pc}
  2ef304:	003848a0 	.word	0x003848a0
  2ef308:	0000320c 	.word	0x0000320c
