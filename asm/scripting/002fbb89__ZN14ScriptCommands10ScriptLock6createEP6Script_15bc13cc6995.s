/* _ZN14ScriptCommands10ScriptLock6createEP6Script
 * ScriptCommands::ScriptLock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50858
 * Address: 0x002fbb89  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50858
 * Status: analysis listing
 */

002fbb88 <_ZN14ScriptCommands10ScriptLock6createEP6Script>:
  2fbb88:	b570      	push	{r4, r5, r6, lr}
  2fbb8a:	4b08      	ldr	r3, [pc, #32]	(2fbbac <_ZN14ScriptCommands10ScriptLock6createEP6Script+0x24>)
  2fbb8c:	4908      	ldr	r1, [pc, #32]	(2fbbb0 <_ZN14ScriptCommands10ScriptLock6createEP6Script+0x28>)
  2fbb8e:	1c05      	adds	r5, r0, #0
  2fbb90:	447b      	add	r3, pc
  2fbb92:	1859      	adds	r1, r3, r1
  2fbb94:	4a07      	ldr	r2, [pc, #28]	(2fbbb4 <_ZN14ScriptCommands10ScriptLock6createEP6Script+0x2c>)
  2fbb96:	2014      	movs	r0, #20
  2fbb98:	2301      	movs	r3, #1
  2fbb9a:	f785 fcc1 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbb9e:	1c29      	adds	r1, r5, #0
  2fbba0:	1c04      	adds	r4, r0, #0
  2fbba2:	f7ee fdbd 	bl	2ea720 <_ZN14ScriptCommands10ScriptLockC1EP6Script>
  2fbba6:	1c20      	adds	r0, r4, #0
  2fbba8:	bd70      	pop	{r4, r5, r6, pc}
  2fbbaa:	46c0      	nop			(mov r8, r8)
  2fbbac:	00377ff4 	.word	0x00377ff4
  2fbbb0:	fff48c28 	.word	0xfff48c28
  2fbbb4:	00001006 	.word	0x00001006
