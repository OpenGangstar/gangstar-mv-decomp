/* _ZN14ScriptCommands25ActorApproachIntersectionD0Ev
 * ScriptCommands::ActorApproachIntersection::~ActorApproachIntersection()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48567
 * Address: 0x002f89fd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48567
 * Status: analysis listing
 */

002f89fc <_ZN14ScriptCommands25ActorApproachIntersectionD0Ev>:
  2f89fc:	b510      	push	{r4, lr}
  2f89fe:	4b0a      	ldr	r3, [pc, #40]	(2f8a28 <_ZN14ScriptCommands25ActorApproachIntersectionD0Ev+0x2c>)
  2f8a00:	4a0a      	ldr	r2, [pc, #40]	(2f8a2c <_ZN14ScriptCommands25ActorApproachIntersectionD0Ev+0x30>)
  2f8a02:	1c04      	adds	r4, r0, #0
  2f8a04:	447b      	add	r3, pc
  2f8a06:	589a      	ldr	r2, [r3, r2]
  2f8a08:	3208      	adds	r2, #8
  2f8a0a:	6002      	str	r2, [r0, #0]
  2f8a0c:	4a08      	ldr	r2, [pc, #32]	(2f8a30 <_ZN14ScriptCommands25ActorApproachIntersectionD0Ev+0x34>)
  2f8a0e:	589a      	ldr	r2, [r3, r2]
  2f8a10:	3208      	adds	r2, #8
  2f8a12:	6082      	str	r2, [r0, #8]
  2f8a14:	6940      	ldr	r0, [r0, #20]
  2f8a16:	2800      	cmp	r0, #0
  2f8a18:	d001      	beq.n	2f8a1e <_ZN14ScriptCommands25ActorApproachIntersectionD0Ev+0x22>
  2f8a1a:	f788 fcfd 	bl	281418 <_ZdaPv>
  2f8a1e:	1c20      	adds	r0, r4, #0
  2f8a20:	f788 fd00 	bl	281424 <_ZdlPv>
  2f8a24:	1c20      	adds	r0, r4, #0
  2f8a26:	bd10      	pop	{r4, pc}
  2f8a28:	0037b180 	.word	0x0037b180
  2f8a2c:	00001fa0 	.word	0x00001fa0
  2f8a30:	000016f4 	.word	0x000016f4
