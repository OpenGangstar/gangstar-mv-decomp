/* _ZN4Data26StoryWaitCheckpointVehicle8finalizeEv
 * Data::StoryWaitCheckpointVehicle::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56678
 * Address: 0x002ec0c5  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitCheckpointVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56678
 * Status: analysis listing
 */

002ec0c4 <_ZN4Data26StoryWaitCheckpointVehicle8finalizeEv>:
  2ec0c4:	b510      	push	{r4, lr}
  2ec0c6:	1c04      	adds	r4, r0, #0
  2ec0c8:	68c0      	ldr	r0, [r0, #12]
  2ec0ca:	2800      	cmp	r0, #0
  2ec0cc:	d004      	beq.n	2ec0d8 <_ZN4Data26StoryWaitCheckpointVehicle8finalizeEv+0x14>
  2ec0ce:	f795 f9a3 	bl	281418 <_ZdaPv>
  2ec0d2:	2300      	movs	r3, #0
  2ec0d4:	60e3      	str	r3, [r4, #12]
  2ec0d6:	60a3      	str	r3, [r4, #8]
  2ec0d8:	69e0      	ldr	r0, [r4, #28]
  2ec0da:	2800      	cmp	r0, #0
  2ec0dc:	d004      	beq.n	2ec0e8 <_ZN4Data26StoryWaitCheckpointVehicle8finalizeEv+0x24>
  2ec0de:	f795 f99b 	bl	281418 <_ZdaPv>
  2ec0e2:	2300      	movs	r3, #0
  2ec0e4:	61e3      	str	r3, [r4, #28]
  2ec0e6:	61a3      	str	r3, [r4, #24]
  2ec0e8:	bd10      	pop	{r4, pc}
