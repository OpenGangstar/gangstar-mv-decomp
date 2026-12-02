/* _ZN14ScriptCommands15ActorWaitGetOut6createEP6Script
 * ScriptCommands::ActorWaitGetOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52501
 * Address: 0x002fc625  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52501
 * Status: analysis listing
 */

002fc624 <_ZN14ScriptCommands15ActorWaitGetOut6createEP6Script>:
  2fc624:	b570      	push	{r4, r5, r6, lr}
  2fc626:	4b08      	ldr	r3, [pc, #32]	(2fc648 <_ZN14ScriptCommands15ActorWaitGetOut6createEP6Script+0x24>)
  2fc628:	4908      	ldr	r1, [pc, #32]	(2fc64c <_ZN14ScriptCommands15ActorWaitGetOut6createEP6Script+0x28>)
  2fc62a:	1c05      	adds	r5, r0, #0
  2fc62c:	447b      	add	r3, pc
  2fc62e:	1859      	adds	r1, r3, r1
  2fc630:	4a07      	ldr	r2, [pc, #28]	(2fc650 <_ZN14ScriptCommands15ActorWaitGetOut6createEP6Script+0x2c>)
  2fc632:	2018      	movs	r0, #24
  2fc634:	2301      	movs	r3, #1
  2fc636:	f784 ff73 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc63a:	1c29      	adds	r1, r5, #0
  2fc63c:	1c04      	adds	r4, r0, #0
  2fc63e:	f7ed f815 	bl	2e966c <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script>
  2fc642:	1c20      	adds	r0, r4, #0
  2fc644:	bd70      	pop	{r4, r5, r6, pc}
  2fc646:	46c0      	nop			(mov r8, r8)
  2fc648:	00377558 	.word	0x00377558
  2fc64c:	fff48c28 	.word	0xfff48c28
  2fc650:	00000893 	.word	0x00000893
