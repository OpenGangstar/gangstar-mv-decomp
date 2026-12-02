/* _ZN12StoryManager8tearDownEv
 * StoryManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69822
 * Address: 0x002ce20d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69822
 * Status: analysis listing
 */

002ce20c <_ZN12StoryManager8tearDownEv>:
  2ce20c:	b570      	push	{r4, r5, r6, lr}
  2ce20e:	4c08      	ldr	r4, [pc, #32]	(2ce230 <_ZN12StoryManager8tearDownEv+0x24>)
  2ce210:	4e08      	ldr	r6, [pc, #32]	(2ce234 <_ZN12StoryManager8tearDownEv+0x28>)
  2ce212:	447c      	add	r4, pc
  2ce214:	59a3      	ldr	r3, [r4, r6]
  2ce216:	681d      	ldr	r5, [r3, #0]
  2ce218:	2d00      	cmp	r5, #0
  2ce21a:	d005      	beq.n	2ce228 <_ZN12StoryManager8tearDownEv+0x1c>
  2ce21c:	1c28      	adds	r0, r5, #0
  2ce21e:	f7ff fe63 	bl	2cdee8 <_ZN12StoryManagerD1Ev>
  2ce222:	1c28      	adds	r0, r5, #0
  2ce224:	f7b3 f8fe 	bl	281424 <_ZdlPv>
  2ce228:	59a3      	ldr	r3, [r4, r6]
  2ce22a:	2200      	movs	r2, #0
  2ce22c:	601a      	str	r2, [r3, #0]
  2ce22e:	bd70      	pop	{r4, r5, r6, pc}
  2ce230:	003a5972 	.word	0x003a5972
  2ce234:	00002908 	.word	0x00002908
