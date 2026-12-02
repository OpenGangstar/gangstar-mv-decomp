/* _ZN4Data15ActorStartBurstD1Ev
 * Data::ActorStartBurst::~ActorStartBurst()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56190
 * Address: 0x002ee745  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartBurst
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56190
 * Status: analysis listing
 */

002ee744 <_ZN4Data15ActorStartBurstD1Ev>:
  2ee744:	b510      	push	{r4, lr}
  2ee746:	4b07      	ldr	r3, [pc, #28]	(2ee764 <_ZN4Data15ActorStartBurstD1Ev+0x20>)
  2ee748:	4a07      	ldr	r2, [pc, #28]	(2ee768 <_ZN4Data15ActorStartBurstD1Ev+0x24>)
  2ee74a:	1c04      	adds	r4, r0, #0
  2ee74c:	447b      	add	r3, pc
  2ee74e:	589a      	ldr	r2, [r3, r2]
  2ee750:	3208      	adds	r2, #8
  2ee752:	6002      	str	r2, [r0, #0]
  2ee754:	68c0      	ldr	r0, [r0, #12]
  2ee756:	2800      	cmp	r0, #0
  2ee758:	d001      	beq.n	2ee75e <_ZN4Data15ActorStartBurstD1Ev+0x1a>
  2ee75a:	f792 fe5d 	bl	281418 <_ZdaPv>
  2ee75e:	1c20      	adds	r0, r4, #0
  2ee760:	bd10      	pop	{r4, pc}
  2ee762:	46c0      	nop			(mov r8, r8)
  2ee764:	00385438 	.word	0x00385438
  2ee768:	000012e0 	.word	0x000012e0
