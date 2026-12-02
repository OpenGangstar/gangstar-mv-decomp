/* _ZN14ScriptCommands13ObjectSetPath6createEP6Script
 * ScriptCommands::ObjectSetPath::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62915
 * Address: 0x002fbd35  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62915
 * Status: analysis listing
 */

002fbd34 <_ZN14ScriptCommands13ObjectSetPath6createEP6Script>:
  2fbd34:	b570      	push	{r4, r5, r6, lr}
  2fbd36:	4b08      	ldr	r3, [pc, #32]	(2fbd58 <_ZN14ScriptCommands13ObjectSetPath6createEP6Script+0x24>)
  2fbd38:	4908      	ldr	r1, [pc, #32]	(2fbd5c <_ZN14ScriptCommands13ObjectSetPath6createEP6Script+0x28>)
  2fbd3a:	22ef      	movs	r2, #239
  2fbd3c:	447b      	add	r3, pc
  2fbd3e:	1c05      	adds	r5, r0, #0
  2fbd40:	1859      	adds	r1, r3, r1
  2fbd42:	0112      	lsls	r2, r2, #4
  2fbd44:	2028      	movs	r0, #40
  2fbd46:	2301      	movs	r3, #1
  2fbd48:	f785 fbea 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbd4c:	1c29      	adds	r1, r5, #0
  2fbd4e:	1c04      	adds	r4, r0, #0
  2fbd50:	f7ee fba2 	bl	2ea498 <_ZN14ScriptCommands13ObjectSetPathC1EP6Script>
  2fbd54:	1c20      	adds	r0, r4, #0
  2fbd56:	bd70      	pop	{r4, r5, r6, pc}
  2fbd58:	00377e48 	.word	0x00377e48
  2fbd5c:	fff48c28 	.word	0xfff48c28
