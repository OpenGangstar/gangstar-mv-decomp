/* _ZN4Data15StoryWaitBeaten8finalizeEv
 * Data::StoryWaitBeaten::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50731
 * Address: 0x002ec055  Size: 0x56
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitBeaten
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50731
 * Status: analysis listing
 */

002ec054 <_ZN4Data15StoryWaitBeaten8finalizeEv>:
  2ec054:	b510      	push	{r4, lr}
  2ec056:	1c04      	adds	r4, r0, #0
  2ec058:	68c0      	ldr	r0, [r0, #12]
  2ec05a:	2800      	cmp	r0, #0
  2ec05c:	d004      	beq.n	2ec068 <_ZN4Data15StoryWaitBeaten8finalizeEv+0x14>
  2ec05e:	f795 f9db 	bl	281418 <_ZdaPv>
  2ec062:	2300      	movs	r3, #0
  2ec064:	60e3      	str	r3, [r4, #12]
  2ec066:	60a3      	str	r3, [r4, #8]
  2ec068:	6960      	ldr	r0, [r4, #20]
  2ec06a:	2800      	cmp	r0, #0
  2ec06c:	d004      	beq.n	2ec078 <_ZN4Data15StoryWaitBeaten8finalizeEv+0x24>
  2ec06e:	f795 f9d3 	bl	281418 <_ZdaPv>
  2ec072:	2300      	movs	r3, #0
  2ec074:	6163      	str	r3, [r4, #20]
  2ec076:	6123      	str	r3, [r4, #16]
  2ec078:	69e0      	ldr	r0, [r4, #28]
  2ec07a:	2800      	cmp	r0, #0
  2ec07c:	d004      	beq.n	2ec088 <_ZN4Data15StoryWaitBeaten8finalizeEv+0x34>
  2ec07e:	f795 f9cb 	bl	281418 <_ZdaPv>
  2ec082:	2300      	movs	r3, #0
  2ec084:	61e3      	str	r3, [r4, #28]
  2ec086:	61a3      	str	r3, [r4, #24]
  2ec088:	6a60      	ldr	r0, [r4, #36]
  2ec08a:	2800      	cmp	r0, #0
  2ec08c:	d004      	beq.n	2ec098 <_ZN4Data15StoryWaitBeaten8finalizeEv+0x44>
  2ec08e:	f795 f9c3 	bl	281418 <_ZdaPv>
  2ec092:	2300      	movs	r3, #0
  2ec094:	6263      	str	r3, [r4, #36]
  2ec096:	6223      	str	r3, [r4, #32]
  2ec098:	6ae0      	ldr	r0, [r4, #44]
  2ec09a:	2800      	cmp	r0, #0
  2ec09c:	d004      	beq.n	2ec0a8 <_ZN4Data15StoryWaitBeaten8finalizeEv+0x54>
  2ec09e:	f795 f9bb 	bl	281418 <_ZdaPv>
  2ec0a2:	2300      	movs	r3, #0
  2ec0a4:	62e3      	str	r3, [r4, #44]
  2ec0a6:	62a3      	str	r3, [r4, #40]
  2ec0a8:	bd10      	pop	{r4, pc}
