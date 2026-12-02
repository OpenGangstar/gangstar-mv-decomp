/* _ZN14ScriptCommands15ActorFaceTarget6createEP6Script
 * ScriptCommands::ActorFaceTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61242
 * Address: 0x002fc6e5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61242
 * Status: analysis listing
 */

002fc6e4 <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script>:
  2fc6e4:	b570      	push	{r4, r5, r6, lr}
  2fc6e6:	4b08      	ldr	r3, [pc, #32]	(2fc708 <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script+0x24>)
  2fc6e8:	4908      	ldr	r1, [pc, #32]	(2fc70c <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script+0x28>)
  2fc6ea:	1c05      	adds	r5, r0, #0
  2fc6ec:	447b      	add	r3, pc
  2fc6ee:	1859      	adds	r1, r3, r1
  2fc6f0:	4a07      	ldr	r2, [pc, #28]	(2fc710 <_ZN14ScriptCommands15ActorFaceTarget6createEP6Script+0x2c>)
  2fc6f2:	201c      	movs	r0, #28
  2fc6f4:	2301      	movs	r3, #1
  2fc6f6:	f784 ff13 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc6fa:	1c29      	adds	r1, r5, #0
  2fc6fc:	1c04      	adds	r4, r0, #0
  2fc6fe:	f7ec ff25 	bl	2e954c <_ZN14ScriptCommands15ActorFaceTargetC1EP6Script>
  2fc702:	1c20      	adds	r0, r4, #0
  2fc704:	bd70      	pop	{r4, r5, r6, pc}
  2fc706:	46c0      	nop			(mov r8, r8)
  2fc708:	00377498 	.word	0x00377498
  2fc70c:	fff48c28 	.word	0xfff48c28
  2fc710:	00000832 	.word	0x00000832
