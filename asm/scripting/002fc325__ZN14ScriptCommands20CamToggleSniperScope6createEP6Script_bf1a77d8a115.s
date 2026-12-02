/* _ZN14ScriptCommands20CamToggleSniperScope6createEP6Script
 * ScriptCommands::CamToggleSniperScope::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59938
 * Address: 0x002fc325  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59938
 * Status: analysis listing
 */

002fc324 <_ZN14ScriptCommands20CamToggleSniperScope6createEP6Script>:
  2fc324:	b570      	push	{r4, r5, r6, lr}
  2fc326:	4b08      	ldr	r3, [pc, #32]	(2fc348 <_ZN14ScriptCommands20CamToggleSniperScope6createEP6Script+0x24>)
  2fc328:	4908      	ldr	r1, [pc, #32]	(2fc34c <_ZN14ScriptCommands20CamToggleSniperScope6createEP6Script+0x28>)
  2fc32a:	1c05      	adds	r5, r0, #0
  2fc32c:	447b      	add	r3, pc
  2fc32e:	1859      	adds	r1, r3, r1
  2fc330:	4a07      	ldr	r2, [pc, #28]	(2fc350 <_ZN14ScriptCommands20CamToggleSniperScope6createEP6Script+0x2c>)
  2fc332:	2014      	movs	r0, #20
  2fc334:	2301      	movs	r3, #1
  2fc336:	f785 f8f3 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc33a:	1c29      	adds	r1, r5, #0
  2fc33c:	1c04      	adds	r4, r0, #0
  2fc33e:	f7ed fbef 	bl	2e9b20 <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script>
  2fc342:	1c20      	adds	r0, r4, #0
  2fc344:	bd70      	pop	{r4, r5, r6, pc}
  2fc346:	46c0      	nop			(mov r8, r8)
  2fc348:	00377858 	.word	0x00377858
  2fc34c:	fff48c28 	.word	0xfff48c28
  2fc350:	00000a36 	.word	0x00000a36
