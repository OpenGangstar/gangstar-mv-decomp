/* _ZN4Data22ObjectEnableCollisionsD0Ev
 * Data::ObjectEnableCollisions::~ObjectEnableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64571
 * Address: 0x002f5f9d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnableCollisions
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64571
 * Status: analysis listing
 */

002f5f9c <_ZN4Data22ObjectEnableCollisionsD0Ev>:
  2f5f9c:	b510      	push	{r4, lr}
  2f5f9e:	4b08      	ldr	r3, [pc, #32]	(2f5fc0 <_ZN4Data22ObjectEnableCollisionsD0Ev+0x24>)
  2f5fa0:	4a08      	ldr	r2, [pc, #32]	(2f5fc4 <_ZN4Data22ObjectEnableCollisionsD0Ev+0x28>)
  2f5fa2:	1c04      	adds	r4, r0, #0
  2f5fa4:	447b      	add	r3, pc
  2f5fa6:	589a      	ldr	r2, [r3, r2]
  2f5fa8:	3208      	adds	r2, #8
  2f5faa:	6002      	str	r2, [r0, #0]
  2f5fac:	68c0      	ldr	r0, [r0, #12]
  2f5fae:	2800      	cmp	r0, #0
  2f5fb0:	d001      	beq.n	2f5fb6 <_ZN4Data22ObjectEnableCollisionsD0Ev+0x1a>
  2f5fb2:	f78b fa31 	bl	281418 <_ZdaPv>
  2f5fb6:	1c20      	adds	r0, r4, #0
  2f5fb8:	f78b fa34 	bl	281424 <_ZdlPv>
  2f5fbc:	1c20      	adds	r0, r4, #0
  2f5fbe:	bd10      	pop	{r4, pc}
  2f5fc0:	0037dbe0 	.word	0x0037dbe0
  2f5fc4:	000005d8 	.word	0x000005d8
