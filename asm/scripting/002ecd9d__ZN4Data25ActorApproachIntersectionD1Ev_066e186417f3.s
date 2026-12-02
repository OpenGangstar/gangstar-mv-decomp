/* _ZN4Data25ActorApproachIntersectionD1Ev
 * Data::ActorApproachIntersection::~ActorApproachIntersection()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47918
 * Address: 0x002ecd9d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorApproachIntersection
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47918
 * Status: analysis listing
 */

002ecd9c <_ZN4Data25ActorApproachIntersectionD1Ev>:
  2ecd9c:	b510      	push	{r4, lr}
  2ecd9e:	4b07      	ldr	r3, [pc, #28]	(2ecdbc <_ZN4Data25ActorApproachIntersectionD1Ev+0x20>)
  2ecda0:	4a07      	ldr	r2, [pc, #28]	(2ecdc0 <_ZN4Data25ActorApproachIntersectionD1Ev+0x24>)
  2ecda2:	1c04      	adds	r4, r0, #0
  2ecda4:	447b      	add	r3, pc
  2ecda6:	589a      	ldr	r2, [r3, r2]
  2ecda8:	3208      	adds	r2, #8
  2ecdaa:	6002      	str	r2, [r0, #0]
  2ecdac:	68c0      	ldr	r0, [r0, #12]
  2ecdae:	2800      	cmp	r0, #0
  2ecdb0:	d001      	beq.n	2ecdb6 <_ZN4Data25ActorApproachIntersectionD1Ev+0x1a>
  2ecdb2:	f794 fb31 	bl	281418 <_ZdaPv>
  2ecdb6:	1c20      	adds	r0, r4, #0
  2ecdb8:	bd10      	pop	{r4, pc}
  2ecdba:	46c0      	nop			(mov r8, r8)
  2ecdbc:	00386de0 	.word	0x00386de0
  2ecdc0:	000016f4 	.word	0x000016f4
