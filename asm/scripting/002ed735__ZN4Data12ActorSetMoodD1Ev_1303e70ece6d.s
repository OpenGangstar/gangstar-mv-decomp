/* _ZN4Data12ActorSetMoodD1Ev
 * Data::ActorSetMood::~ActorSetMood()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62639
 * Address: 0x002ed735  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetMood
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62639
 * Status: analysis listing
 */

002ed734 <_ZN4Data12ActorSetMoodD1Ev>:
  2ed734:	b510      	push	{r4, lr}
  2ed736:	4b07      	ldr	r3, [pc, #28]	(2ed754 <_ZN4Data12ActorSetMoodD1Ev+0x20>)
  2ed738:	4a07      	ldr	r2, [pc, #28]	(2ed758 <_ZN4Data12ActorSetMoodD1Ev+0x24>)
  2ed73a:	1c04      	adds	r4, r0, #0
  2ed73c:	447b      	add	r3, pc
  2ed73e:	589a      	ldr	r2, [r3, r2]
  2ed740:	3208      	adds	r2, #8
  2ed742:	6002      	str	r2, [r0, #0]
  2ed744:	6900      	ldr	r0, [r0, #16]
  2ed746:	2800      	cmp	r0, #0
  2ed748:	d001      	beq.n	2ed74e <_ZN4Data12ActorSetMoodD1Ev+0x1a>
  2ed74a:	f793 fe65 	bl	281418 <_ZdaPv>
  2ed74e:	1c20      	adds	r0, r4, #0
  2ed750:	bd10      	pop	{r4, pc}
  2ed752:	46c0      	nop			(mov r8, r8)
  2ed754:	00386448 	.word	0x00386448
  2ed758:	0000268c 	.word	0x0000268c
