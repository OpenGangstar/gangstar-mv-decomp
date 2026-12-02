/* _ZN4Data14ActorTakeCoverD0Ev
 * Data::ActorTakeCover::~ActorTakeCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63912
 * Address: 0x002f5d35  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorTakeCover
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63912
 * Status: analysis listing
 */

002f5d34 <_ZN4Data14ActorTakeCoverD0Ev>:
  2f5d34:	b510      	push	{r4, lr}
  2f5d36:	4b08      	ldr	r3, [pc, #32]	(2f5d58 <_ZN4Data14ActorTakeCoverD0Ev+0x24>)
  2f5d38:	4a08      	ldr	r2, [pc, #32]	(2f5d5c <_ZN4Data14ActorTakeCoverD0Ev+0x28>)
  2f5d3a:	1c04      	adds	r4, r0, #0
  2f5d3c:	447b      	add	r3, pc
  2f5d3e:	589a      	ldr	r2, [r3, r2]
  2f5d40:	3208      	adds	r2, #8
  2f5d42:	6002      	str	r2, [r0, #0]
  2f5d44:	68c0      	ldr	r0, [r0, #12]
  2f5d46:	2800      	cmp	r0, #0
  2f5d48:	d001      	beq.n	2f5d4e <_ZN4Data14ActorTakeCoverD0Ev+0x1a>
  2f5d4a:	f78b fb65 	bl	281418 <_ZdaPv>
  2f5d4e:	1c20      	adds	r0, r4, #0
  2f5d50:	f78b fb68 	bl	281424 <_ZdlPv>
  2f5d54:	1c20      	adds	r0, r4, #0
  2f5d56:	bd10      	pop	{r4, pc}
  2f5d58:	0037de48 	.word	0x0037de48
  2f5d5c:	00002194 	.word	0x00002194
