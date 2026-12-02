/* _ZN14ScriptCommands10ScriptPlay6createEP6Script
 * ScriptCommands::ScriptPlay::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70794
 * Address: 0x002fbb59  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70794
 * Status: analysis listing
 */

002fbb58 <_ZN14ScriptCommands10ScriptPlay6createEP6Script>:
  2fbb58:	b570      	push	{r4, r5, r6, lr}
  2fbb5a:	4b08      	ldr	r3, [pc, #32]	(2fbb7c <_ZN14ScriptCommands10ScriptPlay6createEP6Script+0x24>)
  2fbb5c:	4908      	ldr	r1, [pc, #32]	(2fbb80 <_ZN14ScriptCommands10ScriptPlay6createEP6Script+0x28>)
  2fbb5e:	1c05      	adds	r5, r0, #0
  2fbb60:	447b      	add	r3, pc
  2fbb62:	1859      	adds	r1, r3, r1
  2fbb64:	4a07      	ldr	r2, [pc, #28]	(2fbb84 <_ZN14ScriptCommands10ScriptPlay6createEP6Script+0x2c>)
  2fbb66:	2014      	movs	r0, #20
  2fbb68:	2301      	movs	r3, #1
  2fbb6a:	f785 fcd9 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbb6e:	1c29      	adds	r1, r5, #0
  2fbb70:	1c04      	adds	r4, r0, #0
  2fbb72:	f7ee fdf9 	bl	2ea768 <_ZN14ScriptCommands10ScriptPlayC1EP6Script>
  2fbb76:	1c20      	adds	r0, r4, #0
  2fbb78:	bd70      	pop	{r4, r5, r6, pc}
  2fbb7a:	46c0      	nop			(mov r8, r8)
  2fbb7c:	00378024 	.word	0x00378024
  2fbb80:	fff48c28 	.word	0xfff48c28
  2fbb84:	00001014 	.word	0x00001014
