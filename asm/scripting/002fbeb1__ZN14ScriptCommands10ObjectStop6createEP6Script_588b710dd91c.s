/* _ZN14ScriptCommands10ObjectStop6createEP6Script
 * ScriptCommands::ObjectStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47158
 * Address: 0x002fbeb1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47158
 * Status: analysis listing
 */

002fbeb0 <_ZN14ScriptCommands10ObjectStop6createEP6Script>:
  2fbeb0:	b570      	push	{r4, r5, r6, lr}
  2fbeb2:	4b08      	ldr	r3, [pc, #32]	(2fbed4 <_ZN14ScriptCommands10ObjectStop6createEP6Script+0x24>)
  2fbeb4:	4908      	ldr	r1, [pc, #32]	(2fbed8 <_ZN14ScriptCommands10ObjectStop6createEP6Script+0x28>)
  2fbeb6:	1c05      	adds	r5, r0, #0
  2fbeb8:	447b      	add	r3, pc
  2fbeba:	1859      	adds	r1, r3, r1
  2fbebc:	4a07      	ldr	r2, [pc, #28]	(2fbedc <_ZN14ScriptCommands10ObjectStop6createEP6Script+0x2c>)
  2fbebe:	2018      	movs	r0, #24
  2fbec0:	2301      	movs	r3, #1
  2fbec2:	f785 fb2d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbec6:	1c29      	adds	r1, r5, #0
  2fbec8:	1c04      	adds	r4, r0, #0
  2fbeca:	f7ee f9c5 	bl	2ea258 <_ZN14ScriptCommands10ObjectStopC1EP6Script>
  2fbece:	1c20      	adds	r0, r4, #0
  2fbed0:	bd70      	pop	{r4, r5, r6, pc}
  2fbed2:	46c0      	nop			(mov r8, r8)
  2fbed4:	00377ccc 	.word	0x00377ccc
  2fbed8:	fff48c28 	.word	0xfff48c28
  2fbedc:	00000e2b 	.word	0x00000e2b
