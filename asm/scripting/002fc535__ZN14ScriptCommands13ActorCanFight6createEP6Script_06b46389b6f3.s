/* _ZN14ScriptCommands13ActorCanFight6createEP6Script
 * ScriptCommands::ActorCanFight::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50945
 * Address: 0x002fc535  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50945
 * Status: analysis listing
 */

002fc534 <_ZN14ScriptCommands13ActorCanFight6createEP6Script>:
  2fc534:	b570      	push	{r4, r5, r6, lr}
  2fc536:	4b08      	ldr	r3, [pc, #32]	(2fc558 <_ZN14ScriptCommands13ActorCanFight6createEP6Script+0x24>)
  2fc538:	4908      	ldr	r1, [pc, #32]	(2fc55c <_ZN14ScriptCommands13ActorCanFight6createEP6Script+0x28>)
  2fc53a:	1c05      	adds	r5, r0, #0
  2fc53c:	447b      	add	r3, pc
  2fc53e:	1859      	adds	r1, r3, r1
  2fc540:	4a07      	ldr	r2, [pc, #28]	(2fc560 <_ZN14ScriptCommands13ActorCanFight6createEP6Script+0x2c>)
  2fc542:	201c      	movs	r0, #28
  2fc544:	2301      	movs	r3, #1
  2fc546:	f784 ffeb 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc54a:	1c29      	adds	r1, r5, #0
  2fc54c:	1c04      	adds	r4, r0, #0
  2fc54e:	f7ed f94b 	bl	2e97e8 <_ZN14ScriptCommands13ActorCanFightC1EP6Script>
  2fc552:	1c20      	adds	r0, r4, #0
  2fc554:	bd70      	pop	{r4, r5, r6, pc}
  2fc556:	46c0      	nop			(mov r8, r8)
  2fc558:	00377648 	.word	0x00377648
  2fc55c:	fff48c28 	.word	0xfff48c28
  2fc560:	000008fc 	.word	0x000008fc
