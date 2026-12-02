/* _ZN14ScriptCommands10ActorGuard6createEP6Script
 * ScriptCommands::ActorGuard::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47982
 * Address: 0x002fc685  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47982
 * Status: analysis listing
 */

002fc684 <_ZN14ScriptCommands10ActorGuard6createEP6Script>:
  2fc684:	b570      	push	{r4, r5, r6, lr}
  2fc686:	4b08      	ldr	r3, [pc, #32]	(2fc6a8 <_ZN14ScriptCommands10ActorGuard6createEP6Script+0x24>)
  2fc688:	4908      	ldr	r1, [pc, #32]	(2fc6ac <_ZN14ScriptCommands10ActorGuard6createEP6Script+0x28>)
  2fc68a:	1c05      	adds	r5, r0, #0
  2fc68c:	447b      	add	r3, pc
  2fc68e:	1859      	adds	r1, r3, r1
  2fc690:	4a07      	ldr	r2, [pc, #28]	(2fc6b0 <_ZN14ScriptCommands10ActorGuard6createEP6Script+0x2c>)
  2fc692:	2018      	movs	r0, #24
  2fc694:	2301      	movs	r3, #1
  2fc696:	f784 ff43 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc69a:	1c29      	adds	r1, r5, #0
  2fc69c:	1c04      	adds	r4, r0, #0
  2fc69e:	f7ec ff9d 	bl	2e95dc <_ZN14ScriptCommands10ActorGuardC1EP6Script>
  2fc6a2:	1c20      	adds	r0, r4, #0
  2fc6a4:	bd70      	pop	{r4, r5, r6, pc}
  2fc6a6:	46c0      	nop			(mov r8, r8)
  2fc6a8:	003774f8 	.word	0x003774f8
  2fc6ac:	fff48c28 	.word	0xfff48c28
  2fc6b0:	0000085c 	.word	0x0000085c
