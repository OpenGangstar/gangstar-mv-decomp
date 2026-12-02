/* _ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script
 * ScriptCommands::StoryLockWantedLevel::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47364
 * Address: 0x002fba0d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47364
 * Status: analysis listing
 */

002fba0c <_ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script>:
  2fba0c:	b570      	push	{r4, r5, r6, lr}
  2fba0e:	4b08      	ldr	r3, [pc, #32]	(2fba30 <_ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script+0x24>)
  2fba10:	4908      	ldr	r1, [pc, #32]	(2fba34 <_ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script+0x28>)
  2fba12:	1c05      	adds	r5, r0, #0
  2fba14:	447b      	add	r3, pc
  2fba16:	1859      	adds	r1, r3, r1
  2fba18:	4a07      	ldr	r2, [pc, #28]	(2fba38 <_ZN14ScriptCommands20StoryLockWantedLevel6createEP6Script+0x2c>)
  2fba1a:	201c      	movs	r0, #28
  2fba1c:	2301      	movs	r3, #1
  2fba1e:	f785 fd7f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fba22:	1c29      	adds	r1, r5, #0
  2fba24:	1c04      	adds	r4, r0, #0
  2fba26:	f7ee ffa3 	bl	2ea970 <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script>
  2fba2a:	1c20      	adds	r0, r4, #0
  2fba2c:	bd70      	pop	{r4, r5, r6, pc}
  2fba2e:	46c0      	nop			(mov r8, r8)
  2fba30:	00378170 	.word	0x00378170
  2fba34:	fff48c28 	.word	0xfff48c28
  2fba38:	00001088 	.word	0x00001088
