/* _ZN4Data17ActorUpdateHurdleD0Ev
 * Data::ActorUpdateHurdle::~ActorUpdateHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60616
 * Address: 0x002f5d8d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60616
 * Status: analysis listing
 */

002f5d8c <_ZN4Data17ActorUpdateHurdleD0Ev>:
  2f5d8c:	b510      	push	{r4, lr}
  2f5d8e:	4b08      	ldr	r3, [pc, #32]	(2f5db0 <_ZN4Data17ActorUpdateHurdleD0Ev+0x24>)
  2f5d90:	4a08      	ldr	r2, [pc, #32]	(2f5db4 <_ZN4Data17ActorUpdateHurdleD0Ev+0x28>)
  2f5d92:	1c04      	adds	r4, r0, #0
  2f5d94:	447b      	add	r3, pc
  2f5d96:	589a      	ldr	r2, [r3, r2]
  2f5d98:	3208      	adds	r2, #8
  2f5d9a:	6002      	str	r2, [r0, #0]
  2f5d9c:	68c0      	ldr	r0, [r0, #12]
  2f5d9e:	2800      	cmp	r0, #0
  2f5da0:	d001      	beq.n	2f5da6 <_ZN4Data17ActorUpdateHurdleD0Ev+0x1a>
  2f5da2:	f78b fb39 	bl	281418 <_ZdaPv>
  2f5da6:	1c20      	adds	r0, r4, #0
  2f5da8:	f78b fb3c 	bl	281424 <_ZdlPv>
  2f5dac:	1c20      	adds	r0, r4, #0
  2f5dae:	bd10      	pop	{r4, pc}
  2f5db0:	0037ddf0 	.word	0x0037ddf0
  2f5db4:	00001b28 	.word	0x00001b28
