/* _ZN14ScriptCommands9RaceStart5setupEv
 * ScriptCommands::RaceStart::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67350
 * Address: 0x002fceed  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67350
 * Status: analysis listing
 */

002fceec <_ZN14ScriptCommands9RaceStart5setupEv>:
  2fceec:	b570      	push	{r4, r5, r6, lr}
  2fceee:	6846      	ldr	r6, [r0, #4]
  2fcef0:	1c05      	adds	r5, r0, #0
  2fcef2:	6941      	ldr	r1, [r0, #20]
  2fcef4:	1c30      	adds	r0, r6, #0
  2fcef6:	f7ea ffbf 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fcefa:	4c13      	ldr	r4, [pc, #76]	(2fcf48 <_ZN14ScriptCommands9RaceStart5setupEv+0x5c>)
  2fcefc:	4b13      	ldr	r3, [pc, #76]	(2fcf4c <_ZN14ScriptCommands9RaceStart5setupEv+0x60>)
  2fcefe:	4a14      	ldr	r2, [pc, #80]	(2fcf50 <_ZN14ScriptCommands9RaceStart5setupEv+0x64>)
  2fcf00:	447c      	add	r4, pc
  2fcf02:	58e3      	ldr	r3, [r4, r3]
  2fcf04:	6170      	str	r0, [r6, #20]
  2fcf06:	601a      	str	r2, [r3, #0]
  2fcf08:	f7d0 ff26 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fcf0c:	686b      	ldr	r3, [r5, #4]
  2fcf0e:	6880      	ldr	r0, [r0, #8]
  2fcf10:	6959      	ldr	r1, [r3, #20]
  2fcf12:	f7ea fd19 	bl	2e7948 <_ZN4Race13setPlayerPathEPK4Path>
  2fcf16:	f7d0 ff1f 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fcf1a:	6880      	ldr	r0, [r0, #8]
  2fcf1c:	f7ea f8ec 	bl	2e70f8 <_ZN4Race5readyEv>
  2fcf20:	f78b fb7c 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fcf24:	1c04      	adds	r4, r0, #0
  2fcf26:	f7cc ffb5 	bl	2c9e94 <_ZN18WantedLevelManager16storeWantedLevelEv>
  2fcf2a:	1c20      	adds	r0, r4, #0
  2fcf2c:	f7cc ffbc 	bl	2c9ea8 <_ZN18WantedLevelManager16resetWantedLevelEv>
  2fcf30:	1c20      	adds	r0, r4, #0
  2fcf32:	2100      	movs	r1, #0
  2fcf34:	f7cc ffea 	bl	2c9f0c <_ZN18WantedLevelManager4lockEi>
  2fcf38:	f7d0 ff0e 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fcf3c:	4905      	ldr	r1, [pc, #20]	(2fcf54 <_ZN14ScriptCommands9RaceStart5setupEv+0x68>)
  2fcf3e:	2201      	movs	r2, #1
  2fcf40:	f7d1 f826 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  2fcf44:	bd70      	pop	{r4, r5, r6, pc}
  2fcf46:	46c0      	nop			(mov r8, r8)
  2fcf48:	00376c84 	.word	0x00376c84
  2fcf4c:	00001ce4 	.word	0x00001ce4
  2fcf50:	00000bb8 	.word	0x00000bb8
  2fcf54:	0000313c 	.word	0x0000313c
