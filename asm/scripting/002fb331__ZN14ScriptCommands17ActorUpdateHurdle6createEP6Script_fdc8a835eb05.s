/* _ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script
 * ScriptCommands::ActorUpdateHurdle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70591
 * Address: 0x002fb331  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70591
 * Status: analysis listing
 */

002fb330 <_ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script>:
  2fb330:	b570      	push	{r4, r5, r6, lr}
  2fb332:	4b08      	ldr	r3, [pc, #32]	(2fb354 <_ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script+0x24>)
  2fb334:	4908      	ldr	r1, [pc, #32]	(2fb358 <_ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script+0x28>)
  2fb336:	1c05      	adds	r5, r0, #0
  2fb338:	447b      	add	r3, pc
  2fb33a:	1859      	adds	r1, r3, r1
  2fb33c:	4a07      	ldr	r2, [pc, #28]	(2fb35c <_ZN14ScriptCommands17ActorUpdateHurdle6createEP6Script+0x2c>)
  2fb33e:	2018      	movs	r0, #24
  2fb340:	2301      	movs	r3, #1
  2fb342:	f786 f8ed 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb346:	1c29      	adds	r1, r5, #0
  2fb348:	1c04      	adds	r4, r0, #0
  2fb34a:	f7ed f89d 	bl	2e8488 <_ZN14ScriptCommands17ActorUpdateHurdleC1EP6Script>
  2fb34e:	1c20      	adds	r0, r4, #0
  2fb350:	bd70      	pop	{r4, r5, r6, pc}
  2fb352:	46c0      	nop			(mov r8, r8)
  2fb354:	0037884c 	.word	0x0037884c
  2fb358:	fff48c28 	.word	0xfff48c28
  2fb35c:	000001c7 	.word	0x000001c7
