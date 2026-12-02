/* _ZN4Data9ActorWalkD0Ev
 * Data::ActorWalk::~ActorWalk()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58245
 * Address: 0x002f5e69  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWalk
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58245
 * Status: analysis listing
 */

002f5e68 <_ZN4Data9ActorWalkD0Ev>:
  2f5e68:	b510      	push	{r4, lr}
  2f5e6a:	4b08      	ldr	r3, [pc, #32]	(2f5e8c <_ZN4Data9ActorWalkD0Ev+0x24>)
  2f5e6c:	4a08      	ldr	r2, [pc, #32]	(2f5e90 <_ZN4Data9ActorWalkD0Ev+0x28>)
  2f5e6e:	1c04      	adds	r4, r0, #0
  2f5e70:	447b      	add	r3, pc
  2f5e72:	589a      	ldr	r2, [r3, r2]
  2f5e74:	3208      	adds	r2, #8
  2f5e76:	6002      	str	r2, [r0, #0]
  2f5e78:	6900      	ldr	r0, [r0, #16]
  2f5e7a:	2800      	cmp	r0, #0
  2f5e7c:	d001      	beq.n	2f5e82 <_ZN4Data9ActorWalkD0Ev+0x1a>
  2f5e7e:	f78b facb 	bl	281418 <_ZdaPv>
  2f5e82:	1c20      	adds	r0, r4, #0
  2f5e84:	f78b face 	bl	281424 <_ZdlPv>
  2f5e88:	1c20      	adds	r0, r4, #0
  2f5e8a:	bd10      	pop	{r4, pc}
  2f5e8c:	0037dd14 	.word	0x0037dd14
  2f5e90:	00002e34 	.word	0x00002e34
