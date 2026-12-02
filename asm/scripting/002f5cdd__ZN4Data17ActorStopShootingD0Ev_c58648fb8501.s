/* _ZN4Data17ActorStopShootingD0Ev
 * Data::ActorStopShooting::~ActorStopShooting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58291
 * Address: 0x002f5cdd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopShooting
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58291
 * Status: analysis listing
 */

002f5cdc <_ZN4Data17ActorStopShootingD0Ev>:
  2f5cdc:	b510      	push	{r4, lr}
  2f5cde:	4b08      	ldr	r3, [pc, #32]	(2f5d00 <_ZN4Data17ActorStopShootingD0Ev+0x24>)
  2f5ce0:	4a08      	ldr	r2, [pc, #32]	(2f5d04 <_ZN4Data17ActorStopShootingD0Ev+0x28>)
  2f5ce2:	1c04      	adds	r4, r0, #0
  2f5ce4:	447b      	add	r3, pc
  2f5ce6:	589a      	ldr	r2, [r3, r2]
  2f5ce8:	3208      	adds	r2, #8
  2f5cea:	6002      	str	r2, [r0, #0]
  2f5cec:	68c0      	ldr	r0, [r0, #12]
  2f5cee:	2800      	cmp	r0, #0
  2f5cf0:	d001      	beq.n	2f5cf6 <_ZN4Data17ActorStopShootingD0Ev+0x1a>
  2f5cf2:	f78b fb91 	bl	281418 <_ZdaPv>
  2f5cf6:	1c20      	adds	r0, r4, #0
  2f5cf8:	f78b fb94 	bl	281424 <_ZdlPv>
  2f5cfc:	1c20      	adds	r0, r4, #0
  2f5cfe:	bd10      	pop	{r4, pc}
  2f5d00:	0037dea0 	.word	0x0037dea0
  2f5d04:	000014a4 	.word	0x000014a4
