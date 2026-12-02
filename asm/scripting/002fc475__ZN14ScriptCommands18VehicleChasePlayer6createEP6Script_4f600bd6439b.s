/* _ZN14ScriptCommands18VehicleChasePlayer6createEP6Script
 * ScriptCommands::VehicleChasePlayer::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47043
 * Address: 0x002fc475  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47043
 * Status: analysis listing
 */

002fc474 <_ZN14ScriptCommands18VehicleChasePlayer6createEP6Script>:
  2fc474:	b570      	push	{r4, r5, r6, lr}
  2fc476:	4b08      	ldr	r3, [pc, #32]	(2fc498 <_ZN14ScriptCommands18VehicleChasePlayer6createEP6Script+0x24>)
  2fc478:	4908      	ldr	r1, [pc, #32]	(2fc49c <_ZN14ScriptCommands18VehicleChasePlayer6createEP6Script+0x28>)
  2fc47a:	1c05      	adds	r5, r0, #0
  2fc47c:	447b      	add	r3, pc
  2fc47e:	1859      	adds	r1, r3, r1
  2fc480:	4a07      	ldr	r2, [pc, #28]	(2fc4a0 <_ZN14ScriptCommands18VehicleChasePlayer6createEP6Script+0x2c>)
  2fc482:	2020      	movs	r0, #32
  2fc484:	2301      	movs	r3, #1
  2fc486:	f785 f84b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc48a:	1c29      	adds	r1, r5, #0
  2fc48c:	1c04      	adds	r4, r0, #0
  2fc48e:	f7ed fa4b 	bl	2e9928 <_ZN14ScriptCommands18VehicleChasePlayerC1EP6Script>
  2fc492:	1c20      	adds	r0, r4, #0
  2fc494:	bd70      	pop	{r4, r5, r6, pc}
  2fc496:	46c0      	nop			(mov r8, r8)
  2fc498:	00377708 	.word	0x00377708
  2fc49c:	fff48c28 	.word	0xfff48c28
  2fc4a0:	00000962 	.word	0x00000962
