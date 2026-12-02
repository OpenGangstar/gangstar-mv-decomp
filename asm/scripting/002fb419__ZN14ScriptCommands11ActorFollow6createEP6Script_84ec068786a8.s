/* _ZN14ScriptCommands11ActorFollow6createEP6Script
 * ScriptCommands::ActorFollow::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53325
 * Address: 0x002fb419  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53325
 * Status: analysis listing
 */

002fb418 <_ZN14ScriptCommands11ActorFollow6createEP6Script>:
  2fb418:	b570      	push	{r4, r5, r6, lr}
  2fb41a:	4b08      	ldr	r3, [pc, #32]	(2fb43c <_ZN14ScriptCommands11ActorFollow6createEP6Script+0x24>)
  2fb41c:	4908      	ldr	r1, [pc, #32]	(2fb440 <_ZN14ScriptCommands11ActorFollow6createEP6Script+0x28>)
  2fb41e:	1c05      	adds	r5, r0, #0
  2fb420:	447b      	add	r3, pc
  2fb422:	1859      	adds	r1, r3, r1
  2fb424:	22cf      	movs	r2, #207
  2fb426:	2020      	movs	r0, #32
  2fb428:	2301      	movs	r3, #1
  2fb42a:	f786 f879 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb42e:	1c29      	adds	r1, r5, #0
  2fb430:	1c04      	adds	r4, r0, #0
  2fb432:	f7ec ff75 	bl	2e8320 <_ZN14ScriptCommands11ActorFollowC1EP6Script>
  2fb436:	1c20      	adds	r0, r4, #0
  2fb438:	bd70      	pop	{r4, r5, r6, pc}
  2fb43a:	46c0      	nop			(mov r8, r8)
  2fb43c:	00378764 	.word	0x00378764
  2fb440:	fff48c28 	.word	0xfff48c28
