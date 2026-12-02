/* _ZN14ScriptCommands9ActorMove6createEP6Script
 * ScriptCommands::ActorMove::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54848
 * Address: 0x002fc715  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54848
 * Status: analysis listing
 */

002fc714 <_ZN14ScriptCommands9ActorMove6createEP6Script>:
  2fc714:	b570      	push	{r4, r5, r6, lr}
  2fc716:	4b08      	ldr	r3, [pc, #32]	(2fc738 <_ZN14ScriptCommands9ActorMove6createEP6Script+0x24>)
  2fc718:	4908      	ldr	r1, [pc, #32]	(2fc73c <_ZN14ScriptCommands9ActorMove6createEP6Script+0x28>)
  2fc71a:	1c05      	adds	r5, r0, #0
  2fc71c:	447b      	add	r3, pc
  2fc71e:	1859      	adds	r1, r3, r1
  2fc720:	4a07      	ldr	r2, [pc, #28]	(2fc740 <_ZN14ScriptCommands9ActorMove6createEP6Script+0x2c>)
  2fc722:	2020      	movs	r0, #32
  2fc724:	2301      	movs	r3, #1
  2fc726:	f784 fefb 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc72a:	1c29      	adds	r1, r5, #0
  2fc72c:	1c04      	adds	r4, r0, #0
  2fc72e:	f7ec fee9 	bl	2e9504 <_ZN14ScriptCommands9ActorMoveC1EP6Script>
  2fc732:	1c20      	adds	r0, r4, #0
  2fc734:	bd70      	pop	{r4, r5, r6, pc}
  2fc736:	46c0      	nop			(mov r8, r8)
  2fc738:	00377468 	.word	0x00377468
  2fc73c:	fff48c28 	.word	0xfff48c28
  2fc740:	00000823 	.word	0x00000823
