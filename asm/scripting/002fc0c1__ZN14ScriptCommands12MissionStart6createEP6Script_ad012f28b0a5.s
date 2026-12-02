/* _ZN14ScriptCommands12MissionStart6createEP6Script
 * ScriptCommands::MissionStart::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66123
 * Address: 0x002fc0c1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66123
 * Status: analysis listing
 */

002fc0c0 <_ZN14ScriptCommands12MissionStart6createEP6Script>:
  2fc0c0:	b570      	push	{r4, r5, r6, lr}
  2fc0c2:	4b08      	ldr	r3, [pc, #32]	(2fc0e4 <_ZN14ScriptCommands12MissionStart6createEP6Script+0x24>)
  2fc0c4:	4908      	ldr	r1, [pc, #32]	(2fc0e8 <_ZN14ScriptCommands12MissionStart6createEP6Script+0x28>)
  2fc0c6:	1c05      	adds	r5, r0, #0
  2fc0c8:	447b      	add	r3, pc
  2fc0ca:	1859      	adds	r1, r3, r1
  2fc0cc:	4a07      	ldr	r2, [pc, #28]	(2fc0ec <_ZN14ScriptCommands12MissionStart6createEP6Script+0x2c>)
  2fc0ce:	2014      	movs	r0, #20
  2fc0d0:	2301      	movs	r3, #1
  2fc0d2:	f785 fa25 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc0d6:	1c29      	adds	r1, r5, #0
  2fc0d8:	1c04      	adds	r4, r0, #0
  2fc0da:	f7ed ff1d 	bl	2e9f18 <_ZN14ScriptCommands12MissionStartC1EP6Script>
  2fc0de:	1c20      	adds	r0, r4, #0
  2fc0e0:	bd70      	pop	{r4, r5, r6, pc}
  2fc0e2:	46c0      	nop			(mov r8, r8)
  2fc0e4:	00377abc 	.word	0x00377abc
  2fc0e8:	fff48c28 	.word	0xfff48c28
  2fc0ec:	00000c98 	.word	0x00000c98
