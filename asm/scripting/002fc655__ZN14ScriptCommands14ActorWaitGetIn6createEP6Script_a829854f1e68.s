/* _ZN14ScriptCommands14ActorWaitGetIn6createEP6Script
 * ScriptCommands::ActorWaitGetIn::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54555
 * Address: 0x002fc655  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54555
 * Status: analysis listing
 */

002fc654 <_ZN14ScriptCommands14ActorWaitGetIn6createEP6Script>:
  2fc654:	b570      	push	{r4, r5, r6, lr}
  2fc656:	4b08      	ldr	r3, [pc, #32]	(2fc678 <_ZN14ScriptCommands14ActorWaitGetIn6createEP6Script+0x24>)
  2fc658:	4908      	ldr	r1, [pc, #32]	(2fc67c <_ZN14ScriptCommands14ActorWaitGetIn6createEP6Script+0x28>)
  2fc65a:	1c05      	adds	r5, r0, #0
  2fc65c:	447b      	add	r3, pc
  2fc65e:	1859      	adds	r1, r3, r1
  2fc660:	4a07      	ldr	r2, [pc, #28]	(2fc680 <_ZN14ScriptCommands14ActorWaitGetIn6createEP6Script+0x2c>)
  2fc662:	2020      	movs	r0, #32
  2fc664:	2301      	movs	r3, #1
  2fc666:	f784 ff5b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc66a:	1c29      	adds	r1, r5, #0
  2fc66c:	1c04      	adds	r4, r0, #0
  2fc66e:	f7ec ffd9 	bl	2e9624 <_ZN14ScriptCommands14ActorWaitGetInC1EP6Script>
  2fc672:	1c20      	adds	r0, r4, #0
  2fc674:	bd70      	pop	{r4, r5, r6, pc}
  2fc676:	46c0      	nop			(mov r8, r8)
  2fc678:	00377528 	.word	0x00377528
  2fc67c:	fff48c28 	.word	0xfff48c28
  2fc680:	00000872 	.word	0x00000872
