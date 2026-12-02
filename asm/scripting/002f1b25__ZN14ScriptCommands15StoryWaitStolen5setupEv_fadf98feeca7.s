/* _ZN14ScriptCommands15StoryWaitStolen5setupEv
 * ScriptCommands::StoryWaitStolen::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66042
 * Address: 0x002f1b25  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66042
 * Status: analysis listing
 */

002f1b24 <_ZN14ScriptCommands15StoryWaitStolen5setupEv>:
  2f1b24:	b510      	push	{r4, lr}
  2f1b26:	6844      	ldr	r4, [r0, #4]
  2f1b28:	6941      	ldr	r1, [r0, #20]
  2f1b2a:	1c20      	adds	r0, r4, #0
  2f1b2c:	f7f6 f9a4 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1b30:	6160      	str	r0, [r4, #20]
  2f1b32:	bd10      	pop	{r4, pc}
