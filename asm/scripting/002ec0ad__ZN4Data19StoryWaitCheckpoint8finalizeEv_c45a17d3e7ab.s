/* _ZN4Data19StoryWaitCheckpoint8finalizeEv
 * Data::StoryWaitCheckpoint::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63204
 * Address: 0x002ec0ad  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpoint
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63204
 * Status: analysis listing
 */

002ec0ac <_ZN4Data19StoryWaitCheckpoint8finalizeEv>:
  2ec0ac:	b510      	push	{r4, lr}
  2ec0ae:	1c04      	adds	r4, r0, #0
  2ec0b0:	68c0      	ldr	r0, [r0, #12]
  2ec0b2:	2800      	cmp	r0, #0
  2ec0b4:	d004      	beq.n	2ec0c0 <_ZN4Data19StoryWaitCheckpoint8finalizeEv+0x14>
  2ec0b6:	f795 f9af 	bl	281418 <_ZdaPv>
  2ec0ba:	2300      	movs	r3, #0
  2ec0bc:	60e3      	str	r3, [r4, #12]
  2ec0be:	60a3      	str	r3, [r4, #8]
  2ec0c0:	bd10      	pop	{r4, pc}
