/* _ZN14ScriptCommands16VehicleStopChase6createEP6Script
 * ScriptCommands::VehicleStopChase::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47838
 * Address: 0x002fc415  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47838
 * Status: analysis listing
 */

002fc414 <_ZN14ScriptCommands16VehicleStopChase6createEP6Script>:
  2fc414:	b570      	push	{r4, r5, r6, lr}
  2fc416:	4b08      	ldr	r3, [pc, #32]	(2fc438 <_ZN14ScriptCommands16VehicleStopChase6createEP6Script+0x24>)
  2fc418:	4908      	ldr	r1, [pc, #32]	(2fc43c <_ZN14ScriptCommands16VehicleStopChase6createEP6Script+0x28>)
  2fc41a:	1c05      	adds	r5, r0, #0
  2fc41c:	447b      	add	r3, pc
  2fc41e:	1859      	adds	r1, r3, r1
  2fc420:	4a07      	ldr	r2, [pc, #28]	(2fc440 <_ZN14ScriptCommands16VehicleStopChase6createEP6Script+0x2c>)
  2fc422:	2018      	movs	r0, #24
  2fc424:	2301      	movs	r3, #1
  2fc426:	f785 f87b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc42a:	1c29      	adds	r1, r5, #0
  2fc42c:	1c04      	adds	r4, r0, #0
  2fc42e:	f7ed fac3 	bl	2e99b8 <_ZN14ScriptCommands16VehicleStopChaseC1EP6Script>
  2fc432:	1c20      	adds	r0, r4, #0
  2fc434:	bd70      	pop	{r4, r5, r6, pc}
  2fc436:	46c0      	nop			(mov r8, r8)
  2fc438:	00377768 	.word	0x00377768
  2fc43c:	fff48c28 	.word	0xfff48c28
  2fc440:	000009a1 	.word	0x000009a1
