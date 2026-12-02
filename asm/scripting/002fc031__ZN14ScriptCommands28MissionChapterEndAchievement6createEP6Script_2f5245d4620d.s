/* _ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script
 * ScriptCommands::MissionChapterEndAchievement::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55445
 * Address: 0x002fc031  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55445
 * Status: analysis listing
 */

002fc030 <_ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script>:
  2fc030:	b570      	push	{r4, r5, r6, lr}
  2fc032:	4b08      	ldr	r3, [pc, #32]	(2fc054 <_ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script+0x24>)
  2fc034:	4908      	ldr	r1, [pc, #32]	(2fc058 <_ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script+0x28>)
  2fc036:	1c05      	adds	r5, r0, #0
  2fc038:	447b      	add	r3, pc
  2fc03a:	1859      	adds	r1, r3, r1
  2fc03c:	4a07      	ldr	r2, [pc, #28]	(2fc05c <_ZN14ScriptCommands28MissionChapterEndAchievement6createEP6Script+0x2c>)
  2fc03e:	2014      	movs	r0, #20
  2fc040:	2301      	movs	r3, #1
  2fc042:	f785 fa6d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc046:	1c29      	adds	r1, r5, #0
  2fc048:	1c04      	adds	r4, r0, #0
  2fc04a:	f7ed ffd3 	bl	2e9ff4 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script>
  2fc04e:	1c20      	adds	r0, r4, #0
  2fc050:	bd70      	pop	{r4, r5, r6, pc}
  2fc052:	46c0      	nop			(mov r8, r8)
  2fc054:	00377b4c 	.word	0x00377b4c
  2fc058:	fff48c28 	.word	0xfff48c28
  2fc05c:	00000cf5 	.word	0x00000cf5
