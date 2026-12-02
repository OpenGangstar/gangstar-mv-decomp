/* _ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script
 * ScriptCommands::StoryLockWantedLevel::StoryLockWantedLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70664
 * Address: 0x002ea971  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70664
 * Status: analysis listing
 */

002ea970 <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script>:
  2ea970:	2200      	movs	r2, #0
  2ea972:	4b07      	ldr	r3, [pc, #28]	(2ea990 <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script+0x20>)
  2ea974:	60c2      	str	r2, [r0, #12]
  2ea976:	7402      	strb	r2, [r0, #16]
  2ea978:	6142      	str	r2, [r0, #20]
  2ea97a:	6182      	str	r2, [r0, #24]
  2ea97c:	4a05      	ldr	r2, [pc, #20]	(2ea994 <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script+0x24>)
  2ea97e:	447b      	add	r3, pc
  2ea980:	6041      	str	r1, [r0, #4]
  2ea982:	589a      	ldr	r2, [r3, r2]
  2ea984:	1c13      	adds	r3, r2, #0
  2ea986:	3308      	adds	r3, #8
  2ea988:	3234      	adds	r2, #52
  2ea98a:	6003      	str	r3, [r0, #0]
  2ea98c:	6082      	str	r2, [r0, #8]
  2ea98e:	4770      	bx	lr
  2ea990:	00389206 	.word	0x00389206
  2ea994:	000016a4 	.word	0x000016a4
