/* _ZN14ScriptCommands13FactionStatus6createEP6Script
 * ScriptCommands::FactionStatus::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55565
 * Address: 0x002fc0f1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55565
 * Status: analysis listing
 */

002fc0f0 <_ZN14ScriptCommands13FactionStatus6createEP6Script>:
  2fc0f0:	b570      	push	{r4, r5, r6, lr}
  2fc0f2:	4b08      	ldr	r3, [pc, #32]	(2fc114 <_ZN14ScriptCommands13FactionStatus6createEP6Script+0x24>)
  2fc0f4:	4908      	ldr	r1, [pc, #32]	(2fc118 <_ZN14ScriptCommands13FactionStatus6createEP6Script+0x28>)
  2fc0f6:	1c05      	adds	r5, r0, #0
  2fc0f8:	447b      	add	r3, pc
  2fc0fa:	1859      	adds	r1, r3, r1
  2fc0fc:	4a07      	ldr	r2, [pc, #28]	(2fc11c <_ZN14ScriptCommands13FactionStatus6createEP6Script+0x2c>)
  2fc0fe:	2018      	movs	r0, #24
  2fc100:	2301      	movs	r3, #1
  2fc102:	f785 fa0d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc106:	1c29      	adds	r1, r5, #0
  2fc108:	1c04      	adds	r4, r0, #0
  2fc10a:	f7ed fedf 	bl	2e9ecc <_ZN14ScriptCommands13FactionStatusC1EP6Script>
  2fc10e:	1c20      	adds	r0, r4, #0
  2fc110:	bd70      	pop	{r4, r5, r6, pc}
  2fc112:	46c0      	nop			(mov r8, r8)
  2fc114:	00377a8c 	.word	0x00377a8c
  2fc118:	fff48c28 	.word	0xfff48c28
  2fc11c:	00000c83 	.word	0x00000c83
