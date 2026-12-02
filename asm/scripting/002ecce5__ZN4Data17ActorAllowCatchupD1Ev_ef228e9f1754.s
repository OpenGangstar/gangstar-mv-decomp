/* _ZN4Data17ActorAllowCatchupD1Ev
 * Data::ActorAllowCatchup::~ActorAllowCatchup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71879
 * Address: 0x002ecce5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAllowCatchup
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71879
 * Status: analysis listing
 */

002ecce4 <_ZN4Data17ActorAllowCatchupD1Ev>:
  2ecce4:	b510      	push	{r4, lr}
  2ecce6:	4b07      	ldr	r3, [pc, #28]	(2ecd04 <_ZN4Data17ActorAllowCatchupD1Ev+0x20>)
  2ecce8:	4a07      	ldr	r2, [pc, #28]	(2ecd08 <_ZN4Data17ActorAllowCatchupD1Ev+0x24>)
  2eccea:	1c04      	adds	r4, r0, #0
  2eccec:	447b      	add	r3, pc
  2eccee:	589a      	ldr	r2, [r3, r2]
  2eccf0:	3208      	adds	r2, #8
  2eccf2:	6002      	str	r2, [r0, #0]
  2eccf4:	68c0      	ldr	r0, [r0, #12]
  2eccf6:	2800      	cmp	r0, #0
  2eccf8:	d001      	beq.n	2eccfe <_ZN4Data17ActorAllowCatchupD1Ev+0x1a>
  2eccfa:	f794 fb8d 	bl	281418 <_ZdaPv>
  2eccfe:	1c20      	adds	r0, r4, #0
  2ecd00:	bd10      	pop	{r4, pc}
  2ecd02:	46c0      	nop			(mov r8, r8)
  2ecd04:	00386e98 	.word	0x00386e98
  2ecd08:	00002fbc 	.word	0x00002fbc
