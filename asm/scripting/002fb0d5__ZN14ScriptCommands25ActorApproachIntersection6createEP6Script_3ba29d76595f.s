/* _ZN14ScriptCommands25ActorApproachIntersection6createEP6Script
 * ScriptCommands::ActorApproachIntersection::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61388
 * Address: 0x002fb0d5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61388
 * Status: analysis listing
 */

002fb0d4 <_ZN14ScriptCommands25ActorApproachIntersection6createEP6Script>:
  2fb0d4:	b570      	push	{r4, r5, r6, lr}
  2fb0d6:	4b08      	ldr	r3, [pc, #32]	(2fb0f8 <_ZN14ScriptCommands25ActorApproachIntersection6createEP6Script+0x24>)
  2fb0d8:	4908      	ldr	r1, [pc, #32]	(2fb0fc <_ZN14ScriptCommands25ActorApproachIntersection6createEP6Script+0x28>)
  2fb0da:	22f4      	movs	r2, #244
  2fb0dc:	447b      	add	r3, pc
  2fb0de:	1c05      	adds	r5, r0, #0
  2fb0e0:	1859      	adds	r1, r3, r1
  2fb0e2:	0092      	lsls	r2, r2, #2
  2fb0e4:	2018      	movs	r0, #24
  2fb0e6:	2301      	movs	r3, #1
  2fb0e8:	f786 fa1a 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb0ec:	1c29      	adds	r1, r5, #0
  2fb0ee:	1c04      	adds	r4, r0, #0
  2fb0f0:	f7ed fbae 	bl	2e8850 <_ZN14ScriptCommands25ActorApproachIntersectionC1EP6Script>
  2fb0f4:	1c20      	adds	r0, r4, #0
  2fb0f6:	bd70      	pop	{r4, r5, r6, pc}
  2fb0f8:	00378aa8 	.word	0x00378aa8
  2fb0fc:	fff48c28 	.word	0xfff48c28
