/* _ZN14ScriptCommands20ActorDriveRecklessly6createEP6Script
 * ScriptCommands::ActorDriveRecklessly::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47964
 * Address: 0x002fb1e9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47964
 * Status: analysis listing
 */

002fb1e8 <_ZN14ScriptCommands20ActorDriveRecklessly6createEP6Script>:
  2fb1e8:	b570      	push	{r4, r5, r6, lr}
  2fb1ea:	4b08      	ldr	r3, [pc, #32]	(2fb20c <_ZN14ScriptCommands20ActorDriveRecklessly6createEP6Script+0x24>)
  2fb1ec:	4908      	ldr	r1, [pc, #32]	(2fb210 <_ZN14ScriptCommands20ActorDriveRecklessly6createEP6Script+0x28>)
  2fb1ee:	22d6      	movs	r2, #214
  2fb1f0:	447b      	add	r3, pc
  2fb1f2:	1c05      	adds	r5, r0, #0
  2fb1f4:	1859      	adds	r1, r3, r1
  2fb1f6:	0092      	lsls	r2, r2, #2
  2fb1f8:	201c      	movs	r0, #28
  2fb1fa:	2301      	movs	r3, #1
  2fb1fc:	f786 f990 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb200:	1c29      	adds	r1, r5, #0
  2fb202:	1c04      	adds	r4, r0, #0
  2fb204:	f7ed fa3c 	bl	2e8680 <_ZN14ScriptCommands20ActorDriveRecklesslyC1EP6Script>
  2fb208:	1c20      	adds	r0, r4, #0
  2fb20a:	bd70      	pop	{r4, r5, r6, pc}
  2fb20c:	00378994 	.word	0x00378994
  2fb210:	fff48c28 	.word	0xfff48c28
