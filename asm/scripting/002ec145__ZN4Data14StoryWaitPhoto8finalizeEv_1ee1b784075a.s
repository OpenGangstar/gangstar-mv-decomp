/* _ZN4Data14StoryWaitPhoto8finalizeEv
 * Data::StoryWaitPhoto::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72053
 * Address: 0x002ec145  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitPhoto
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72053
 * Status: analysis listing
 */

002ec144 <_ZN4Data14StoryWaitPhoto8finalizeEv>:
  2ec144:	b510      	push	{r4, lr}
  2ec146:	1c04      	adds	r4, r0, #0
  2ec148:	68c0      	ldr	r0, [r0, #12]
  2ec14a:	2800      	cmp	r0, #0
  2ec14c:	d004      	beq.n	2ec158 <_ZN4Data14StoryWaitPhoto8finalizeEv+0x14>
  2ec14e:	f795 f963 	bl	281418 <_ZdaPv>
  2ec152:	2300      	movs	r3, #0
  2ec154:	60e3      	str	r3, [r4, #12]
  2ec156:	60a3      	str	r3, [r4, #8]
  2ec158:	bd10      	pop	{r4, pc}
