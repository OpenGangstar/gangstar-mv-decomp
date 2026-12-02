/* _ZN14ScriptCommands15ObjectToProtect6createEP6Script
 * ScriptCommands::ObjectToProtect::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69365
 * Address: 0x002fbdf1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69365
 * Status: analysis listing
 */

002fbdf0 <_ZN14ScriptCommands15ObjectToProtect6createEP6Script>:
  2fbdf0:	b570      	push	{r4, r5, r6, lr}
  2fbdf2:	4b08      	ldr	r3, [pc, #32]	(2fbe14 <_ZN14ScriptCommands15ObjectToProtect6createEP6Script+0x24>)
  2fbdf4:	4908      	ldr	r1, [pc, #32]	(2fbe18 <_ZN14ScriptCommands15ObjectToProtect6createEP6Script+0x28>)
  2fbdf6:	1c05      	adds	r5, r0, #0
  2fbdf8:	447b      	add	r3, pc
  2fbdfa:	1859      	adds	r1, r3, r1
  2fbdfc:	4a07      	ldr	r2, [pc, #28]	(2fbe1c <_ZN14ScriptCommands15ObjectToProtect6createEP6Script+0x2c>)
  2fbdfe:	201c      	movs	r0, #28
  2fbe00:	2301      	movs	r3, #1
  2fbe02:	f785 fb8d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbe06:	1c29      	adds	r1, r5, #0
  2fbe08:	1c04      	adds	r4, r0, #0
  2fbe0a:	f7ee fab5 	bl	2ea378 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script>
  2fbe0e:	1c20      	adds	r0, r4, #0
  2fbe10:	bd70      	pop	{r4, r5, r6, pc}
  2fbe12:	46c0      	nop			(mov r8, r8)
  2fbe14:	00377d8c 	.word	0x00377d8c
  2fbe18:	fff48c28 	.word	0xfff48c28
  2fbe1c:	00000ea4 	.word	0x00000ea4
