/* _ZN14ScriptCommands16ActorStartHurdle6createEP6Script
 * ScriptCommands::ActorStartHurdle::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67491
 * Address: 0x002fb361  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67491
 * Status: analysis listing
 */

002fb360 <_ZN14ScriptCommands16ActorStartHurdle6createEP6Script>:
  2fb360:	b570      	push	{r4, r5, r6, lr}
  2fb362:	4b08      	ldr	r3, [pc, #32]	(2fb384 <_ZN14ScriptCommands16ActorStartHurdle6createEP6Script+0x24>)
  2fb364:	4908      	ldr	r1, [pc, #32]	(2fb388 <_ZN14ScriptCommands16ActorStartHurdle6createEP6Script+0x28>)
  2fb366:	1c05      	adds	r5, r0, #0
  2fb368:	447b      	add	r3, pc
  2fb36a:	1859      	adds	r1, r3, r1
  2fb36c:	4a07      	ldr	r2, [pc, #28]	(2fb38c <_ZN14ScriptCommands16ActorStartHurdle6createEP6Script+0x2c>)
  2fb36e:	2018      	movs	r0, #24
  2fb370:	2301      	movs	r3, #1
  2fb372:	f786 f8d5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb376:	1c29      	adds	r1, r5, #0
  2fb378:	1c04      	adds	r4, r0, #0
  2fb37a:	f7ed f861 	bl	2e8440 <_ZN14ScriptCommands16ActorStartHurdleC1EP6Script>
  2fb37e:	1c20      	adds	r0, r4, #0
  2fb380:	bd70      	pop	{r4, r5, r6, pc}
  2fb382:	46c0      	nop			(mov r8, r8)
  2fb384:	0037881c 	.word	0x0037881c
  2fb388:	fff48c28 	.word	0xfff48c28
  2fb38c:	000001b7 	.word	0x000001b7
