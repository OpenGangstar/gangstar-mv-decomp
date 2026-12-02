/* _ZN12StoryManagerC2Ev
 * StoryManager::StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49094
 * Address: 0x002ce2d5  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49094
 * Status: analysis listing
 */

002ce2d4 <_ZN12StoryManagerC2Ev>:
  2ce2d4:	b570      	push	{r4, r5, r6, lr}
  2ce2d6:	4b16      	ldr	r3, [pc, #88]	(2ce330 <_ZN12StoryManagerC2Ev+0x5c>)
  2ce2d8:	2201      	movs	r2, #1
  2ce2da:	4d16      	ldr	r5, [pc, #88]	(2ce334 <_ZN12StoryManagerC2Ev+0x60>)
  2ce2dc:	6002      	str	r2, [r0, #0]
  2ce2de:	2130      	movs	r1, #48
  2ce2e0:	2200      	movs	r2, #0
  2ce2e2:	5442      	strb	r2, [r0, r1]
  2ce2e4:	447b      	add	r3, pc
  2ce2e6:	60c2      	str	r2, [r0, #12]
  2ce2e8:	6102      	str	r2, [r0, #16]
  2ce2ea:	6142      	str	r2, [r0, #20]
  2ce2ec:	6182      	str	r2, [r0, #24]
  2ce2ee:	61c2      	str	r2, [r0, #28]
  2ce2f0:	6202      	str	r2, [r0, #32]
  2ce2f2:	6242      	str	r2, [r0, #36]
  2ce2f4:	6282      	str	r2, [r0, #40]
  2ce2f6:	62c2      	str	r2, [r0, #44]
  2ce2f8:	2201      	movs	r2, #1
  2ce2fa:	195d      	adds	r5, r3, r5
  2ce2fc:	4252      	negs	r2, r2
  2ce2fe:	1c04      	adds	r4, r0, #0
  2ce300:	1c29      	adds	r1, r5, #0
  2ce302:	6342      	str	r2, [r0, #52]
  2ce304:	2229      	movs	r2, #41
  2ce306:	2301      	movs	r3, #1
  2ce308:	20b0      	movs	r0, #176
  2ce30a:	f7b3 f909 	bl	281520 <_Z11CustomAllocjPKcii>
  2ce30e:	1c06      	adds	r6, r0, #0
  2ce310:	f017 fa9a 	bl	2e5848 <_ZN7MissionC1Ev>
  2ce314:	1c29      	adds	r1, r5, #0
  2ce316:	6066      	str	r6, [r4, #4]
  2ce318:	222a      	movs	r2, #42
  2ce31a:	2301      	movs	r3, #1
  2ce31c:	2024      	movs	r0, #36
  2ce31e:	f7b3 f8ff 	bl	281520 <_Z11CustomAllocjPKcii>
  2ce322:	1c05      	adds	r5, r0, #0
  2ce324:	f019 fb7a 	bl	2e7a1c <_ZN4RaceC1Ev>
  2ce328:	60a5      	str	r5, [r4, #8]
  2ce32a:	1c20      	adds	r0, r4, #0
  2ce32c:	bd70      	pop	{r4, r5, r6, pc}
  2ce32e:	46c0      	nop			(mov r8, r8)
  2ce330:	003a58a0 	.word	0x003a58a0
  2ce334:	fff47388 	.word	0xfff47388
