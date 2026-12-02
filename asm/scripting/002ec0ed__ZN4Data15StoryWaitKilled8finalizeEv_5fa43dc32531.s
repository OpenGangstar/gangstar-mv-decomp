/* _ZN4Data15StoryWaitKilled8finalizeEv
 * Data::StoryWaitKilled::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54197
 * Address: 0x002ec0ed  Size: 0x56
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitKilled
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54197
 * Status: analysis listing
 */

002ec0ec <_ZN4Data15StoryWaitKilled8finalizeEv>:
  2ec0ec:	b510      	push	{r4, lr}
  2ec0ee:	1c04      	adds	r4, r0, #0
  2ec0f0:	68c0      	ldr	r0, [r0, #12]
  2ec0f2:	2800      	cmp	r0, #0
  2ec0f4:	d004      	beq.n	2ec100 <_ZN4Data15StoryWaitKilled8finalizeEv+0x14>
  2ec0f6:	f795 f98f 	bl	281418 <_ZdaPv>
  2ec0fa:	2300      	movs	r3, #0
  2ec0fc:	60e3      	str	r3, [r4, #12]
  2ec0fe:	60a3      	str	r3, [r4, #8]
  2ec100:	6960      	ldr	r0, [r4, #20]
  2ec102:	2800      	cmp	r0, #0
  2ec104:	d004      	beq.n	2ec110 <_ZN4Data15StoryWaitKilled8finalizeEv+0x24>
  2ec106:	f795 f987 	bl	281418 <_ZdaPv>
  2ec10a:	2300      	movs	r3, #0
  2ec10c:	6163      	str	r3, [r4, #20]
  2ec10e:	6123      	str	r3, [r4, #16]
  2ec110:	69e0      	ldr	r0, [r4, #28]
  2ec112:	2800      	cmp	r0, #0
  2ec114:	d004      	beq.n	2ec120 <_ZN4Data15StoryWaitKilled8finalizeEv+0x34>
  2ec116:	f795 f97f 	bl	281418 <_ZdaPv>
  2ec11a:	2300      	movs	r3, #0
  2ec11c:	61e3      	str	r3, [r4, #28]
  2ec11e:	61a3      	str	r3, [r4, #24]
  2ec120:	6a60      	ldr	r0, [r4, #36]
  2ec122:	2800      	cmp	r0, #0
  2ec124:	d004      	beq.n	2ec130 <_ZN4Data15StoryWaitKilled8finalizeEv+0x44>
  2ec126:	f795 f977 	bl	281418 <_ZdaPv>
  2ec12a:	2300      	movs	r3, #0
  2ec12c:	6263      	str	r3, [r4, #36]
  2ec12e:	6223      	str	r3, [r4, #32]
  2ec130:	6ae0      	ldr	r0, [r4, #44]
  2ec132:	2800      	cmp	r0, #0
  2ec134:	d004      	beq.n	2ec140 <_ZN4Data15StoryWaitKilled8finalizeEv+0x54>
  2ec136:	f795 f96f 	bl	281418 <_ZdaPv>
  2ec13a:	2300      	movs	r3, #0
  2ec13c:	62e3      	str	r3, [r4, #44]
  2ec13e:	62a3      	str	r3, [r4, #40]
  2ec140:	bd10      	pop	{r4, pc}
