/* _ZN4Data14ActorSpyTargetD1Ev
 * Data::ActorSpyTarget::~ActorSpyTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62445
 * Address: 0x002ed95d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSpyTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62445
 * Status: analysis listing
 */

002ed95c <_ZN4Data14ActorSpyTargetD1Ev>:
  2ed95c:	b510      	push	{r4, lr}
  2ed95e:	4b07      	ldr	r3, [pc, #28]	(2ed97c <_ZN4Data14ActorSpyTargetD1Ev+0x20>)
  2ed960:	4a07      	ldr	r2, [pc, #28]	(2ed980 <_ZN4Data14ActorSpyTargetD1Ev+0x24>)
  2ed962:	1c04      	adds	r4, r0, #0
  2ed964:	447b      	add	r3, pc
  2ed966:	589a      	ldr	r2, [r3, r2]
  2ed968:	3208      	adds	r2, #8
  2ed96a:	6002      	str	r2, [r0, #0]
  2ed96c:	6940      	ldr	r0, [r0, #20]
  2ed96e:	2800      	cmp	r0, #0
  2ed970:	d001      	beq.n	2ed976 <_ZN4Data14ActorSpyTargetD1Ev+0x1a>
  2ed972:	f793 fd51 	bl	281418 <_ZdaPv>
  2ed976:	1c20      	adds	r0, r4, #0
  2ed978:	bd10      	pop	{r4, pc}
  2ed97a:	46c0      	nop			(mov r8, r8)
  2ed97c:	00386220 	.word	0x00386220
  2ed980:	00001f00 	.word	0x00001f00
