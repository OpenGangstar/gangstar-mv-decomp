/* _ZN14ScriptCommands17VehicleStartChase6createEP6Script
 * ScriptCommands::VehicleStartChase::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66691
 * Address: 0x002fc445  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66691
 * Status: analysis listing
 */

002fc444 <_ZN14ScriptCommands17VehicleStartChase6createEP6Script>:
  2fc444:	b570      	push	{r4, r5, r6, lr}
  2fc446:	4b08      	ldr	r3, [pc, #32]	(2fc468 <_ZN14ScriptCommands17VehicleStartChase6createEP6Script+0x24>)
  2fc448:	4908      	ldr	r1, [pc, #32]	(2fc46c <_ZN14ScriptCommands17VehicleStartChase6createEP6Script+0x28>)
  2fc44a:	1c05      	adds	r5, r0, #0
  2fc44c:	447b      	add	r3, pc
  2fc44e:	1859      	adds	r1, r3, r1
  2fc450:	4a07      	ldr	r2, [pc, #28]	(2fc470 <_ZN14ScriptCommands17VehicleStartChase6createEP6Script+0x2c>)
  2fc452:	2020      	movs	r0, #32
  2fc454:	2301      	movs	r3, #1
  2fc456:	f785 f863 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc45a:	1c29      	adds	r1, r5, #0
  2fc45c:	1c04      	adds	r4, r0, #0
  2fc45e:	f7ed fa87 	bl	2e9970 <_ZN14ScriptCommands17VehicleStartChaseC1EP6Script>
  2fc462:	1c20      	adds	r0, r4, #0
  2fc464:	bd70      	pop	{r4, r5, r6, pc}
  2fc466:	46c0      	nop			(mov r8, r8)
  2fc468:	00377738 	.word	0x00377738
  2fc46c:	fff48c28 	.word	0xfff48c28
  2fc470:	0000098b 	.word	0x0000098b
