/* _ZN14ScriptCommands9ActorStopD0Ev
 * ScriptCommands::ActorStop::~ActorStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66999
 * Address: 0x002f9415  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66999
 * Status: analysis listing
 */

002f9414 <_ZN14ScriptCommands9ActorStopD0Ev>:
  2f9414:	b510      	push	{r4, lr}
  2f9416:	4b0a      	ldr	r3, [pc, #40]	(2f9440 <_ZN14ScriptCommands9ActorStopD0Ev+0x2c>)
  2f9418:	4a0a      	ldr	r2, [pc, #40]	(2f9444 <_ZN14ScriptCommands9ActorStopD0Ev+0x30>)
  2f941a:	1c04      	adds	r4, r0, #0
  2f941c:	447b      	add	r3, pc
  2f941e:	589a      	ldr	r2, [r3, r2]
  2f9420:	3208      	adds	r2, #8
  2f9422:	6002      	str	r2, [r0, #0]
  2f9424:	4a08      	ldr	r2, [pc, #32]	(2f9448 <_ZN14ScriptCommands9ActorStopD0Ev+0x34>)
  2f9426:	589a      	ldr	r2, [r3, r2]
  2f9428:	3208      	adds	r2, #8
  2f942a:	6082      	str	r2, [r0, #8]
  2f942c:	6940      	ldr	r0, [r0, #20]
  2f942e:	2800      	cmp	r0, #0
  2f9430:	d001      	beq.n	2f9436 <_ZN14ScriptCommands9ActorStopD0Ev+0x22>
  2f9432:	f787 fff1 	bl	281418 <_ZdaPv>
  2f9436:	1c20      	adds	r0, r4, #0
  2f9438:	f787 fff4 	bl	281424 <_ZdlPv>
  2f943c:	1c20      	adds	r0, r4, #0
  2f943e:	bd10      	pop	{r4, pc}
  2f9440:	0037a768 	.word	0x0037a768
  2f9444:	00002140 	.word	0x00002140
  2f9448:	000021c4 	.word	0x000021c4
