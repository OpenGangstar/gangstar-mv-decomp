/* _ZN4Data15ActorFollowPathD0Ev
 * Data::ActorFollowPath::~ActorFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51198
 * Address: 0x002f5681  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51198
 * Status: analysis listing
 */

002f5680 <_ZN4Data15ActorFollowPathD0Ev>:
  2f5680:	b510      	push	{r4, lr}
  2f5682:	4b08      	ldr	r3, [pc, #32]	(2f56a4 <_ZN4Data15ActorFollowPathD0Ev+0x24>)
  2f5684:	4a08      	ldr	r2, [pc, #32]	(2f56a8 <_ZN4Data15ActorFollowPathD0Ev+0x28>)
  2f5686:	1c04      	adds	r4, r0, #0
  2f5688:	447b      	add	r3, pc
  2f568a:	589a      	ldr	r2, [r3, r2]
  2f568c:	3208      	adds	r2, #8
  2f568e:	6002      	str	r2, [r0, #0]
  2f5690:	68c0      	ldr	r0, [r0, #12]
  2f5692:	2800      	cmp	r0, #0
  2f5694:	d001      	beq.n	2f569a <_ZN4Data15ActorFollowPathD0Ev+0x1a>
  2f5696:	f78b febf 	bl	281418 <_ZdaPv>
  2f569a:	1c20      	adds	r0, r4, #0
  2f569c:	f78b fec2 	bl	281424 <_ZdlPv>
  2f56a0:	1c20      	adds	r0, r4, #0
  2f56a2:	bd10      	pop	{r4, pc}
  2f56a4:	0037e4fc 	.word	0x0037e4fc
  2f56a8:	000024d0 	.word	0x000024d0
