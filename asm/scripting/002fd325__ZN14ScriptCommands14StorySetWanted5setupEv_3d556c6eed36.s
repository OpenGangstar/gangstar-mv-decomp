/* _ZN14ScriptCommands14StorySetWanted5setupEv
 * ScriptCommands::StorySetWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66573
 * Address: 0x002fd325  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66573
 * Status: analysis listing
 */

002fd324 <_ZN14ScriptCommands14StorySetWanted5setupEv>:
  2fd324:	b510      	push	{r4, lr}
  2fd326:	1c04      	adds	r4, r0, #0
  2fd328:	f78b f978 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd32c:	6921      	ldr	r1, [r4, #16]
  2fd32e:	f7cc fdb5 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  2fd332:	bd10      	pop	{r4, pc}
