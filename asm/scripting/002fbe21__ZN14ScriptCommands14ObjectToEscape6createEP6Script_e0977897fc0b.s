/* _ZN14ScriptCommands14ObjectToEscape6createEP6Script
 * ScriptCommands::ObjectToEscape::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55664
 * Address: 0x002fbe21  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55664
 * Status: analysis listing
 */

002fbe20 <_ZN14ScriptCommands14ObjectToEscape6createEP6Script>:
  2fbe20:	b570      	push	{r4, r5, r6, lr}
  2fbe22:	4b08      	ldr	r3, [pc, #32]	(2fbe44 <_ZN14ScriptCommands14ObjectToEscape6createEP6Script+0x24>)
  2fbe24:	4908      	ldr	r1, [pc, #32]	(2fbe48 <_ZN14ScriptCommands14ObjectToEscape6createEP6Script+0x28>)
  2fbe26:	1c05      	adds	r5, r0, #0
  2fbe28:	447b      	add	r3, pc
  2fbe2a:	1859      	adds	r1, r3, r1
  2fbe2c:	4a07      	ldr	r2, [pc, #28]	(2fbe4c <_ZN14ScriptCommands14ObjectToEscape6createEP6Script+0x2c>)
  2fbe2e:	2020      	movs	r0, #32
  2fbe30:	2301      	movs	r3, #1
  2fbe32:	f785 fb75 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbe36:	1c29      	adds	r1, r5, #0
  2fbe38:	1c04      	adds	r4, r0, #0
  2fbe3a:	f7ee fa79 	bl	2ea330 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script>
  2fbe3e:	1c20      	adds	r0, r4, #0
  2fbe40:	bd70      	pop	{r4, r5, r6, pc}
  2fbe42:	46c0      	nop			(mov r8, r8)
  2fbe44:	00377d5c 	.word	0x00377d5c
  2fbe48:	fff48c28 	.word	0xfff48c28
  2fbe4c:	00000e7a 	.word	0x00000e7a
