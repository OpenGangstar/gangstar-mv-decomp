/* _ZN14ScriptCommands10PropAttach6createEP6Script
 * ScriptCommands::PropAttach::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48665
 * Address: 0x002fbbe9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48665
 * Status: analysis listing
 */

002fbbe8 <_ZN14ScriptCommands10PropAttach6createEP6Script>:
  2fbbe8:	b570      	push	{r4, r5, r6, lr}
  2fbbea:	4b08      	ldr	r3, [pc, #32]	(2fbc0c <_ZN14ScriptCommands10PropAttach6createEP6Script+0x24>)
  2fbbec:	4908      	ldr	r1, [pc, #32]	(2fbc10 <_ZN14ScriptCommands10PropAttach6createEP6Script+0x28>)
  2fbbee:	22fa      	movs	r2, #250
  2fbbf0:	447b      	add	r3, pc
  2fbbf2:	1c05      	adds	r5, r0, #0
  2fbbf4:	1859      	adds	r1, r3, r1
  2fbbf6:	0112      	lsls	r2, r2, #4
  2fbbf8:	201c      	movs	r0, #28
  2fbbfa:	2301      	movs	r3, #1
  2fbbfc:	f785 fc90 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbc00:	1c29      	adds	r1, r5, #0
  2fbc02:	1c04      	adds	r4, r0, #0
  2fbc04:	f7ee fd44 	bl	2ea690 <_ZN14ScriptCommands10PropAttachC1EP6Script>
  2fbc08:	1c20      	adds	r0, r4, #0
  2fbc0a:	bd70      	pop	{r4, r5, r6, pc}
  2fbc0c:	00377f94 	.word	0x00377f94
  2fbc10:	fff48c28 	.word	0xfff48c28
