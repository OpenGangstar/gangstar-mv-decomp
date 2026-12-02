/* _ZN14ScriptCommands28MissionChapterEndAchievement5setupEv
 * ScriptCommands::MissionChapterEndAchievement::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47701
 * Address: 0x002f3591  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47701
 * Status: analysis listing
 */

002f3590 <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv>:
  2f3590:	b510      	push	{r4, lr}
  2f3592:	4b06      	ldr	r3, [pc, #24]	(2f35ac <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv+0x1c>)
  2f3594:	4a06      	ldr	r2, [pc, #24]	(2f35b0 <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv+0x20>)
  2f3596:	447b      	add	r3, pc
  2f3598:	589b      	ldr	r3, [r3, r2]
  2f359a:	681c      	ldr	r4, [r3, #0]
  2f359c:	f7f6 fd3c 	bl	2ea018 <_ZN14ScriptCommands28MissionChapterEndAchievement12getChapterIDEv>
  2f35a0:	1c01      	adds	r1, r0, #0
  2f35a2:	1c20      	adds	r0, r4, #0
  2f35a4:	f7d9 ff68 	bl	2cd478 <_ZN18AchievementManager16recordEndChapterEi>
  2f35a8:	bd10      	pop	{r4, pc}
  2f35aa:	46c0      	nop			(mov r8, r8)
  2f35ac:	003805ee 	.word	0x003805ee
  2f35b0:	00000950 	.word	0x00000950
