/* _ZN14ScriptCommands11MissionStop6createEP6Script
 * ScriptCommands::MissionStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48748
 * Address: 0x002fc091  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48748
 * Status: analysis listing
 */

002fc090 <_ZN14ScriptCommands11MissionStop6createEP6Script>:
  2fc090:	b570      	push	{r4, r5, r6, lr}
  2fc092:	4b08      	ldr	r3, [pc, #32]	(2fc0b4 <_ZN14ScriptCommands11MissionStop6createEP6Script+0x24>)
  2fc094:	4908      	ldr	r1, [pc, #32]	(2fc0b8 <_ZN14ScriptCommands11MissionStop6createEP6Script+0x28>)
  2fc096:	1c05      	adds	r5, r0, #0
  2fc098:	447b      	add	r3, pc
  2fc09a:	1859      	adds	r1, r3, r1
  2fc09c:	4a07      	ldr	r2, [pc, #28]	(2fc0bc <_ZN14ScriptCommands11MissionStop6createEP6Script+0x2c>)
  2fc09e:	2010      	movs	r0, #16
  2fc0a0:	2301      	movs	r3, #1
  2fc0a2:	f785 fa3d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc0a6:	1c29      	adds	r1, r5, #0
  2fc0a8:	1c04      	adds	r4, r0, #0
  2fc0aa:	f7ed ff5b 	bl	2e9f64 <_ZN14ScriptCommands11MissionStopC1EP6Script>
  2fc0ae:	1c20      	adds	r0, r4, #0
  2fc0b0:	bd70      	pop	{r4, r5, r6, pc}
  2fc0b2:	46c0      	nop			(mov r8, r8)
  2fc0b4:	00377aec 	.word	0x00377aec
  2fc0b8:	fff48c28 	.word	0xfff48c28
  2fc0bc:	00000cd6 	.word	0x00000cd6
