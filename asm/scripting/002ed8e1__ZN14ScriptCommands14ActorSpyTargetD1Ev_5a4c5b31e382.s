/* _ZN14ScriptCommands14ActorSpyTargetD1Ev
 * ScriptCommands::ActorSpyTarget::~ActorSpyTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56343
 * Address: 0x002ed8e1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56343
 * Status: analysis listing
 */

002ed8e0 <_ZN14ScriptCommands14ActorSpyTargetD1Ev>:
  2ed8e0:	b510      	push	{r4, lr}
  2ed8e2:	4b09      	ldr	r3, [pc, #36]	(2ed908 <_ZN14ScriptCommands14ActorSpyTargetD1Ev+0x28>)
  2ed8e4:	4a09      	ldr	r2, [pc, #36]	(2ed90c <_ZN14ScriptCommands14ActorSpyTargetD1Ev+0x2c>)
  2ed8e6:	1c04      	adds	r4, r0, #0
  2ed8e8:	447b      	add	r3, pc
  2ed8ea:	589a      	ldr	r2, [r3, r2]
  2ed8ec:	3208      	adds	r2, #8
  2ed8ee:	6002      	str	r2, [r0, #0]
  2ed8f0:	4a07      	ldr	r2, [pc, #28]	(2ed910 <_ZN14ScriptCommands14ActorSpyTargetD1Ev+0x30>)
  2ed8f2:	589a      	ldr	r2, [r3, r2]
  2ed8f4:	3208      	adds	r2, #8
  2ed8f6:	6082      	str	r2, [r0, #8]
  2ed8f8:	69c0      	ldr	r0, [r0, #28]
  2ed8fa:	2800      	cmp	r0, #0
  2ed8fc:	d001      	beq.n	2ed902 <_ZN14ScriptCommands14ActorSpyTargetD1Ev+0x22>
  2ed8fe:	f793 fd8b 	bl	281418 <_ZdaPv>
  2ed902:	1c20      	adds	r0, r4, #0
  2ed904:	bd10      	pop	{r4, pc}
  2ed906:	46c0      	nop			(mov r8, r8)
  2ed908:	0038629c 	.word	0x0038629c
  2ed90c:	00002f2c 	.word	0x00002f2c
  2ed910:	00001f00 	.word	0x00001f00
