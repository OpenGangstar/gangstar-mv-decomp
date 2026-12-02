/* _ZN4Data18ActorAcquireTargetD1Ev
 * Data::ActorAcquireTarget::~ActorAcquireTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71702
 * Address: 0x002eeb95  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAcquireTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71702
 * Status: analysis listing
 */

002eeb94 <_ZN4Data18ActorAcquireTargetD1Ev>:
  2eeb94:	b510      	push	{r4, lr}
  2eeb96:	4b07      	ldr	r3, [pc, #28]	(2eebb4 <_ZN4Data18ActorAcquireTargetD1Ev+0x20>)
  2eeb98:	4a07      	ldr	r2, [pc, #28]	(2eebb8 <_ZN4Data18ActorAcquireTargetD1Ev+0x24>)
  2eeb9a:	1c04      	adds	r4, r0, #0
  2eeb9c:	447b      	add	r3, pc
  2eeb9e:	589a      	ldr	r2, [r3, r2]
  2eeba0:	3208      	adds	r2, #8
  2eeba2:	6002      	str	r2, [r0, #0]
  2eeba4:	68c0      	ldr	r0, [r0, #12]
  2eeba6:	2800      	cmp	r0, #0
  2eeba8:	d001      	beq.n	2eebae <_ZN4Data18ActorAcquireTargetD1Ev+0x1a>
  2eebaa:	f792 fc35 	bl	281418 <_ZdaPv>
  2eebae:	1c20      	adds	r0, r4, #0
  2eebb0:	bd10      	pop	{r4, pc}
  2eebb2:	46c0      	nop			(mov r8, r8)
  2eebb4:	00384fe8 	.word	0x00384fe8
  2eebb8:	00003020 	.word	0x00003020
