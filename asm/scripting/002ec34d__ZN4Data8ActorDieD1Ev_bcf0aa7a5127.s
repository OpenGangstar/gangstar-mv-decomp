/* _ZN4Data8ActorDieD1Ev
 * Data::ActorDie::~ActorDie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60810
 * Address: 0x002ec34d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDie
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60810
 * Status: analysis listing
 */

002ec34c <_ZN4Data8ActorDieD1Ev>:
  2ec34c:	b510      	push	{r4, lr}
  2ec34e:	4b07      	ldr	r3, [pc, #28]	(2ec36c <_ZN4Data8ActorDieD1Ev+0x20>)
  2ec350:	4a07      	ldr	r2, [pc, #28]	(2ec370 <_ZN4Data8ActorDieD1Ev+0x24>)
  2ec352:	1c04      	adds	r4, r0, #0
  2ec354:	447b      	add	r3, pc
  2ec356:	589a      	ldr	r2, [r3, r2]
  2ec358:	3208      	adds	r2, #8
  2ec35a:	6002      	str	r2, [r0, #0]
  2ec35c:	6900      	ldr	r0, [r0, #16]
  2ec35e:	2800      	cmp	r0, #0
  2ec360:	d001      	beq.n	2ec366 <_ZN4Data8ActorDieD1Ev+0x1a>
  2ec362:	f795 f859 	bl	281418 <_ZdaPv>
  2ec366:	1c20      	adds	r0, r4, #0
  2ec368:	bd10      	pop	{r4, pc}
  2ec36a:	46c0      	nop			(mov r8, r8)
  2ec36c:	00387830 	.word	0x00387830
  2ec370:	00000648 	.word	0x00000648
