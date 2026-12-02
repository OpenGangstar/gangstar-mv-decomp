/* _ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script
 * ScriptCommands::ObjectSetRandomDestination::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50455
 * Address: 0x002fbe81  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50455
 * Status: analysis listing
 */

002fbe80 <_ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script>:
  2fbe80:	b570      	push	{r4, r5, r6, lr}
  2fbe82:	4b08      	ldr	r3, [pc, #32]	(2fbea4 <_ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script+0x24>)
  2fbe84:	4908      	ldr	r1, [pc, #32]	(2fbea8 <_ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script+0x28>)
  2fbe86:	1c05      	adds	r5, r0, #0
  2fbe88:	447b      	add	r3, pc
  2fbe8a:	1859      	adds	r1, r3, r1
  2fbe8c:	4a07      	ldr	r2, [pc, #28]	(2fbeac <_ZN14ScriptCommands26ObjectSetRandomDestination6createEP6Script+0x2c>)
  2fbe8e:	2018      	movs	r0, #24
  2fbe90:	2301      	movs	r3, #1
  2fbe92:	f785 fb45 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbe96:	1c29      	adds	r1, r5, #0
  2fbe98:	1c04      	adds	r4, r0, #0
  2fbe9a:	f7ee fa01 	bl	2ea2a0 <_ZN14ScriptCommands26ObjectSetRandomDestinationC1EP6Script>
  2fbe9e:	1c20      	adds	r0, r4, #0
  2fbea0:	bd70      	pop	{r4, r5, r6, pc}
  2fbea2:	46c0      	nop			(mov r8, r8)
  2fbea4:	00377cfc 	.word	0x00377cfc
  2fbea8:	fff48c28 	.word	0xfff48c28
  2fbeac:	00000e37 	.word	0x00000e37
