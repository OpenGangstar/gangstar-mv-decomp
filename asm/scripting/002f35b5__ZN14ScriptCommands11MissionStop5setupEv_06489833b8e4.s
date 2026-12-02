/* _ZN14ScriptCommands11MissionStop5setupEv
 * ScriptCommands::MissionStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47793
 * Address: 0x002f35b5  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47793
 * Status: analysis listing
 */

002f35b4 <_ZN14ScriptCommands11MissionStop5setupEv>:
  2f35b4:	b510      	push	{r4, lr}
  2f35b6:	b082      	sub	sp, #8
  2f35b8:	1c04      	adds	r4, r0, #0
  2f35ba:	f7da fbcd 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f35be:	f7da ff91 	bl	2ce4e4 <_ZN12StoryManager11missionStopEv>
  2f35c2:	f015 fbe1 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f35c6:	6861      	ldr	r1, [r4, #4]
  2f35c8:	f013 fc50 	bl	306e6c <_ZN13ScriptManager18setSaveOnScriptEndEPK6Script>
  2f35cc:	f015 fbdc 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f35d0:	f014 f92e 	bl	307830 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  2f35d4:	4668      	mov	r0, sp
  2f35d6:	f7d8 fc37 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2f35da:	4668      	mov	r0, sp
  2f35dc:	f7d7 feb0 	bl	2cb340 <_ZN8SaveGame13MiniSaveEraseEv>
  2f35e0:	f015 fbd2 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f35e4:	2300      	movs	r3, #0
  2f35e6:	6143      	str	r3, [r0, #20]
  2f35e8:	4668      	mov	r0, sp
  2f35ea:	f7d8 fc03 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2f35ee:	b002      	add	sp, #8
  2f35f0:	bd10      	pop	{r4, pc}
