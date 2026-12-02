/* _ZN4Data18ActorStopForObjectD0Ev
 * Data::ActorStopForObject::~ActorStopForObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70587
 * Address: 0x002f5cb1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopForObject
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70587
 * Status: analysis listing
 */

002f5cb0 <_ZN4Data18ActorStopForObjectD0Ev>:
  2f5cb0:	b510      	push	{r4, lr}
  2f5cb2:	4b08      	ldr	r3, [pc, #32]	(2f5cd4 <_ZN4Data18ActorStopForObjectD0Ev+0x24>)
  2f5cb4:	4a08      	ldr	r2, [pc, #32]	(2f5cd8 <_ZN4Data18ActorStopForObjectD0Ev+0x28>)
  2f5cb6:	1c04      	adds	r4, r0, #0
  2f5cb8:	447b      	add	r3, pc
  2f5cba:	589a      	ldr	r2, [r3, r2]
  2f5cbc:	3208      	adds	r2, #8
  2f5cbe:	6002      	str	r2, [r0, #0]
  2f5cc0:	68c0      	ldr	r0, [r0, #12]
  2f5cc2:	2800      	cmp	r0, #0
  2f5cc4:	d001      	beq.n	2f5cca <_ZN4Data18ActorStopForObjectD0Ev+0x1a>
  2f5cc6:	f78b fba7 	bl	281418 <_ZdaPv>
  2f5cca:	1c20      	adds	r0, r4, #0
  2f5ccc:	f78b fbaa 	bl	281424 <_ZdlPv>
  2f5cd0:	1c20      	adds	r0, r4, #0
  2f5cd2:	bd10      	pop	{r4, pc}
  2f5cd4:	0037decc 	.word	0x0037decc
  2f5cd8:	00002fd8 	.word	0x00002fd8
