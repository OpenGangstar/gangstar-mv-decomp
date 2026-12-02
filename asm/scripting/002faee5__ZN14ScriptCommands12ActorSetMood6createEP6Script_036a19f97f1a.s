/* _ZN14ScriptCommands12ActorSetMood6createEP6Script
 * ScriptCommands::ActorSetMood::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54917
 * Address: 0x002faee5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54917
 * Status: analysis listing
 */

002faee4 <_ZN14ScriptCommands12ActorSetMood6createEP6Script>:
  2faee4:	b570      	push	{r4, r5, r6, lr}
  2faee6:	4b08      	ldr	r3, [pc, #32]	(2faf08 <_ZN14ScriptCommands12ActorSetMood6createEP6Script+0x24>)
  2faee8:	4908      	ldr	r1, [pc, #32]	(2faf0c <_ZN14ScriptCommands12ActorSetMood6createEP6Script+0x28>)
  2faeea:	1c05      	adds	r5, r0, #0
  2faeec:	447b      	add	r3, pc
  2faeee:	1859      	adds	r1, r3, r1
  2faef0:	4a07      	ldr	r2, [pc, #28]	(2faf10 <_ZN14ScriptCommands12ActorSetMood6createEP6Script+0x2c>)
  2faef2:	201c      	movs	r0, #28
  2faef4:	2301      	movs	r3, #1
  2faef6:	f786 fb13 	bl	281520 <_Z11CustomAllocjPKcii>
  2faefa:	1c29      	adds	r1, r5, #0
  2faefc:	1c04      	adds	r4, r0, #0
  2faefe:	f7ed fe33 	bl	2e8b68 <_ZN14ScriptCommands12ActorSetMoodC1EP6Script>
  2faf02:	1c20      	adds	r0, r4, #0
  2faf04:	bd70      	pop	{r4, r5, r6, pc}
  2faf06:	46c0      	nop			(mov r8, r8)
  2faf08:	00378c98 	.word	0x00378c98
  2faf0c:	fff48c28 	.word	0xfff48c28
  2faf10:	000004b1 	.word	0x000004b1
