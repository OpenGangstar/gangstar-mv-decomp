/* _ZN14ScriptCommands13RaceWaitEnded6updateEi
 * ScriptCommands::RaceWaitEnded::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62355
 * Address: 0x002fce49  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62355
 * Status: analysis listing
 */

002fce48 <_ZN14ScriptCommands13RaceWaitEnded6updateEi>:
  2fce48:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2fce4a:	1c0e      	adds	r6, r1, #0
  2fce4c:	f7d0 ff84 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fce50:	6885      	ldr	r5, [r0, #8]
  2fce52:	f00b ff99 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fce56:	4c23      	ldr	r4, [pc, #140]	(2fcee4 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x9c>)
  2fce58:	1c07      	adds	r7, r0, #0
  2fce5a:	1c28      	adds	r0, r5, #0
  2fce5c:	447c      	add	r4, pc
  2fce5e:	f7ea fabf 	bl	2e73e0 <_ZN4Race8evaluateEv>
  2fce62:	2800      	cmp	r0, #0
  2fce64:	d121      	bne.n	2fceaa <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x62>
  2fce66:	1c28      	adds	r0, r5, #0
  2fce68:	f7ea f93e 	bl	2e70e8 <_ZNK4Race14isPlayerWinnerEv>
  2fce6c:	1c04      	adds	r4, r0, #0
  2fce6e:	f059 f835 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fce72:	2201      	movs	r2, #1
  2fce74:	210d      	movs	r1, #13
  2fce76:	4252      	negs	r2, r2
  2fce78:	2300      	movs	r3, #0
  2fce7a:	f058 f9fb 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fce7e:	1c28      	adds	r0, r5, #0
  2fce80:	f7ea f96c 	bl	2e715c <_ZN4Race5resetEv>
  2fce84:	2c00      	cmp	r4, #0
  2fce86:	d028      	beq.n	2fceda <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x92>
  2fce88:	f78b fbc8 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fce8c:	f7cd f846 	bl	2c9f1c <_ZN18WantedLevelManager6unlockEv>
  2fce90:	f78b fbc4 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fce94:	f7cd f822 	bl	2c9edc <_ZN18WantedLevelManager18restoreWantedLevelEv>
  2fce98:	f7d0 ff5e 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fce9c:	2101      	movs	r1, #1
  2fce9e:	4249      	negs	r1, r1
  2fcea0:	2201      	movs	r2, #1
  2fcea2:	f7d1 f875 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  2fcea6:	1c20      	adds	r0, r4, #0
  2fcea8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2fceaa:	1c38      	adds	r0, r7, #0
  2fceac:	f009 ff4e 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  2fceb0:	2800      	cmp	r0, #0
  2fceb2:	d1d8      	bne.n	2fce66 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x1e>
  2fceb4:	4d0c      	ldr	r5, [pc, #48]	(2fcee8 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0xa0>)
  2fceb6:	5967      	ldr	r7, [r4, r5]
  2fceb8:	683a      	ldr	r2, [r7, #0]
  2fceba:	2a00      	cmp	r2, #0
  2fcebc:	da08      	bge.n	2fced0 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x88>
  2fcebe:	f059 f80d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fcec2:	2201      	movs	r2, #1
  2fcec4:	4252      	negs	r2, r2
  2fcec6:	210d      	movs	r1, #13
  2fcec8:	2300      	movs	r3, #0
  2fceca:	f058 f9d3 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fcece:	683a      	ldr	r2, [r7, #0]
  2fced0:	5963      	ldr	r3, [r4, r5]
  2fced2:	1b96      	subs	r6, r2, r6
  2fced4:	2400      	movs	r4, #0
  2fced6:	601e      	str	r6, [r3, #0]
  2fced8:	e7e5      	b.n	2fcea6 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x5e>
  2fceda:	f7d0 ff3d 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fcede:	f7d1 f87f 	bl	2cdfe0 <_ZN12StoryManager11missionFailEv>
  2fcee2:	e7d9      	b.n	2fce98 <_ZN14ScriptCommands13RaceWaitEnded6updateEi+0x50>
  2fcee4:	00376d28 	.word	0x00376d28
  2fcee8:	00001ce4 	.word	0x00001ce4
