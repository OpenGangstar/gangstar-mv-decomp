/* _ZN4Data12ActorStunnedD0Ev
 * Data::ActorStunned::~ActorStunned()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63770
 * Address: 0x002f5d09  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStunned
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63770
 * Status: analysis listing
 */

002f5d08 <_ZN4Data12ActorStunnedD0Ev>:
  2f5d08:	b510      	push	{r4, lr}
  2f5d0a:	4b08      	ldr	r3, [pc, #32]	(2f5d2c <_ZN4Data12ActorStunnedD0Ev+0x24>)
  2f5d0c:	4a08      	ldr	r2, [pc, #32]	(2f5d30 <_ZN4Data12ActorStunnedD0Ev+0x28>)
  2f5d0e:	1c04      	adds	r4, r0, #0
  2f5d10:	447b      	add	r3, pc
  2f5d12:	589a      	ldr	r2, [r3, r2]
  2f5d14:	3208      	adds	r2, #8
  2f5d16:	6002      	str	r2, [r0, #0]
  2f5d18:	68c0      	ldr	r0, [r0, #12]
  2f5d1a:	2800      	cmp	r0, #0
  2f5d1c:	d001      	beq.n	2f5d22 <_ZN4Data12ActorStunnedD0Ev+0x1a>
  2f5d1e:	f78b fb7b 	bl	281418 <_ZdaPv>
  2f5d22:	1c20      	adds	r0, r4, #0
  2f5d24:	f78b fb7e 	bl	281424 <_ZdlPv>
  2f5d28:	1c20      	adds	r0, r4, #0
  2f5d2a:	bd10      	pop	{r4, pc}
  2f5d2c:	0037de74 	.word	0x0037de74
  2f5d30:	00002a84 	.word	0x00002a84
