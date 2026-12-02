/* _ZN4Data23ObjectDisableCollisionsD0Ev
 * Data::ObjectDisableCollisions::~ObjectDisableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60730
 * Address: 0x002f5f71  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectDisableCollisions
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60730
 * Status: analysis listing
 */

002f5f70 <_ZN4Data23ObjectDisableCollisionsD0Ev>:
  2f5f70:	b510      	push	{r4, lr}
  2f5f72:	4b08      	ldr	r3, [pc, #32]	(2f5f94 <_ZN4Data23ObjectDisableCollisionsD0Ev+0x24>)
  2f5f74:	4a08      	ldr	r2, [pc, #32]	(2f5f98 <_ZN4Data23ObjectDisableCollisionsD0Ev+0x28>)
  2f5f76:	1c04      	adds	r4, r0, #0
  2f5f78:	447b      	add	r3, pc
  2f5f7a:	589a      	ldr	r2, [r3, r2]
  2f5f7c:	3208      	adds	r2, #8
  2f5f7e:	6002      	str	r2, [r0, #0]
  2f5f80:	68c0      	ldr	r0, [r0, #12]
  2f5f82:	2800      	cmp	r0, #0
  2f5f84:	d001      	beq.n	2f5f8a <_ZN4Data23ObjectDisableCollisionsD0Ev+0x1a>
  2f5f86:	f78b fa47 	bl	281418 <_ZdaPv>
  2f5f8a:	1c20      	adds	r0, r4, #0
  2f5f8c:	f78b fa4a 	bl	281424 <_ZdlPv>
  2f5f90:	1c20      	adds	r0, r4, #0
  2f5f92:	bd10      	pop	{r4, pc}
  2f5f94:	0037dc0c 	.word	0x0037dc0c
  2f5f98:	00003270 	.word	0x00003270
