/* _ZN14ScriptCommands9RaceStart6createEP6Script
 * ScriptCommands::RaceStart::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61772
 * Address: 0x002fb61d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61772
 * Status: analysis listing
 */

002fb61c <_ZN14ScriptCommands9RaceStart6createEP6Script>:
  2fb61c:	b570      	push	{r4, r5, r6, lr}
  2fb61e:	4b08      	ldr	r3, [pc, #32]	(2fb640 <_ZN14ScriptCommands9RaceStart6createEP6Script+0x24>)
  2fb620:	4908      	ldr	r1, [pc, #32]	(2fb644 <_ZN14ScriptCommands9RaceStart6createEP6Script+0x28>)
  2fb622:	1c05      	adds	r5, r0, #0
  2fb624:	447b      	add	r3, pc
  2fb626:	1859      	adds	r1, r3, r1
  2fb628:	4a07      	ldr	r2, [pc, #28]	(2fb648 <_ZN14ScriptCommands9RaceStart6createEP6Script+0x2c>)
  2fb62a:	2018      	movs	r0, #24
  2fb62c:	2301      	movs	r3, #1
  2fb62e:	f785 ff77 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb632:	1c29      	adds	r1, r5, #0
  2fb634:	1c04      	adds	r4, r0, #0
  2fb636:	f7ef fcdf 	bl	2eaff8 <_ZN14ScriptCommands9RaceStartC1EP6Script>
  2fb63a:	1c20      	adds	r0, r4, #0
  2fb63c:	bd70      	pop	{r4, r5, r6, pc}
  2fb63e:	46c0      	nop			(mov r8, r8)
  2fb640:	00378560 	.word	0x00378560
  2fb644:	fff48c28 	.word	0xfff48c28
  2fb648:	00001442 	.word	0x00001442
