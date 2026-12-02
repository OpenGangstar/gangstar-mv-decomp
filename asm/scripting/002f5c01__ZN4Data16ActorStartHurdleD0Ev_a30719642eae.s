/* _ZN4Data16ActorStartHurdleD0Ev
 * Data::ActorStartHurdle::~ActorStartHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71331
 * Address: 0x002f5c01  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71331
 * Status: analysis listing
 */

002f5c00 <_ZN4Data16ActorStartHurdleD0Ev>:
  2f5c00:	b510      	push	{r4, lr}
  2f5c02:	4b08      	ldr	r3, [pc, #32]	(2f5c24 <_ZN4Data16ActorStartHurdleD0Ev+0x24>)
  2f5c04:	4a08      	ldr	r2, [pc, #32]	(2f5c28 <_ZN4Data16ActorStartHurdleD0Ev+0x28>)
  2f5c06:	1c04      	adds	r4, r0, #0
  2f5c08:	447b      	add	r3, pc
  2f5c0a:	589a      	ldr	r2, [r3, r2]
  2f5c0c:	3208      	adds	r2, #8
  2f5c0e:	6002      	str	r2, [r0, #0]
  2f5c10:	68c0      	ldr	r0, [r0, #12]
  2f5c12:	2800      	cmp	r0, #0
  2f5c14:	d001      	beq.n	2f5c1a <_ZN4Data16ActorStartHurdleD0Ev+0x1a>
  2f5c16:	f78b fbff 	bl	281418 <_ZdaPv>
  2f5c1a:	1c20      	adds	r0, r4, #0
  2f5c1c:	f78b fc02 	bl	281424 <_ZdlPv>
  2f5c20:	1c20      	adds	r0, r4, #0
  2f5c22:	bd10      	pop	{r4, pc}
  2f5c24:	0037df7c 	.word	0x0037df7c
  2f5c28:	00001520 	.word	0x00001520
