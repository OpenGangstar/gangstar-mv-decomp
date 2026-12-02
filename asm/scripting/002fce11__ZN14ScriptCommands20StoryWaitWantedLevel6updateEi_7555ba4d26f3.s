/* _ZN14ScriptCommands20StoryWaitWantedLevel6updateEi
 * ScriptCommands::StoryWaitWantedLevel::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54755
 * Address: 0x002fce11  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54755
 * Status: analysis listing
 */

002fce10 <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi>:
  2fce10:	b510      	push	{r4, lr}
  2fce12:	7c03      	ldrb	r3, [r0, #16]
  2fce14:	1c04      	adds	r4, r0, #0
  2fce16:	2b00      	cmp	r3, #0
  2fce18:	d10a      	bne.n	2fce30 <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x20>
  2fce1a:	f78b fbff 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fce1e:	6962      	ldr	r2, [r4, #20]
  2fce20:	6843      	ldr	r3, [r0, #4]
  2fce22:	17d0      	asrs	r0, r2, #31
  2fce24:	0fd9      	lsrs	r1, r3, #31
  2fce26:	429a      	cmp	r2, r3
  2fce28:	4148      	adcs	r0, r1
  2fce2a:	0600      	lsls	r0, r0, #24
  2fce2c:	0e00      	lsrs	r0, r0, #24
  2fce2e:	bd10      	pop	{r4, pc}
  2fce30:	f78b fbf4 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fce34:	6963      	ldr	r3, [r4, #20]
  2fce36:	6842      	ldr	r2, [r0, #4]
  2fce38:	0fd8      	lsrs	r0, r3, #31
  2fce3a:	17d1      	asrs	r1, r2, #31
  2fce3c:	429a      	cmp	r2, r3
  2fce3e:	4148      	adcs	r0, r1
  2fce40:	0600      	lsls	r0, r0, #24
  2fce42:	0e00      	lsrs	r0, r0, #24
  2fce44:	e7f3      	b.n	2fce2e <_ZN14ScriptCommands20StoryWaitWantedLevel6updateEi+0x1e>
