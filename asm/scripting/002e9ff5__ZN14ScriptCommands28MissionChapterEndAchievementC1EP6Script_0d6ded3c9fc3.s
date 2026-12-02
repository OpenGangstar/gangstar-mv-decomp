/* _ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script
 * ScriptCommands::MissionChapterEndAchievement::MissionChapterEndAchievement(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68966
 * Address: 0x002e9ff5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68966
 * Status: analysis listing
 */

002e9ff4 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script>:
  2e9ff4:	2200      	movs	r2, #0
  2e9ff6:	4b06      	ldr	r3, [pc, #24]	(2ea010 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script+0x1c>)
  2e9ff8:	60c2      	str	r2, [r0, #12]
  2e9ffa:	6102      	str	r2, [r0, #16]
  2e9ffc:	4a05      	ldr	r2, [pc, #20]	(2ea014 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script+0x20>)
  2e9ffe:	447b      	add	r3, pc
  2ea000:	6041      	str	r1, [r0, #4]
  2ea002:	589a      	ldr	r2, [r3, r2]
  2ea004:	1c13      	adds	r3, r2, #0
  2ea006:	3308      	adds	r3, #8
  2ea008:	3234      	adds	r2, #52
  2ea00a:	6003      	str	r3, [r0, #0]
  2ea00c:	6082      	str	r2, [r0, #8]
  2ea00e:	4770      	bx	lr
  2ea010:	00389b86 	.word	0x00389b86
  2ea014:	00000c3c 	.word	0x00000c3c
