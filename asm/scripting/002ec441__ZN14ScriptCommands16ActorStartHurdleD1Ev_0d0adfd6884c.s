/* _ZN14ScriptCommands16ActorStartHurdleD1Ev
 * ScriptCommands::ActorStartHurdle::~ActorStartHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62162
 * Address: 0x002ec441  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62162
 * Status: analysis listing
 */

002ec440 <_ZN14ScriptCommands16ActorStartHurdleD1Ev>:
  2ec440:	b510      	push	{r4, lr}
  2ec442:	4b09      	ldr	r3, [pc, #36]	(2ec468 <_ZN14ScriptCommands16ActorStartHurdleD1Ev+0x28>)
  2ec444:	4a09      	ldr	r2, [pc, #36]	(2ec46c <_ZN14ScriptCommands16ActorStartHurdleD1Ev+0x2c>)
  2ec446:	1c04      	adds	r4, r0, #0
  2ec448:	447b      	add	r3, pc
  2ec44a:	589a      	ldr	r2, [r3, r2]
  2ec44c:	3208      	adds	r2, #8
  2ec44e:	6002      	str	r2, [r0, #0]
  2ec450:	4a07      	ldr	r2, [pc, #28]	(2ec470 <_ZN14ScriptCommands16ActorStartHurdleD1Ev+0x30>)
  2ec452:	589a      	ldr	r2, [r3, r2]
  2ec454:	3208      	adds	r2, #8
  2ec456:	6082      	str	r2, [r0, #8]
  2ec458:	6940      	ldr	r0, [r0, #20]
  2ec45a:	2800      	cmp	r0, #0
  2ec45c:	d001      	beq.n	2ec462 <_ZN14ScriptCommands16ActorStartHurdleD1Ev+0x22>
  2ec45e:	f794 ffdb 	bl	281418 <_ZdaPv>
  2ec462:	1c20      	adds	r0, r4, #0
  2ec464:	bd10      	pop	{r4, pc}
  2ec466:	46c0      	nop			(mov r8, r8)
  2ec468:	0038773c 	.word	0x0038773c
  2ec46c:	00002028 	.word	0x00002028
  2ec470:	00001520 	.word	0x00001520
