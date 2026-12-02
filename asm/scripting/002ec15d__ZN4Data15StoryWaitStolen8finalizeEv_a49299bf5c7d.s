/* _ZN4Data15StoryWaitStolen8finalizeEv
 * Data::StoryWaitStolen::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48825
 * Address: 0x002ec15d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitStolen
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48825
 * Status: analysis listing
 */

002ec15c <_ZN4Data15StoryWaitStolen8finalizeEv>:
  2ec15c:	b510      	push	{r4, lr}
  2ec15e:	1c04      	adds	r4, r0, #0
  2ec160:	68c0      	ldr	r0, [r0, #12]
  2ec162:	2800      	cmp	r0, #0
  2ec164:	d004      	beq.n	2ec170 <_ZN4Data15StoryWaitStolen8finalizeEv+0x14>
  2ec166:	f795 f957 	bl	281418 <_ZdaPv>
  2ec16a:	2300      	movs	r3, #0
  2ec16c:	60e3      	str	r3, [r4, #12]
  2ec16e:	60a3      	str	r3, [r4, #8]
  2ec170:	bd10      	pop	{r4, pc}
