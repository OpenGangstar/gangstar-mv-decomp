/* _ZN14ScriptCommands15StoryDropWanted6createEP6Script
 * ScriptCommands::StoryDropWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54457
 * Address: 0x002fba6d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54457
 * Status: analysis listing
 */

002fba6c <_ZN14ScriptCommands15StoryDropWanted6createEP6Script>:
  2fba6c:	b570      	push	{r4, r5, r6, lr}
  2fba6e:	4b08      	ldr	r3, [pc, #32]	(2fba90 <_ZN14ScriptCommands15StoryDropWanted6createEP6Script+0x24>)
  2fba70:	4908      	ldr	r1, [pc, #32]	(2fba94 <_ZN14ScriptCommands15StoryDropWanted6createEP6Script+0x28>)
  2fba72:	1c05      	adds	r5, r0, #0
  2fba74:	447b      	add	r3, pc
  2fba76:	1859      	adds	r1, r3, r1
  2fba78:	4a07      	ldr	r2, [pc, #28]	(2fba98 <_ZN14ScriptCommands15StoryDropWanted6createEP6Script+0x2c>)
  2fba7a:	2014      	movs	r0, #20
  2fba7c:	2301      	movs	r3, #1
  2fba7e:	f785 fd4f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fba82:	1c29      	adds	r1, r5, #0
  2fba84:	1c04      	adds	r4, r0, #0
  2fba86:	f7ee ff23 	bl	2ea8d0 <_ZN14ScriptCommands15StoryDropWantedC1EP6Script>
  2fba8a:	1c20      	adds	r0, r4, #0
  2fba8c:	bd70      	pop	{r4, r5, r6, pc}
  2fba8e:	46c0      	nop			(mov r8, r8)
  2fba90:	00378110 	.word	0x00378110
  2fba94:	fff48c28 	.word	0xfff48c28
  2fba98:	0000105f 	.word	0x0000105f
