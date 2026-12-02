/* _ZN14ScriptCommands17ObjectSetBehavior6createEP6Script
 * ScriptCommands::ObjectSetBehavior::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72491
 * Address: 0x002fbf11  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72491
 * Status: analysis listing
 */

002fbf10 <_ZN14ScriptCommands17ObjectSetBehavior6createEP6Script>:
  2fbf10:	b570      	push	{r4, r5, r6, lr}
  2fbf12:	4b08      	ldr	r3, [pc, #32]	(2fbf34 <_ZN14ScriptCommands17ObjectSetBehavior6createEP6Script+0x24>)
  2fbf14:	4908      	ldr	r1, [pc, #32]	(2fbf38 <_ZN14ScriptCommands17ObjectSetBehavior6createEP6Script+0x28>)
  2fbf16:	1c05      	adds	r5, r0, #0
  2fbf18:	447b      	add	r3, pc
  2fbf1a:	1859      	adds	r1, r3, r1
  2fbf1c:	4a07      	ldr	r2, [pc, #28]	(2fbf3c <_ZN14ScriptCommands17ObjectSetBehavior6createEP6Script+0x2c>)
  2fbf1e:	2020      	movs	r0, #32
  2fbf20:	2301      	movs	r3, #1
  2fbf22:	f785 fafd 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbf26:	1c29      	adds	r1, r5, #0
  2fbf28:	1c04      	adds	r4, r0, #0
  2fbf2a:	f7ee f943 	bl	2ea1b4 <_ZN14ScriptCommands17ObjectSetBehaviorC1EP6Script>
  2fbf2e:	1c20      	adds	r0, r4, #0
  2fbf30:	bd70      	pop	{r4, r5, r6, pc}
  2fbf32:	46c0      	nop			(mov r8, r8)
  2fbf34:	00377c6c 	.word	0x00377c6c
  2fbf38:	fff48c28 	.word	0xfff48c28
  2fbf3c:	00000de7 	.word	0x00000de7
