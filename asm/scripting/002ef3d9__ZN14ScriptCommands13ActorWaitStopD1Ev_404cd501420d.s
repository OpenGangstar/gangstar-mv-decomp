/* _ZN14ScriptCommands13ActorWaitStopD1Ev
 * ScriptCommands::ActorWaitStop::~ActorWaitStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46024
 * Address: 0x002ef3d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46024
 * Status: analysis listing
 */

002ef3d8 <_ZN14ScriptCommands13ActorWaitStopD1Ev>:
  2ef3d8:	b510      	push	{r4, lr}
  2ef3da:	4b09      	ldr	r3, [pc, #36]	(2ef400 <_ZN14ScriptCommands13ActorWaitStopD1Ev+0x28>)
  2ef3dc:	4a09      	ldr	r2, [pc, #36]	(2ef404 <_ZN14ScriptCommands13ActorWaitStopD1Ev+0x2c>)
  2ef3de:	1c04      	adds	r4, r0, #0
  2ef3e0:	447b      	add	r3, pc
  2ef3e2:	589a      	ldr	r2, [r3, r2]
  2ef3e4:	3208      	adds	r2, #8
  2ef3e6:	6002      	str	r2, [r0, #0]
  2ef3e8:	4a07      	ldr	r2, [pc, #28]	(2ef408 <_ZN14ScriptCommands13ActorWaitStopD1Ev+0x30>)
  2ef3ea:	589a      	ldr	r2, [r3, r2]
  2ef3ec:	3208      	adds	r2, #8
  2ef3ee:	6082      	str	r2, [r0, #8]
  2ef3f0:	6940      	ldr	r0, [r0, #20]
  2ef3f2:	2800      	cmp	r0, #0
  2ef3f4:	d001      	beq.n	2ef3fa <_ZN14ScriptCommands13ActorWaitStopD1Ev+0x22>
  2ef3f6:	f792 f80f 	bl	281418 <_ZdaPv>
  2ef3fa:	1c20      	adds	r0, r4, #0
  2ef3fc:	bd10      	pop	{r4, pc}
  2ef3fe:	46c0      	nop			(mov r8, r8)
  2ef400:	003847a4 	.word	0x003847a4
  2ef404:	000027d0 	.word	0x000027d0
  2ef408:	00003058 	.word	0x00003058
