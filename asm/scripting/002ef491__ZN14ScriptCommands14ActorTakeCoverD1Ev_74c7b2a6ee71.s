/* _ZN14ScriptCommands14ActorTakeCoverD1Ev
 * ScriptCommands::ActorTakeCover::~ActorTakeCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51310
 * Address: 0x002ef491  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51310
 * Status: analysis listing
 */

002ef490 <_ZN14ScriptCommands14ActorTakeCoverD1Ev>:
  2ef490:	b510      	push	{r4, lr}
  2ef492:	4b09      	ldr	r3, [pc, #36]	(2ef4b8 <_ZN14ScriptCommands14ActorTakeCoverD1Ev+0x28>)
  2ef494:	4a09      	ldr	r2, [pc, #36]	(2ef4bc <_ZN14ScriptCommands14ActorTakeCoverD1Ev+0x2c>)
  2ef496:	1c04      	adds	r4, r0, #0
  2ef498:	447b      	add	r3, pc
  2ef49a:	589a      	ldr	r2, [r3, r2]
  2ef49c:	3208      	adds	r2, #8
  2ef49e:	6002      	str	r2, [r0, #0]
  2ef4a0:	4a07      	ldr	r2, [pc, #28]	(2ef4c0 <_ZN14ScriptCommands14ActorTakeCoverD1Ev+0x30>)
  2ef4a2:	589a      	ldr	r2, [r3, r2]
  2ef4a4:	3208      	adds	r2, #8
  2ef4a6:	6082      	str	r2, [r0, #8]
  2ef4a8:	6940      	ldr	r0, [r0, #20]
  2ef4aa:	2800      	cmp	r0, #0
  2ef4ac:	d001      	beq.n	2ef4b2 <_ZN14ScriptCommands14ActorTakeCoverD1Ev+0x22>
  2ef4ae:	f791 ffb3 	bl	281418 <_ZdaPv>
  2ef4b2:	1c20      	adds	r0, r4, #0
  2ef4b4:	bd10      	pop	{r4, pc}
  2ef4b6:	46c0      	nop			(mov r8, r8)
  2ef4b8:	003846ec 	.word	0x003846ec
  2ef4bc:	0000274c 	.word	0x0000274c
  2ef4c0:	00002194 	.word	0x00002194
