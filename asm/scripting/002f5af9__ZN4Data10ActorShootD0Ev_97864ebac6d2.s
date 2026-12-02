/* _ZN4Data10ActorShootD0Ev
 * Data::ActorShoot::~ActorShoot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55181
 * Address: 0x002f5af9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorShoot
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55181
 * Status: analysis listing
 */

002f5af8 <_ZN4Data10ActorShootD0Ev>:
  2f5af8:	b510      	push	{r4, lr}
  2f5afa:	4b08      	ldr	r3, [pc, #32]	(2f5b1c <_ZN4Data10ActorShootD0Ev+0x24>)
  2f5afc:	4a08      	ldr	r2, [pc, #32]	(2f5b20 <_ZN4Data10ActorShootD0Ev+0x28>)
  2f5afe:	1c04      	adds	r4, r0, #0
  2f5b00:	447b      	add	r3, pc
  2f5b02:	589a      	ldr	r2, [r3, r2]
  2f5b04:	3208      	adds	r2, #8
  2f5b06:	6002      	str	r2, [r0, #0]
  2f5b08:	68c0      	ldr	r0, [r0, #12]
  2f5b0a:	2800      	cmp	r0, #0
  2f5b0c:	d001      	beq.n	2f5b12 <_ZN4Data10ActorShootD0Ev+0x1a>
  2f5b0e:	f78b fc83 	bl	281418 <_ZdaPv>
  2f5b12:	1c20      	adds	r0, r4, #0
  2f5b14:	f78b fc86 	bl	281424 <_ZdlPv>
  2f5b18:	1c20      	adds	r0, r4, #0
  2f5b1a:	bd10      	pop	{r4, pc}
  2f5b1c:	0037e084 	.word	0x0037e084
  2f5b20:	000024b0 	.word	0x000024b0
