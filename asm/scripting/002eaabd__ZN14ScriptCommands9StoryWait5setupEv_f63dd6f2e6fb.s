/* _ZN14ScriptCommands9StoryWait5setupEv
 * ScriptCommands::StoryWait::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46628
 * Address: 0x002eaabd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46628
 * Status: analysis listing
 */

002eaabc <_ZN14ScriptCommands9StoryWait5setupEv>:
  2eaabc:	2301      	movs	r3, #1
  2eaabe:	425b      	negs	r3, r3
  2eaac0:	6143      	str	r3, [r0, #20]
  2eaac2:	4770      	bx	lr
