/* _ZN4Data13ActorKnockOutD1Ev
 * Data::ActorKnockOut::~ActorKnockOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58028
 * Address: 0x002edea5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorKnockOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58028
 * Status: analysis listing
 */

002edea4 <_ZN4Data13ActorKnockOutD1Ev>:
  2edea4:	b510      	push	{r4, lr}
  2edea6:	4b07      	ldr	r3, [pc, #28]	(2edec4 <_ZN4Data13ActorKnockOutD1Ev+0x20>)
  2edea8:	4a07      	ldr	r2, [pc, #28]	(2edec8 <_ZN4Data13ActorKnockOutD1Ev+0x24>)
  2edeaa:	1c04      	adds	r4, r0, #0
  2edeac:	447b      	add	r3, pc
  2edeae:	589a      	ldr	r2, [r3, r2]
  2edeb0:	3208      	adds	r2, #8
  2edeb2:	6002      	str	r2, [r0, #0]
  2edeb4:	68c0      	ldr	r0, [r0, #12]
  2edeb6:	2800      	cmp	r0, #0
  2edeb8:	d001      	beq.n	2edebe <_ZN4Data13ActorKnockOutD1Ev+0x1a>
  2edeba:	f793 faad 	bl	281418 <_ZdaPv>
  2edebe:	1c20      	adds	r0, r4, #0
  2edec0:	bd10      	pop	{r4, pc}
  2edec2:	46c0      	nop			(mov r8, r8)
  2edec4:	00385cd8 	.word	0x00385cd8
  2edec8:	00001ce0 	.word	0x00001ce0
