/* _ZN4Data13ActorCanFightD1Ev
 * Data::ActorCanFight::~ActorCanFight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50485
 * Address: 0x002ef735  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCanFight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50485
 * Status: analysis listing
 */

002ef734 <_ZN4Data13ActorCanFightD1Ev>:
  2ef734:	b510      	push	{r4, lr}
  2ef736:	4b07      	ldr	r3, [pc, #28]	(2ef754 <_ZN4Data13ActorCanFightD1Ev+0x20>)
  2ef738:	4a07      	ldr	r2, [pc, #28]	(2ef758 <_ZN4Data13ActorCanFightD1Ev+0x24>)
  2ef73a:	1c04      	adds	r4, r0, #0
  2ef73c:	447b      	add	r3, pc
  2ef73e:	589a      	ldr	r2, [r3, r2]
  2ef740:	3208      	adds	r2, #8
  2ef742:	6002      	str	r2, [r0, #0]
  2ef744:	6900      	ldr	r0, [r0, #16]
  2ef746:	2800      	cmp	r0, #0
  2ef748:	d001      	beq.n	2ef74e <_ZN4Data13ActorCanFightD1Ev+0x1a>
  2ef74a:	f791 fe65 	bl	281418 <_ZdaPv>
  2ef74e:	1c20      	adds	r0, r4, #0
  2ef750:	bd10      	pop	{r4, pc}
  2ef752:	46c0      	nop			(mov r8, r8)
  2ef754:	00384448 	.word	0x00384448
  2ef758:	00002630 	.word	0x00002630
