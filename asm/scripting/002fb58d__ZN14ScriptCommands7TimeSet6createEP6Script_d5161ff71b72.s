/* _ZN14ScriptCommands7TimeSet6createEP6Script
 * ScriptCommands::TimeSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48877
 * Address: 0x002fb58d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48877
 * Status: analysis listing
 */

002fb58c <_ZN14ScriptCommands7TimeSet6createEP6Script>:
  2fb58c:	b570      	push	{r4, r5, r6, lr}
  2fb58e:	4b08      	ldr	r3, [pc, #32]	(2fb5b0 <_ZN14ScriptCommands7TimeSet6createEP6Script+0x24>)
  2fb590:	4908      	ldr	r1, [pc, #32]	(2fb5b4 <_ZN14ScriptCommands7TimeSet6createEP6Script+0x28>)
  2fb592:	1c05      	adds	r5, r0, #0
  2fb594:	447b      	add	r3, pc
  2fb596:	1859      	adds	r1, r3, r1
  2fb598:	4a07      	ldr	r2, [pc, #28]	(2fb5b8 <_ZN14ScriptCommands7TimeSet6createEP6Script+0x2c>)
  2fb59a:	2014      	movs	r0, #20
  2fb59c:	2301      	movs	r3, #1
  2fb59e:	f785 ffbf 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb5a2:	1c29      	adds	r1, r5, #0
  2fb5a4:	1c04      	adds	r4, r0, #0
  2fb5a6:	f7ef fd95 	bl	2eb0d4 <_ZN14ScriptCommands7TimeSetC1EP6Script>
  2fb5aa:	1c20      	adds	r0, r4, #0
  2fb5ac:	bd70      	pop	{r4, r5, r6, pc}
  2fb5ae:	46c0      	nop			(mov r8, r8)
  2fb5b0:	003785f0 	.word	0x003785f0
  2fb5b4:	fff48c28 	.word	0xfff48c28
  2fb5b8:	000014de 	.word	0x000014de
