/* _ZN4Data15ActorLeaveCoverD0Ev
 * Data::ActorLeaveCover::~ActorLeaveCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72508
 * Address: 0x002f5789  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLeaveCover
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72508
 * Status: analysis listing
 */

002f5788 <_ZN4Data15ActorLeaveCoverD0Ev>:
  2f5788:	b510      	push	{r4, lr}
  2f578a:	4b08      	ldr	r3, [pc, #32]	(2f57ac <_ZN4Data15ActorLeaveCoverD0Ev+0x24>)
  2f578c:	4a08      	ldr	r2, [pc, #32]	(2f57b0 <_ZN4Data15ActorLeaveCoverD0Ev+0x28>)
  2f578e:	1c04      	adds	r4, r0, #0
  2f5790:	447b      	add	r3, pc
  2f5792:	589a      	ldr	r2, [r3, r2]
  2f5794:	3208      	adds	r2, #8
  2f5796:	6002      	str	r2, [r0, #0]
  2f5798:	68c0      	ldr	r0, [r0, #12]
  2f579a:	2800      	cmp	r0, #0
  2f579c:	d001      	beq.n	2f57a2 <_ZN4Data15ActorLeaveCoverD0Ev+0x1a>
  2f579e:	f78b fe3b 	bl	281418 <_ZdaPv>
  2f57a2:	1c20      	adds	r0, r4, #0
  2f57a4:	f78b fe3e 	bl	281424 <_ZdlPv>
  2f57a8:	1c20      	adds	r0, r4, #0
  2f57aa:	bd10      	pop	{r4, pc}
  2f57ac:	0037e3f4 	.word	0x0037e3f4
  2f57b0:	00001908 	.word	0x00001908
