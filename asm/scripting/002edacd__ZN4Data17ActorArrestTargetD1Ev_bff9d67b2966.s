/* _ZN4Data17ActorArrestTargetD1Ev
 * Data::ActorArrestTarget::~ActorArrestTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60101
 * Address: 0x002edacd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorArrestTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60101
 * Status: analysis listing
 */

002edacc <_ZN4Data17ActorArrestTargetD1Ev>:
  2edacc:	b510      	push	{r4, lr}
  2edace:	4b07      	ldr	r3, [pc, #28]	(2edaec <_ZN4Data17ActorArrestTargetD1Ev+0x20>)
  2edad0:	4a07      	ldr	r2, [pc, #28]	(2edaf0 <_ZN4Data17ActorArrestTargetD1Ev+0x24>)
  2edad2:	1c04      	adds	r4, r0, #0
  2edad4:	447b      	add	r3, pc
  2edad6:	589a      	ldr	r2, [r3, r2]
  2edad8:	3208      	adds	r2, #8
  2edada:	6002      	str	r2, [r0, #0]
  2edadc:	68c0      	ldr	r0, [r0, #12]
  2edade:	2800      	cmp	r0, #0
  2edae0:	d001      	beq.n	2edae6 <_ZN4Data17ActorArrestTargetD1Ev+0x1a>
  2edae2:	f793 fc99 	bl	281418 <_ZdaPv>
  2edae6:	1c20      	adds	r0, r4, #0
  2edae8:	bd10      	pop	{r4, pc}
  2edaea:	46c0      	nop			(mov r8, r8)
  2edaec:	003860b0 	.word	0x003860b0
  2edaf0:	00001ae0 	.word	0x00001ae0
