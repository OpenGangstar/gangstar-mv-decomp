/* _ZN4Data17ActorUpdateHurdleD1Ev
 * Data::ActorUpdateHurdle::~ActorUpdateHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68941
 * Address: 0x002ec575  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68941
 * Status: analysis listing
 */

002ec574 <_ZN4Data17ActorUpdateHurdleD1Ev>:
  2ec574:	b510      	push	{r4, lr}
  2ec576:	4b07      	ldr	r3, [pc, #28]	(2ec594 <_ZN4Data17ActorUpdateHurdleD1Ev+0x20>)
  2ec578:	4a07      	ldr	r2, [pc, #28]	(2ec598 <_ZN4Data17ActorUpdateHurdleD1Ev+0x24>)
  2ec57a:	1c04      	adds	r4, r0, #0
  2ec57c:	447b      	add	r3, pc
  2ec57e:	589a      	ldr	r2, [r3, r2]
  2ec580:	3208      	adds	r2, #8
  2ec582:	6002      	str	r2, [r0, #0]
  2ec584:	68c0      	ldr	r0, [r0, #12]
  2ec586:	2800      	cmp	r0, #0
  2ec588:	d001      	beq.n	2ec58e <_ZN4Data17ActorUpdateHurdleD1Ev+0x1a>
  2ec58a:	f794 ff45 	bl	281418 <_ZdaPv>
  2ec58e:	1c20      	adds	r0, r4, #0
  2ec590:	bd10      	pop	{r4, pc}
  2ec592:	46c0      	nop			(mov r8, r8)
  2ec594:	00387608 	.word	0x00387608
  2ec598:	00001b28 	.word	0x00001b28
