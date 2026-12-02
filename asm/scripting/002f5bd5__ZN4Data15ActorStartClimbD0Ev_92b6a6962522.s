/* _ZN4Data15ActorStartClimbD0Ev
 * Data::ActorStartClimb::~ActorStartClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55415
 * Address: 0x002f5bd5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55415
 * Status: analysis listing
 */

002f5bd4 <_ZN4Data15ActorStartClimbD0Ev>:
  2f5bd4:	b510      	push	{r4, lr}
  2f5bd6:	4b08      	ldr	r3, [pc, #32]	(2f5bf8 <_ZN4Data15ActorStartClimbD0Ev+0x24>)
  2f5bd8:	4a08      	ldr	r2, [pc, #32]	(2f5bfc <_ZN4Data15ActorStartClimbD0Ev+0x28>)
  2f5bda:	1c04      	adds	r4, r0, #0
  2f5bdc:	447b      	add	r3, pc
  2f5bde:	589a      	ldr	r2, [r3, r2]
  2f5be0:	3208      	adds	r2, #8
  2f5be2:	6002      	str	r2, [r0, #0]
  2f5be4:	68c0      	ldr	r0, [r0, #12]
  2f5be6:	2800      	cmp	r0, #0
  2f5be8:	d001      	beq.n	2f5bee <_ZN4Data15ActorStartClimbD0Ev+0x1a>
  2f5bea:	f78b fc15 	bl	281418 <_ZdaPv>
  2f5bee:	1c20      	adds	r0, r4, #0
  2f5bf0:	f78b fc18 	bl	281424 <_ZdlPv>
  2f5bf4:	1c20      	adds	r0, r4, #0
  2f5bf6:	bd10      	pop	{r4, pc}
  2f5bf8:	0037dfa8 	.word	0x0037dfa8
  2f5bfc:	00000a68 	.word	0x00000a68
