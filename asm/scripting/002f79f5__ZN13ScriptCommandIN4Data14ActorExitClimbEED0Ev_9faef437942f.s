/* _ZN13ScriptCommandIN4Data14ActorExitClimbEED0Ev
 * ScriptCommand<Data::ActorExitClimb>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52348
 * Address: 0x002f79f5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52348
 * Status: analysis listing
 */

002f79f4 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED0Ev>:
  2f79f4:	b510      	push	{r4, lr}
  2f79f6:	4b0a      	ldr	r3, [pc, #40]	(2f7a20 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED0Ev+0x2c>)
  2f79f8:	4a0a      	ldr	r2, [pc, #40]	(2f7a24 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED0Ev+0x30>)
  2f79fa:	1c04      	adds	r4, r0, #0
  2f79fc:	447b      	add	r3, pc
  2f79fe:	589a      	ldr	r2, [r3, r2]
  2f7a00:	3208      	adds	r2, #8
  2f7a02:	6002      	str	r2, [r0, #0]
  2f7a04:	4a08      	ldr	r2, [pc, #32]	(2f7a28 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED0Ev+0x34>)
  2f7a06:	589a      	ldr	r2, [r3, r2]
  2f7a08:	3208      	adds	r2, #8
  2f7a0a:	6082      	str	r2, [r0, #8]
  2f7a0c:	6940      	ldr	r0, [r0, #20]
  2f7a0e:	2800      	cmp	r0, #0
  2f7a10:	d001      	beq.n	2f7a16 <_ZN13ScriptCommandIN4Data14ActorExitClimbEED0Ev+0x22>
  2f7a12:	f789 fd01 	bl	281418 <_ZdaPv>
  2f7a16:	1c20      	adds	r0, r4, #0
  2f7a18:	f789 fd04 	bl	281424 <_ZdlPv>
  2f7a1c:	1c20      	adds	r0, r4, #0
  2f7a1e:	bd10      	pop	{r4, pc}
  2f7a20:	0037c188 	.word	0x0037c188
  2f7a24:	0000130c 	.word	0x0000130c
  2f7a28:	00000530 	.word	0x00000530
