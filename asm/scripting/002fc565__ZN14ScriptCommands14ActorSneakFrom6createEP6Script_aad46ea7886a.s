/* _ZN14ScriptCommands14ActorSneakFrom6createEP6Script
 * ScriptCommands::ActorSneakFrom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46691
 * Address: 0x002fc565  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46691
 * Status: analysis listing
 */

002fc564 <_ZN14ScriptCommands14ActorSneakFrom6createEP6Script>:
  2fc564:	b570      	push	{r4, r5, r6, lr}
  2fc566:	4b08      	ldr	r3, [pc, #32]	(2fc588 <_ZN14ScriptCommands14ActorSneakFrom6createEP6Script+0x24>)
  2fc568:	4908      	ldr	r1, [pc, #32]	(2fc58c <_ZN14ScriptCommands14ActorSneakFrom6createEP6Script+0x28>)
  2fc56a:	1c05      	adds	r5, r0, #0
  2fc56c:	447b      	add	r3, pc
  2fc56e:	1859      	adds	r1, r3, r1
  2fc570:	4a07      	ldr	r2, [pc, #28]	(2fc590 <_ZN14ScriptCommands14ActorSneakFrom6createEP6Script+0x2c>)
  2fc572:	2020      	movs	r0, #32
  2fc574:	2301      	movs	r3, #1
  2fc576:	f784 ffd3 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc57a:	1c29      	adds	r1, r5, #0
  2fc57c:	1c04      	adds	r4, r0, #0
  2fc57e:	f7ed f90f 	bl	2e97a0 <_ZN14ScriptCommands14ActorSneakFromC1EP6Script>
  2fc582:	1c20      	adds	r0, r4, #0
  2fc584:	bd70      	pop	{r4, r5, r6, pc}
  2fc586:	46c0      	nop			(mov r8, r8)
  2fc588:	00377618 	.word	0x00377618
  2fc58c:	fff48c28 	.word	0xfff48c28
  2fc590:	000008e9 	.word	0x000008e9
