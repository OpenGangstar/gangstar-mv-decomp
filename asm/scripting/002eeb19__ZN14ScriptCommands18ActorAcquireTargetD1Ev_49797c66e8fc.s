/* _ZN14ScriptCommands18ActorAcquireTargetD1Ev
 * ScriptCommands::ActorAcquireTarget::~ActorAcquireTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56803
 * Address: 0x002eeb19  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56803
 * Status: analysis listing
 */

002eeb18 <_ZN14ScriptCommands18ActorAcquireTargetD1Ev>:
  2eeb18:	b510      	push	{r4, lr}
  2eeb1a:	4b09      	ldr	r3, [pc, #36]	(2eeb40 <_ZN14ScriptCommands18ActorAcquireTargetD1Ev+0x28>)
  2eeb1c:	4a09      	ldr	r2, [pc, #36]	(2eeb44 <_ZN14ScriptCommands18ActorAcquireTargetD1Ev+0x2c>)
  2eeb1e:	1c04      	adds	r4, r0, #0
  2eeb20:	447b      	add	r3, pc
  2eeb22:	589a      	ldr	r2, [r3, r2]
  2eeb24:	3208      	adds	r2, #8
  2eeb26:	6002      	str	r2, [r0, #0]
  2eeb28:	4a07      	ldr	r2, [pc, #28]	(2eeb48 <_ZN14ScriptCommands18ActorAcquireTargetD1Ev+0x30>)
  2eeb2a:	589a      	ldr	r2, [r3, r2]
  2eeb2c:	3208      	adds	r2, #8
  2eeb2e:	6082      	str	r2, [r0, #8]
  2eeb30:	6940      	ldr	r0, [r0, #20]
  2eeb32:	2800      	cmp	r0, #0
  2eeb34:	d001      	beq.n	2eeb3a <_ZN14ScriptCommands18ActorAcquireTargetD1Ev+0x22>
  2eeb36:	f792 fc6f 	bl	281418 <_ZdaPv>
  2eeb3a:	1c20      	adds	r0, r4, #0
  2eeb3c:	bd10      	pop	{r4, pc}
  2eeb3e:	46c0      	nop			(mov r8, r8)
  2eeb40:	00385064 	.word	0x00385064
  2eeb44:	00001150 	.word	0x00001150
  2eeb48:	00003020 	.word	0x00003020
