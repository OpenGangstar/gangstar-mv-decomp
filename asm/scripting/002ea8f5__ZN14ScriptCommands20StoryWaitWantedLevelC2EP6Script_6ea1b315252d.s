/* _ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script
 * ScriptCommands::StoryWaitWantedLevel::StoryWaitWantedLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68131
 * Address: 0x002ea8f5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68131
 * Status: analysis listing
 */

002ea8f4 <_ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script>:
  2ea8f4:	2200      	movs	r2, #0
  2ea8f6:	4b07      	ldr	r3, [pc, #28]	(2ea914 <_ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script+0x20>)
  2ea8f8:	60c2      	str	r2, [r0, #12]
  2ea8fa:	7402      	strb	r2, [r0, #16]
  2ea8fc:	6142      	str	r2, [r0, #20]
  2ea8fe:	4a06      	ldr	r2, [pc, #24]	(2ea918 <_ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script+0x24>)
  2ea900:	447b      	add	r3, pc
  2ea902:	6041      	str	r1, [r0, #4]
  2ea904:	589a      	ldr	r2, [r3, r2]
  2ea906:	1c13      	adds	r3, r2, #0
  2ea908:	3308      	adds	r3, #8
  2ea90a:	3234      	adds	r2, #52
  2ea90c:	6003      	str	r3, [r0, #0]
  2ea90e:	6082      	str	r2, [r0, #8]
  2ea910:	4770      	bx	lr
  2ea912:	46c0      	nop			(mov r8, r8)
  2ea914:	00389284 	.word	0x00389284
  2ea918:	00001564 	.word	0x00001564
