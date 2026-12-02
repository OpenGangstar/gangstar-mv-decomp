/* _ZN14ScriptCommands14VehicleDestroy6createEP6Script
 * ScriptCommands::VehicleDestroy::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64981
 * Address: 0x002fc505  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64981
 * Status: analysis listing
 */

002fc504 <_ZN14ScriptCommands14VehicleDestroy6createEP6Script>:
  2fc504:	b570      	push	{r4, r5, r6, lr}
  2fc506:	4b08      	ldr	r3, [pc, #32]	(2fc528 <_ZN14ScriptCommands14VehicleDestroy6createEP6Script+0x24>)
  2fc508:	4908      	ldr	r1, [pc, #32]	(2fc52c <_ZN14ScriptCommands14VehicleDestroy6createEP6Script+0x28>)
  2fc50a:	1c05      	adds	r5, r0, #0
  2fc50c:	447b      	add	r3, pc
  2fc50e:	1859      	adds	r1, r3, r1
  2fc510:	4a07      	ldr	r2, [pc, #28]	(2fc530 <_ZN14ScriptCommands14VehicleDestroy6createEP6Script+0x2c>)
  2fc512:	2018      	movs	r0, #24
  2fc514:	2301      	movs	r3, #1
  2fc516:	f785 f803 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc51a:	1c29      	adds	r1, r5, #0
  2fc51c:	1c04      	adds	r4, r0, #0
  2fc51e:	f7ed f987 	bl	2e9830 <_ZN14ScriptCommands14VehicleDestroyC1EP6Script>
  2fc522:	1c20      	adds	r0, r4, #0
  2fc524:	bd70      	pop	{r4, r5, r6, pc}
  2fc526:	46c0      	nop			(mov r8, r8)
  2fc528:	00377678 	.word	0x00377678
  2fc52c:	fff48c28 	.word	0xfff48c28
  2fc530:	0000090e 	.word	0x0000090e
