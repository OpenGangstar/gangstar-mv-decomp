/* _ZN4Data13ActorCanFightD0Ev
 * Data::ActorCanFight::~ActorCanFight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56001
 * Address: 0x002f5445  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCanFight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56001
 * Status: analysis listing
 */

002f5444 <_ZN4Data13ActorCanFightD0Ev>:
  2f5444:	b510      	push	{r4, lr}
  2f5446:	4b08      	ldr	r3, [pc, #32]	(2f5468 <_ZN4Data13ActorCanFightD0Ev+0x24>)
  2f5448:	4a08      	ldr	r2, [pc, #32]	(2f546c <_ZN4Data13ActorCanFightD0Ev+0x28>)
  2f544a:	1c04      	adds	r4, r0, #0
  2f544c:	447b      	add	r3, pc
  2f544e:	589a      	ldr	r2, [r3, r2]
  2f5450:	3208      	adds	r2, #8
  2f5452:	6002      	str	r2, [r0, #0]
  2f5454:	6900      	ldr	r0, [r0, #16]
  2f5456:	2800      	cmp	r0, #0
  2f5458:	d001      	beq.n	2f545e <_ZN4Data13ActorCanFightD0Ev+0x1a>
  2f545a:	f78b ffdd 	bl	281418 <_ZdaPv>
  2f545e:	1c20      	adds	r0, r4, #0
  2f5460:	f78b ffe0 	bl	281424 <_ZdlPv>
  2f5464:	1c20      	adds	r0, r4, #0
  2f5466:	bd10      	pop	{r4, pc}
  2f5468:	0037e738 	.word	0x0037e738
  2f546c:	00002630 	.word	0x00002630
