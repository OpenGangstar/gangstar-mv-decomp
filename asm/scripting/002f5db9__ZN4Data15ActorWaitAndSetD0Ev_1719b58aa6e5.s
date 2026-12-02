/* _ZN4Data15ActorWaitAndSetD0Ev
 * Data::ActorWaitAndSet::~ActorWaitAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58137
 * Address: 0x002f5db9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58137
 * Status: analysis listing
 */

002f5db8 <_ZN4Data15ActorWaitAndSetD0Ev>:
  2f5db8:	b510      	push	{r4, lr}
  2f5dba:	4b08      	ldr	r3, [pc, #32]	(2f5ddc <_ZN4Data15ActorWaitAndSetD0Ev+0x24>)
  2f5dbc:	4a08      	ldr	r2, [pc, #32]	(2f5de0 <_ZN4Data15ActorWaitAndSetD0Ev+0x28>)
  2f5dbe:	1c04      	adds	r4, r0, #0
  2f5dc0:	447b      	add	r3, pc
  2f5dc2:	589a      	ldr	r2, [r3, r2]
  2f5dc4:	3208      	adds	r2, #8
  2f5dc6:	6002      	str	r2, [r0, #0]
  2f5dc8:	6900      	ldr	r0, [r0, #16]
  2f5dca:	2800      	cmp	r0, #0
  2f5dcc:	d001      	beq.n	2f5dd2 <_ZN4Data15ActorWaitAndSetD0Ev+0x1a>
  2f5dce:	f78b fb23 	bl	281418 <_ZdaPv>
  2f5dd2:	1c20      	adds	r0, r4, #0
  2f5dd4:	f78b fb26 	bl	281424 <_ZdlPv>
  2f5dd8:	1c20      	adds	r0, r4, #0
  2f5dda:	bd10      	pop	{r4, pc}
  2f5ddc:	0037ddc4 	.word	0x0037ddc4
  2f5de0:	00000ed0 	.word	0x00000ed0
