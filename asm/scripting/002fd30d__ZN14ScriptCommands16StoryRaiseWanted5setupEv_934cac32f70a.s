/* _ZN14ScriptCommands16StoryRaiseWanted5setupEv
 * ScriptCommands::StoryRaiseWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53989
 * Address: 0x002fd30d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53989
 * Status: analysis listing
 */

002fd30c <_ZN14ScriptCommands16StoryRaiseWanted5setupEv>:
  2fd30c:	b510      	push	{r4, lr}
  2fd30e:	1c04      	adds	r4, r0, #0
  2fd310:	f78b f984 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd314:	6921      	ldr	r1, [r4, #16]
  2fd316:	6843      	ldr	r3, [r0, #4]
  2fd318:	4299      	cmp	r1, r3
  2fd31a:	dd01      	ble.n	2fd320 <_ZN14ScriptCommands16StoryRaiseWanted5setupEv+0x14>
  2fd31c:	f7cc fdbe 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  2fd320:	bd10      	pop	{r4, pc}
