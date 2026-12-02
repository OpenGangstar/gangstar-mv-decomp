/* _ZN14ScriptCommands15ControlsSetLock6createEP6Script
 * ScriptCommands::ControlsSetLock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53984
 * Address: 0x002fc2f5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53984
 * Status: analysis listing
 */

002fc2f4 <_ZN14ScriptCommands15ControlsSetLock6createEP6Script>:
  2fc2f4:	b570      	push	{r4, r5, r6, lr}
  2fc2f6:	4b08      	ldr	r3, [pc, #32]	(2fc318 <_ZN14ScriptCommands15ControlsSetLock6createEP6Script+0x24>)
  2fc2f8:	4908      	ldr	r1, [pc, #32]	(2fc31c <_ZN14ScriptCommands15ControlsSetLock6createEP6Script+0x28>)
  2fc2fa:	1c05      	adds	r5, r0, #0
  2fc2fc:	447b      	add	r3, pc
  2fc2fe:	1859      	adds	r1, r3, r1
  2fc300:	4a07      	ldr	r2, [pc, #28]	(2fc320 <_ZN14ScriptCommands15ControlsSetLock6createEP6Script+0x2c>)
  2fc302:	2014      	movs	r0, #20
  2fc304:	2301      	movs	r3, #1
  2fc306:	f785 f90b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc30a:	1c29      	adds	r1, r5, #0
  2fc30c:	1c04      	adds	r4, r0, #0
  2fc30e:	f7ed fc2b 	bl	2e9b68 <_ZN14ScriptCommands15ControlsSetLockC1EP6Script>
  2fc312:	1c20      	adds	r0, r4, #0
  2fc314:	bd70      	pop	{r4, r5, r6, pc}
  2fc316:	46c0      	nop			(mov r8, r8)
  2fc318:	00377888 	.word	0x00377888
  2fc31c:	fff48c28 	.word	0xfff48c28
  2fc320:	00000a46 	.word	0x00000a46
