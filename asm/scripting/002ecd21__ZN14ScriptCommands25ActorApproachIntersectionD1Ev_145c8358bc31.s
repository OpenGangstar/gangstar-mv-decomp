/* _ZN14ScriptCommands25ActorApproachIntersectionD1Ev
 * ScriptCommands::ActorApproachIntersection::~ActorApproachIntersection()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66579
 * Address: 0x002ecd21  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66579
 * Status: analysis listing
 */

002ecd20 <_ZN14ScriptCommands25ActorApproachIntersectionD1Ev>:
  2ecd20:	b510      	push	{r4, lr}
  2ecd22:	4b09      	ldr	r3, [pc, #36]	(2ecd48 <_ZN14ScriptCommands25ActorApproachIntersectionD1Ev+0x28>)
  2ecd24:	4a09      	ldr	r2, [pc, #36]	(2ecd4c <_ZN14ScriptCommands25ActorApproachIntersectionD1Ev+0x2c>)
  2ecd26:	1c04      	adds	r4, r0, #0
  2ecd28:	447b      	add	r3, pc
  2ecd2a:	589a      	ldr	r2, [r3, r2]
  2ecd2c:	3208      	adds	r2, #8
  2ecd2e:	6002      	str	r2, [r0, #0]
  2ecd30:	4a07      	ldr	r2, [pc, #28]	(2ecd50 <_ZN14ScriptCommands25ActorApproachIntersectionD1Ev+0x30>)
  2ecd32:	589a      	ldr	r2, [r3, r2]
  2ecd34:	3208      	adds	r2, #8
  2ecd36:	6082      	str	r2, [r0, #8]
  2ecd38:	6940      	ldr	r0, [r0, #20]
  2ecd3a:	2800      	cmp	r0, #0
  2ecd3c:	d001      	beq.n	2ecd42 <_ZN14ScriptCommands25ActorApproachIntersectionD1Ev+0x22>
  2ecd3e:	f794 fb6b 	bl	281418 <_ZdaPv>
  2ecd42:	1c20      	adds	r0, r4, #0
  2ecd44:	bd10      	pop	{r4, pc}
  2ecd46:	46c0      	nop			(mov r8, r8)
  2ecd48:	00386e5c 	.word	0x00386e5c
  2ecd4c:	00001fa0 	.word	0x00001fa0
  2ecd50:	000016f4 	.word	0x000016f4
