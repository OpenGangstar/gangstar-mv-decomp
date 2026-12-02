/* _ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED1Ev
 * ScriptCommand<Data::ActorApproachIntersection>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72068
 * Address: 0x002ecd69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72068
 * Status: analysis listing
 */

002ecd68 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED1Ev>:
  2ecd68:	b510      	push	{r4, lr}
  2ecd6a:	4b09      	ldr	r3, [pc, #36]	(2ecd90 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED1Ev+0x28>)
  2ecd6c:	4a09      	ldr	r2, [pc, #36]	(2ecd94 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED1Ev+0x2c>)
  2ecd6e:	1c04      	adds	r4, r0, #0
  2ecd70:	447b      	add	r3, pc
  2ecd72:	589a      	ldr	r2, [r3, r2]
  2ecd74:	3208      	adds	r2, #8
  2ecd76:	6002      	str	r2, [r0, #0]
  2ecd78:	4a07      	ldr	r2, [pc, #28]	(2ecd98 <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED1Ev+0x30>)
  2ecd7a:	589a      	ldr	r2, [r3, r2]
  2ecd7c:	3208      	adds	r2, #8
  2ecd7e:	6082      	str	r2, [r0, #8]
  2ecd80:	6940      	ldr	r0, [r0, #20]
  2ecd82:	2800      	cmp	r0, #0
  2ecd84:	d001      	beq.n	2ecd8a <_ZN13ScriptCommandIN4Data25ActorApproachIntersectionEED1Ev+0x22>
  2ecd86:	f794 fb47 	bl	281418 <_ZdaPv>
  2ecd8a:	1c20      	adds	r0, r4, #0
  2ecd8c:	bd10      	pop	{r4, pc}
  2ecd8e:	46c0      	nop			(mov r8, r8)
  2ecd90:	00386e14 	.word	0x00386e14
  2ecd94:	00001fa0 	.word	0x00001fa0
  2ecd98:	000016f4 	.word	0x000016f4
