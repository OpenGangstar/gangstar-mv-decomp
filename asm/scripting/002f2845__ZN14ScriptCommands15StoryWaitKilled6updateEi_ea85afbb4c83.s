/* _ZN14ScriptCommands15StoryWaitKilled6updateEi
 * ScriptCommands::StoryWaitKilled::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57176
 * Address: 0x002f2845  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57176
 * Status: analysis listing
 */

002f2844 <_ZN14ScriptCommands15StoryWaitKilled6updateEi>:
  2f2844:	b510      	push	{r4, lr}
  2f2846:	f7db fa87 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f284a:	2101      	movs	r1, #1
  2f284c:	1c04      	adds	r4, r0, #0
  2f284e:	f7db fd73 	bl	2ce338 <_ZN12StoryManager13updateHitListEb>
  2f2852:	1c20      	adds	r0, r4, #0
  2f2854:	f7db fa8c 	bl	2cdd70 <_ZNK12StoryManager16getNumHitTargetsEv>
  2f2858:	4243      	negs	r3, r0
  2f285a:	4158      	adcs	r0, r3
  2f285c:	bd10      	pop	{r4, pc}
