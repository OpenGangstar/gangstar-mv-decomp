/* _ZN14ScriptCommands12ScriptAssign6createEP6Script
 * ScriptCommands::ScriptAssign::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70806
 * Address: 0x002fbbb9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70806
 * Status: analysis listing
 */

002fbbb8 <_ZN14ScriptCommands12ScriptAssign6createEP6Script>:
  2fbbb8:	b570      	push	{r4, r5, r6, lr}
  2fbbba:	4b08      	ldr	r3, [pc, #32]	(2fbbdc <_ZN14ScriptCommands12ScriptAssign6createEP6Script+0x24>)
  2fbbbc:	4908      	ldr	r1, [pc, #32]	(2fbbe0 <_ZN14ScriptCommands12ScriptAssign6createEP6Script+0x28>)
  2fbbbe:	1c05      	adds	r5, r0, #0
  2fbbc0:	447b      	add	r3, pc
  2fbbc2:	1859      	adds	r1, r3, r1
  2fbbc4:	4a07      	ldr	r2, [pc, #28]	(2fbbe4 <_ZN14ScriptCommands12ScriptAssign6createEP6Script+0x2c>)
  2fbbc6:	2020      	movs	r0, #32
  2fbbc8:	2301      	movs	r3, #1
  2fbbca:	f785 fca9 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbbce:	1c29      	adds	r1, r5, #0
  2fbbd0:	1c04      	adds	r4, r0, #0
  2fbbd2:	f7ee fd81 	bl	2ea6d8 <_ZN14ScriptCommands12ScriptAssignC1EP6Script>
  2fbbd6:	1c20      	adds	r0, r4, #0
  2fbbd8:	bd70      	pop	{r4, r5, r6, pc}
  2fbbda:	46c0      	nop			(mov r8, r8)
  2fbbdc:	00377fc4 	.word	0x00377fc4
  2fbbe0:	fff48c28 	.word	0xfff48c28
  2fbbe4:	00000fbc 	.word	0x00000fbc
