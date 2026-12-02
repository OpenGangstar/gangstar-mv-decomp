/* _ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script
 * ScriptCommands::StoryWaitWantedLevel::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55806
 * Address: 0x002fba3d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55806
 * Status: analysis listing
 */

002fba3c <_ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script>:
  2fba3c:	b570      	push	{r4, r5, r6, lr}
  2fba3e:	4b08      	ldr	r3, [pc, #32]	(2fba60 <_ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script+0x24>)
  2fba40:	4908      	ldr	r1, [pc, #32]	(2fba64 <_ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script+0x28>)
  2fba42:	1c05      	adds	r5, r0, #0
  2fba44:	447b      	add	r3, pc
  2fba46:	1859      	adds	r1, r3, r1
  2fba48:	4a07      	ldr	r2, [pc, #28]	(2fba68 <_ZN14ScriptCommands20StoryWaitWantedLevel6createEP6Script+0x2c>)
  2fba4a:	2018      	movs	r0, #24
  2fba4c:	2301      	movs	r3, #1
  2fba4e:	f785 fd67 	bl	281520 <_Z11CustomAllocjPKcii>
  2fba52:	1c29      	adds	r1, r5, #0
  2fba54:	1c04      	adds	r4, r0, #0
  2fba56:	f7ee ff61 	bl	2ea91c <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script>
  2fba5a:	1c20      	adds	r0, r4, #0
  2fba5c:	bd70      	pop	{r4, r5, r6, pc}
  2fba5e:	46c0      	nop			(mov r8, r8)
  2fba60:	00378140 	.word	0x00378140
  2fba64:	fff48c28 	.word	0xfff48c28
  2fba68:	00001070 	.word	0x00001070
