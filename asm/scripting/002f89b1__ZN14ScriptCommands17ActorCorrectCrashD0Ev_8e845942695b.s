/* _ZN14ScriptCommands17ActorCorrectCrashD0Ev
 * ScriptCommands::ActorCorrectCrash::~ActorCorrectCrash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65309
 * Address: 0x002f89b1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65309
 * Status: analysis listing
 */

002f89b0 <_ZN14ScriptCommands17ActorCorrectCrashD0Ev>:
  2f89b0:	b510      	push	{r4, lr}
  2f89b2:	4b0a      	ldr	r3, [pc, #40]	(2f89dc <_ZN14ScriptCommands17ActorCorrectCrashD0Ev+0x2c>)
  2f89b4:	4a0a      	ldr	r2, [pc, #40]	(2f89e0 <_ZN14ScriptCommands17ActorCorrectCrashD0Ev+0x30>)
  2f89b6:	1c04      	adds	r4, r0, #0
  2f89b8:	447b      	add	r3, pc
  2f89ba:	589a      	ldr	r2, [r3, r2]
  2f89bc:	3208      	adds	r2, #8
  2f89be:	6002      	str	r2, [r0, #0]
  2f89c0:	4a08      	ldr	r2, [pc, #32]	(2f89e4 <_ZN14ScriptCommands17ActorCorrectCrashD0Ev+0x34>)
  2f89c2:	589a      	ldr	r2, [r3, r2]
  2f89c4:	3208      	adds	r2, #8
  2f89c6:	6082      	str	r2, [r0, #8]
  2f89c8:	6940      	ldr	r0, [r0, #20]
  2f89ca:	2800      	cmp	r0, #0
  2f89cc:	d001      	beq.n	2f89d2 <_ZN14ScriptCommands17ActorCorrectCrashD0Ev+0x22>
  2f89ce:	f788 fd23 	bl	281418 <_ZdaPv>
  2f89d2:	1c20      	adds	r0, r4, #0
  2f89d4:	f788 fd26 	bl	281424 <_ZdlPv>
  2f89d8:	1c20      	adds	r0, r4, #0
  2f89da:	bd10      	pop	{r4, pc}
  2f89dc:	0037b1cc 	.word	0x0037b1cc
  2f89e0:	00001814 	.word	0x00001814
  2f89e4:	00001770 	.word	0x00001770
