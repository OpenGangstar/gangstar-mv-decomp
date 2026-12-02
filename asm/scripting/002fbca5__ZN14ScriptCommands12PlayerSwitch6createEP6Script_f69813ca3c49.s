/* _ZN14ScriptCommands12PlayerSwitch6createEP6Script
 * ScriptCommands::PlayerSwitch::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64045
 * Address: 0x002fbca5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64045
 * Status: analysis listing
 */

002fbca4 <_ZN14ScriptCommands12PlayerSwitch6createEP6Script>:
  2fbca4:	b570      	push	{r4, r5, r6, lr}
  2fbca6:	4b08      	ldr	r3, [pc, #32]	(2fbcc8 <_ZN14ScriptCommands12PlayerSwitch6createEP6Script+0x24>)
  2fbca8:	4908      	ldr	r1, [pc, #32]	(2fbccc <_ZN14ScriptCommands12PlayerSwitch6createEP6Script+0x28>)
  2fbcaa:	1c05      	adds	r5, r0, #0
  2fbcac:	447b      	add	r3, pc
  2fbcae:	1859      	adds	r1, r3, r1
  2fbcb0:	4a07      	ldr	r2, [pc, #28]	(2fbcd0 <_ZN14ScriptCommands12PlayerSwitch6createEP6Script+0x2c>)
  2fbcb2:	2018      	movs	r0, #24
  2fbcb4:	2301      	movs	r3, #1
  2fbcb6:	f785 fc33 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbcba:	1c29      	adds	r1, r5, #0
  2fbcbc:	1c04      	adds	r4, r0, #0
  2fbcbe:	f7ee fc57 	bl	2ea570 <_ZN14ScriptCommands12PlayerSwitchC1EP6Script>
  2fbcc2:	1c20      	adds	r0, r4, #0
  2fbcc4:	bd70      	pop	{r4, r5, r6, pc}
  2fbcc6:	46c0      	nop			(mov r8, r8)
  2fbcc8:	00377ed8 	.word	0x00377ed8
  2fbccc:	fff48c28 	.word	0xfff48c28
  2fbcd0:	00000f5a 	.word	0x00000f5a
