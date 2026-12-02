/* _ZN14ScriptCommands13ItemRemoveAll6createEP6Script
 * ScriptCommands::ItemRemoveAll::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60819
 * Address: 0x002fc121  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60819
 * Status: analysis listing
 */

002fc120 <_ZN14ScriptCommands13ItemRemoveAll6createEP6Script>:
  2fc120:	b570      	push	{r4, r5, r6, lr}
  2fc122:	4b08      	ldr	r3, [pc, #32]	(2fc144 <_ZN14ScriptCommands13ItemRemoveAll6createEP6Script+0x24>)
  2fc124:	4908      	ldr	r1, [pc, #32]	(2fc148 <_ZN14ScriptCommands13ItemRemoveAll6createEP6Script+0x28>)
  2fc126:	1c05      	adds	r5, r0, #0
  2fc128:	447b      	add	r3, pc
  2fc12a:	1859      	adds	r1, r3, r1
  2fc12c:	4a07      	ldr	r2, [pc, #28]	(2fc14c <_ZN14ScriptCommands13ItemRemoveAll6createEP6Script+0x2c>)
  2fc12e:	2010      	movs	r0, #16
  2fc130:	2301      	movs	r3, #1
  2fc132:	f785 f9f5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc136:	1c29      	adds	r1, r5, #0
  2fc138:	1c04      	adds	r4, r0, #0
  2fc13a:	f7ed fea1 	bl	2e9e80 <_ZN14ScriptCommands13ItemRemoveAllC1EP6Script>
  2fc13e:	1c20      	adds	r0, r4, #0
  2fc140:	bd70      	pop	{r4, r5, r6, pc}
  2fc142:	46c0      	nop			(mov r8, r8)
  2fc144:	00377a5c 	.word	0x00377a5c
  2fc148:	fff48c28 	.word	0xfff48c28
  2fc14c:	00000c73 	.word	0x00000c73
