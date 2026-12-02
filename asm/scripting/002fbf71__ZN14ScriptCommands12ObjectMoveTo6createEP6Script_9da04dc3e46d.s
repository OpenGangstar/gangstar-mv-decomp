/* _ZN14ScriptCommands12ObjectMoveTo6createEP6Script
 * ScriptCommands::ObjectMoveTo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52662
 * Address: 0x002fbf71  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52662
 * Status: analysis listing
 */

002fbf70 <_ZN14ScriptCommands12ObjectMoveTo6createEP6Script>:
  2fbf70:	b570      	push	{r4, r5, r6, lr}
  2fbf72:	4b08      	ldr	r3, [pc, #32]	(2fbf94 <_ZN14ScriptCommands12ObjectMoveTo6createEP6Script+0x24>)
  2fbf74:	4908      	ldr	r1, [pc, #32]	(2fbf98 <_ZN14ScriptCommands12ObjectMoveTo6createEP6Script+0x28>)
  2fbf76:	1c05      	adds	r5, r0, #0
  2fbf78:	447b      	add	r3, pc
  2fbf7a:	1859      	adds	r1, r3, r1
  2fbf7c:	4a07      	ldr	r2, [pc, #28]	(2fbf9c <_ZN14ScriptCommands12ObjectMoveTo6createEP6Script+0x2c>)
  2fbf7e:	2020      	movs	r0, #32
  2fbf80:	2301      	movs	r3, #1
  2fbf82:	f785 facd 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbf86:	1c29      	adds	r1, r5, #0
  2fbf88:	1c04      	adds	r4, r0, #0
  2fbf8a:	f7ee f8cb 	bl	2ea124 <_ZN14ScriptCommands12ObjectMoveToC1EP6Script>
  2fbf8e:	1c20      	adds	r0, r4, #0
  2fbf90:	bd70      	pop	{r4, r5, r6, pc}
  2fbf92:	46c0      	nop			(mov r8, r8)
  2fbf94:	00377c0c 	.word	0x00377c0c
  2fbf98:	fff48c28 	.word	0xfff48c28
  2fbf9c:	00000d79 	.word	0x00000d79
