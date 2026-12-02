/* _ZN14ScriptCommands6VarSet6createEP6Script
 * ScriptCommands::VarSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53910
 * Address: 0x002fb4cd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53910
 * Status: analysis listing
 */

002fb4cc <_ZN14ScriptCommands6VarSet6createEP6Script>:
  2fb4cc:	b570      	push	{r4, r5, r6, lr}
  2fb4ce:	4b08      	ldr	r3, [pc, #32]	(2fb4f0 <_ZN14ScriptCommands6VarSet6createEP6Script+0x24>)
  2fb4d0:	4908      	ldr	r1, [pc, #32]	(2fb4f4 <_ZN14ScriptCommands6VarSet6createEP6Script+0x28>)
  2fb4d2:	1c05      	adds	r5, r0, #0
  2fb4d4:	447b      	add	r3, pc
  2fb4d6:	1859      	adds	r1, r3, r1
  2fb4d8:	4a07      	ldr	r2, [pc, #28]	(2fb4f8 <_ZN14ScriptCommands6VarSet6createEP6Script+0x2c>)
  2fb4da:	2018      	movs	r0, #24
  2fb4dc:	2301      	movs	r3, #1
  2fb4de:	f786 f81f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb4e2:	1c29      	adds	r1, r5, #0
  2fb4e4:	1c04      	adds	r4, r0, #0
  2fb4e6:	f7ef fe8f 	bl	2eb208 <_ZN14ScriptCommands6VarSetC1EP6Script>
  2fb4ea:	1c20      	adds	r0, r4, #0
  2fb4ec:	bd70      	pop	{r4, r5, r6, pc}
  2fb4ee:	46c0      	nop			(mov r8, r8)
  2fb4f0:	003786b0 	.word	0x003786b0
  2fb4f4:	fff48c28 	.word	0xfff48c28
  2fb4f8:	0000152a 	.word	0x0000152a
