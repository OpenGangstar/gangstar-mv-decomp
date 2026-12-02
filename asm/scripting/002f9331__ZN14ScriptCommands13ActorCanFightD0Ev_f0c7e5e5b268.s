/* _ZN14ScriptCommands13ActorCanFightD0Ev
 * ScriptCommands::ActorCanFight::~ActorCanFight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47729
 * Address: 0x002f9331  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47729
 * Status: analysis listing
 */

002f9330 <_ZN14ScriptCommands13ActorCanFightD0Ev>:
  2f9330:	b510      	push	{r4, lr}
  2f9332:	4b0a      	ldr	r3, [pc, #40]	(2f935c <_ZN14ScriptCommands13ActorCanFightD0Ev+0x2c>)
  2f9334:	4a0a      	ldr	r2, [pc, #40]	(2f9360 <_ZN14ScriptCommands13ActorCanFightD0Ev+0x30>)
  2f9336:	1c04      	adds	r4, r0, #0
  2f9338:	447b      	add	r3, pc
  2f933a:	589a      	ldr	r2, [r3, r2]
  2f933c:	3208      	adds	r2, #8
  2f933e:	6002      	str	r2, [r0, #0]
  2f9340:	4a08      	ldr	r2, [pc, #32]	(2f9364 <_ZN14ScriptCommands13ActorCanFightD0Ev+0x34>)
  2f9342:	589a      	ldr	r2, [r3, r2]
  2f9344:	3208      	adds	r2, #8
  2f9346:	6082      	str	r2, [r0, #8]
  2f9348:	6980      	ldr	r0, [r0, #24]
  2f934a:	2800      	cmp	r0, #0
  2f934c:	d001      	beq.n	2f9352 <_ZN14ScriptCommands13ActorCanFightD0Ev+0x22>
  2f934e:	f788 f863 	bl	281418 <_ZdaPv>
  2f9352:	1c20      	adds	r0, r4, #0
  2f9354:	f788 f866 	bl	281424 <_ZdlPv>
  2f9358:	1c20      	adds	r0, r4, #0
  2f935a:	bd10      	pop	{r4, pc}
  2f935c:	0037a84c 	.word	0x0037a84c
  2f9360:	00000e18 	.word	0x00000e18
  2f9364:	00002630 	.word	0x00002630
