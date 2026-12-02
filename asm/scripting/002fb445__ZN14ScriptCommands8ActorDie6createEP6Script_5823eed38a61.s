/* _ZN14ScriptCommands8ActorDie6createEP6Script
 * ScriptCommands::ActorDie::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47744
 * Address: 0x002fb445  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47744
 * Status: analysis listing
 */

002fb444 <_ZN14ScriptCommands8ActorDie6createEP6Script>:
  2fb444:	b570      	push	{r4, r5, r6, lr}
  2fb446:	4b08      	ldr	r3, [pc, #32]	(2fb468 <_ZN14ScriptCommands8ActorDie6createEP6Script+0x24>)
  2fb448:	4908      	ldr	r1, [pc, #32]	(2fb46c <_ZN14ScriptCommands8ActorDie6createEP6Script+0x28>)
  2fb44a:	1c05      	adds	r5, r0, #0
  2fb44c:	447b      	add	r3, pc
  2fb44e:	1859      	adds	r1, r3, r1
  2fb450:	22b3      	movs	r2, #179
  2fb452:	201c      	movs	r0, #28
  2fb454:	2301      	movs	r3, #1
  2fb456:	f786 f863 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb45a:	1c29      	adds	r1, r5, #0
  2fb45c:	1c04      	adds	r4, r0, #0
  2fb45e:	f7ec ff3b 	bl	2e82d8 <_ZN14ScriptCommands8ActorDieC1EP6Script>
  2fb462:	1c20      	adds	r0, r4, #0
  2fb464:	bd70      	pop	{r4, r5, r6, pc}
  2fb466:	46c0      	nop			(mov r8, r8)
  2fb468:	00378738 	.word	0x00378738
  2fb46c:	fff48c28 	.word	0xfff48c28
