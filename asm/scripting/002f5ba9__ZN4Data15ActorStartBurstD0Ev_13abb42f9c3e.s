/* _ZN4Data15ActorStartBurstD0Ev
 * Data::ActorStartBurst::~ActorStartBurst()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60895
 * Address: 0x002f5ba9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartBurst
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60895
 * Status: analysis listing
 */

002f5ba8 <_ZN4Data15ActorStartBurstD0Ev>:
  2f5ba8:	b510      	push	{r4, lr}
  2f5baa:	4b08      	ldr	r3, [pc, #32]	(2f5bcc <_ZN4Data15ActorStartBurstD0Ev+0x24>)
  2f5bac:	4a08      	ldr	r2, [pc, #32]	(2f5bd0 <_ZN4Data15ActorStartBurstD0Ev+0x28>)
  2f5bae:	1c04      	adds	r4, r0, #0
  2f5bb0:	447b      	add	r3, pc
  2f5bb2:	589a      	ldr	r2, [r3, r2]
  2f5bb4:	3208      	adds	r2, #8
  2f5bb6:	6002      	str	r2, [r0, #0]
  2f5bb8:	68c0      	ldr	r0, [r0, #12]
  2f5bba:	2800      	cmp	r0, #0
  2f5bbc:	d001      	beq.n	2f5bc2 <_ZN4Data15ActorStartBurstD0Ev+0x1a>
  2f5bbe:	f78b fc2b 	bl	281418 <_ZdaPv>
  2f5bc2:	1c20      	adds	r0, r4, #0
  2f5bc4:	f78b fc2e 	bl	281424 <_ZdlPv>
  2f5bc8:	1c20      	adds	r0, r4, #0
  2f5bca:	bd10      	pop	{r4, pc}
  2f5bcc:	0037dfd4 	.word	0x0037dfd4
  2f5bd0:	000012e0 	.word	0x000012e0
