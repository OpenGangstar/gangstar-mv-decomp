/* _ZN4Data11ActorCombatD0Ev
 * Data::ActorCombat::~ActorCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62403
 * Address: 0x002f5471  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCombat
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62403
 * Status: analysis listing
 */

002f5470 <_ZN4Data11ActorCombatD0Ev>:
  2f5470:	b510      	push	{r4, lr}
  2f5472:	4b08      	ldr	r3, [pc, #32]	(2f5494 <_ZN4Data11ActorCombatD0Ev+0x24>)
  2f5474:	4a08      	ldr	r2, [pc, #32]	(2f5498 <_ZN4Data11ActorCombatD0Ev+0x28>)
  2f5476:	1c04      	adds	r4, r0, #0
  2f5478:	447b      	add	r3, pc
  2f547a:	589a      	ldr	r2, [r3, r2]
  2f547c:	3208      	adds	r2, #8
  2f547e:	6002      	str	r2, [r0, #0]
  2f5480:	68c0      	ldr	r0, [r0, #12]
  2f5482:	2800      	cmp	r0, #0
  2f5484:	d001      	beq.n	2f548a <_ZN4Data11ActorCombatD0Ev+0x1a>
  2f5486:	f78b ffc7 	bl	281418 <_ZdaPv>
  2f548a:	1c20      	adds	r0, r4, #0
  2f548c:	f78b ffca 	bl	281424 <_ZdlPv>
  2f5490:	1c20      	adds	r0, r4, #0
  2f5492:	bd10      	pop	{r4, pc}
  2f5494:	0037e70c 	.word	0x0037e70c
  2f5498:	00000e38 	.word	0x00000e38
