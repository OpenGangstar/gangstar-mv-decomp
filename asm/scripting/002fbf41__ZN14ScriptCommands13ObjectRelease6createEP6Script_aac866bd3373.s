/* _ZN14ScriptCommands13ObjectRelease6createEP6Script
 * ScriptCommands::ObjectRelease::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49175
 * Address: 0x002fbf41  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49175
 * Status: analysis listing
 */

002fbf40 <_ZN14ScriptCommands13ObjectRelease6createEP6Script>:
  2fbf40:	b570      	push	{r4, r5, r6, lr}
  2fbf42:	4b08      	ldr	r3, [pc, #32]	(2fbf64 <_ZN14ScriptCommands13ObjectRelease6createEP6Script+0x24>)
  2fbf44:	4908      	ldr	r1, [pc, #32]	(2fbf68 <_ZN14ScriptCommands13ObjectRelease6createEP6Script+0x28>)
  2fbf46:	1c05      	adds	r5, r0, #0
  2fbf48:	447b      	add	r3, pc
  2fbf4a:	1859      	adds	r1, r3, r1
  2fbf4c:	4a07      	ldr	r2, [pc, #28]	(2fbf6c <_ZN14ScriptCommands13ObjectRelease6createEP6Script+0x2c>)
  2fbf4e:	2018      	movs	r0, #24
  2fbf50:	2301      	movs	r3, #1
  2fbf52:	f785 fae5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbf56:	1c29      	adds	r1, r5, #0
  2fbf58:	1c04      	adds	r4, r0, #0
  2fbf5a:	f7ee f907 	bl	2ea16c <_ZN14ScriptCommands13ObjectReleaseC1EP6Script>
  2fbf5e:	1c20      	adds	r0, r4, #0
  2fbf60:	bd70      	pop	{r4, r5, r6, pc}
  2fbf62:	46c0      	nop			(mov r8, r8)
  2fbf64:	00377c3c 	.word	0x00377c3c
  2fbf68:	fff48c28 	.word	0xfff48c28
  2fbf6c:	00000dd6 	.word	0x00000dd6
