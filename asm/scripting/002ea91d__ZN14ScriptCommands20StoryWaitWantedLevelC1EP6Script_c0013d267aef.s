/* _ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script
 * ScriptCommands::StoryWaitWantedLevel::StoryWaitWantedLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63194
 * Address: 0x002ea91d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63194
 * Status: analysis listing
 */

002ea91c <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script>:
  2ea91c:	2200      	movs	r2, #0
  2ea91e:	4b07      	ldr	r3, [pc, #28]	(2ea93c <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script+0x20>)
  2ea920:	60c2      	str	r2, [r0, #12]
  2ea922:	7402      	strb	r2, [r0, #16]
  2ea924:	6142      	str	r2, [r0, #20]
  2ea926:	4a06      	ldr	r2, [pc, #24]	(2ea940 <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script+0x24>)
  2ea928:	447b      	add	r3, pc
  2ea92a:	6041      	str	r1, [r0, #4]
  2ea92c:	589a      	ldr	r2, [r3, r2]
  2ea92e:	1c13      	adds	r3, r2, #0
  2ea930:	3308      	adds	r3, #8
  2ea932:	3234      	adds	r2, #52
  2ea934:	6003      	str	r3, [r0, #0]
  2ea936:	6082      	str	r2, [r0, #8]
  2ea938:	4770      	bx	lr
  2ea93a:	46c0      	nop			(mov r8, r8)
  2ea93c:	0038925c 	.word	0x0038925c
  2ea940:	00001564 	.word	0x00001564
