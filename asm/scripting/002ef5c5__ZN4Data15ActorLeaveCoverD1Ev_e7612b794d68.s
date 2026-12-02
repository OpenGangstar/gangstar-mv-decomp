/* _ZN4Data15ActorLeaveCoverD1Ev
 * Data::ActorLeaveCover::~ActorLeaveCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70160
 * Address: 0x002ef5c5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLeaveCover
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70160
 * Status: analysis listing
 */

002ef5c4 <_ZN4Data15ActorLeaveCoverD1Ev>:
  2ef5c4:	b510      	push	{r4, lr}
  2ef5c6:	4b07      	ldr	r3, [pc, #28]	(2ef5e4 <_ZN4Data15ActorLeaveCoverD1Ev+0x20>)
  2ef5c8:	4a07      	ldr	r2, [pc, #28]	(2ef5e8 <_ZN4Data15ActorLeaveCoverD1Ev+0x24>)
  2ef5ca:	1c04      	adds	r4, r0, #0
  2ef5cc:	447b      	add	r3, pc
  2ef5ce:	589a      	ldr	r2, [r3, r2]
  2ef5d0:	3208      	adds	r2, #8
  2ef5d2:	6002      	str	r2, [r0, #0]
  2ef5d4:	68c0      	ldr	r0, [r0, #12]
  2ef5d6:	2800      	cmp	r0, #0
  2ef5d8:	d001      	beq.n	2ef5de <_ZN4Data15ActorLeaveCoverD1Ev+0x1a>
  2ef5da:	f791 ff1d 	bl	281418 <_ZdaPv>
  2ef5de:	1c20      	adds	r0, r4, #0
  2ef5e0:	bd10      	pop	{r4, pc}
  2ef5e2:	46c0      	nop			(mov r8, r8)
  2ef5e4:	003845b8 	.word	0x003845b8
  2ef5e8:	00001908 	.word	0x00001908
