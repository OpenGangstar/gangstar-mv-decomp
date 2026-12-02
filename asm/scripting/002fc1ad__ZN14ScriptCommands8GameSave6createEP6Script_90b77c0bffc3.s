/* _ZN14ScriptCommands8GameSave6createEP6Script
 * ScriptCommands::GameSave::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71158
 * Address: 0x002fc1ad  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71158
 * Status: analysis listing
 */

002fc1ac <_ZN14ScriptCommands8GameSave6createEP6Script>:
  2fc1ac:	b570      	push	{r4, r5, r6, lr}
  2fc1ae:	4b08      	ldr	r3, [pc, #32]	(2fc1d0 <_ZN14ScriptCommands8GameSave6createEP6Script+0x24>)
  2fc1b0:	4908      	ldr	r1, [pc, #32]	(2fc1d4 <_ZN14ScriptCommands8GameSave6createEP6Script+0x28>)
  2fc1b2:	22c3      	movs	r2, #195
  2fc1b4:	447b      	add	r3, pc
  2fc1b6:	1c05      	adds	r5, r0, #0
  2fc1b8:	1859      	adds	r1, r3, r1
  2fc1ba:	0112      	lsls	r2, r2, #4
  2fc1bc:	2010      	movs	r0, #16
  2fc1be:	2301      	movs	r3, #1
  2fc1c0:	f785 f9ae 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc1c4:	1c29      	adds	r1, r5, #0
  2fc1c6:	1c04      	adds	r4, r0, #0
  2fc1c8:	f7ed fdea 	bl	2e9da0 <_ZN14ScriptCommands8GameSaveC1EP6Script>
  2fc1cc:	1c20      	adds	r0, r4, #0
  2fc1ce:	bd70      	pop	{r4, r5, r6, pc}
  2fc1d0:	003779d0 	.word	0x003779d0
  2fc1d4:	fff48c28 	.word	0xfff48c28
