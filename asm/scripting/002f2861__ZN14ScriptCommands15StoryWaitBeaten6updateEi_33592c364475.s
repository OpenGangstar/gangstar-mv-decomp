/* _ZN14ScriptCommands15StoryWaitBeaten6updateEi
 * ScriptCommands::StoryWaitBeaten::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71574
 * Address: 0x002f2861  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71574
 * Status: analysis listing
 */

002f2860 <_ZN14ScriptCommands15StoryWaitBeaten6updateEi>:
  2f2860:	b510      	push	{r4, lr}
  2f2862:	f7db fa79 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f2866:	2100      	movs	r1, #0
  2f2868:	1c04      	adds	r4, r0, #0
  2f286a:	f7db fd65 	bl	2ce338 <_ZN12StoryManager13updateHitListEb>
  2f286e:	1c20      	adds	r0, r4, #0
  2f2870:	f7db fa7e 	bl	2cdd70 <_ZNK12StoryManager16getNumHitTargetsEv>
  2f2874:	4243      	negs	r3, r0
  2f2876:	4158      	adcs	r0, r3
  2f2878:	bd10      	pop	{r4, pc}
