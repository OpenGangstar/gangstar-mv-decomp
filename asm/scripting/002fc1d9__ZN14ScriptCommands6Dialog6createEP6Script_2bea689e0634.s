/* _ZN14ScriptCommands6Dialog6createEP6Script
 * ScriptCommands::Dialog::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53538
 * Address: 0x002fc1d9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53538
 * Status: analysis listing
 */

002fc1d8 <_ZN14ScriptCommands6Dialog6createEP6Script>:
  2fc1d8:	b570      	push	{r4, r5, r6, lr}
  2fc1da:	4b08      	ldr	r3, [pc, #32]	(2fc1fc <_ZN14ScriptCommands6Dialog6createEP6Script+0x24>)
  2fc1dc:	4908      	ldr	r1, [pc, #32]	(2fc200 <_ZN14ScriptCommands6Dialog6createEP6Script+0x28>)
  2fc1de:	1c05      	adds	r5, r0, #0
  2fc1e0:	447b      	add	r3, pc
  2fc1e2:	1859      	adds	r1, r3, r1
  2fc1e4:	4a07      	ldr	r2, [pc, #28]	(2fc204 <_ZN14ScriptCommands6Dialog6createEP6Script+0x2c>)
  2fc1e6:	2048      	movs	r0, #72
  2fc1e8:	2301      	movs	r3, #1
  2fc1ea:	f785 f999 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc1ee:	1c29      	adds	r1, r5, #0
  2fc1f0:	1c04      	adds	r4, r0, #0
  2fc1f2:	f7ed fda5 	bl	2e9d40 <_ZN14ScriptCommands6DialogC1EP6Script>
  2fc1f6:	1c20      	adds	r0, r4, #0
  2fc1f8:	bd70      	pop	{r4, r5, r6, pc}
  2fc1fa:	46c0      	nop			(mov r8, r8)
  2fc1fc:	003779a4 	.word	0x003779a4
  2fc200:	fff48c28 	.word	0xfff48c28
  2fc204:	00000b52 	.word	0x00000b52
