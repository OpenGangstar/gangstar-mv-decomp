/* _ZN14ScriptCommands13ActorWaitStop6createEP6Script
 * ScriptCommands::ActorWaitStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48886
 * Address: 0x002fc5f5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48886
 * Status: analysis listing
 */

002fc5f4 <_ZN14ScriptCommands13ActorWaitStop6createEP6Script>:
  2fc5f4:	b570      	push	{r4, r5, r6, lr}
  2fc5f6:	4b08      	ldr	r3, [pc, #32]	(2fc618 <_ZN14ScriptCommands13ActorWaitStop6createEP6Script+0x24>)
  2fc5f8:	4908      	ldr	r1, [pc, #32]	(2fc61c <_ZN14ScriptCommands13ActorWaitStop6createEP6Script+0x28>)
  2fc5fa:	1c05      	adds	r5, r0, #0
  2fc5fc:	447b      	add	r3, pc
  2fc5fe:	1859      	adds	r1, r3, r1
  2fc600:	4a07      	ldr	r2, [pc, #28]	(2fc620 <_ZN14ScriptCommands13ActorWaitStop6createEP6Script+0x2c>)
  2fc602:	2018      	movs	r0, #24
  2fc604:	2301      	movs	r3, #1
  2fc606:	f784 ff8b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc60a:	1c29      	adds	r1, r5, #0
  2fc60c:	1c04      	adds	r4, r0, #0
  2fc60e:	f7ed f85b 	bl	2e96c8 <_ZN14ScriptCommands13ActorWaitStopC1EP6Script>
  2fc612:	1c20      	adds	r0, r4, #0
  2fc614:	bd70      	pop	{r4, r5, r6, pc}
  2fc616:	46c0      	nop			(mov r8, r8)
  2fc618:	00377588 	.word	0x00377588
  2fc61c:	fff48c28 	.word	0xfff48c28
  2fc620:	000008a6 	.word	0x000008a6
