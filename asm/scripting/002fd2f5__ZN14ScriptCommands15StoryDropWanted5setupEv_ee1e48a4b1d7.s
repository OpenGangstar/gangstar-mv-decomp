/* _ZN14ScriptCommands15StoryDropWanted5setupEv
 * ScriptCommands::StoryDropWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64948
 * Address: 0x002fd2f5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64948
 * Status: analysis listing
 */

002fd2f4 <_ZN14ScriptCommands15StoryDropWanted5setupEv>:
  2fd2f4:	b510      	push	{r4, lr}
  2fd2f6:	1c04      	adds	r4, r0, #0
  2fd2f8:	f78b f990 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd2fc:	6921      	ldr	r1, [r4, #16]
  2fd2fe:	6843      	ldr	r3, [r0, #4]
  2fd300:	4299      	cmp	r1, r3
  2fd302:	da01      	bge.n	2fd308 <_ZN14ScriptCommands15StoryDropWanted5setupEv+0x14>
  2fd304:	f7cc fdca 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  2fd308:	bd10      	pop	{r4, pc}
