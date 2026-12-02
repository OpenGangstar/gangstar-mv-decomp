/* _ZN12StoryManagerC1Ev
 * StoryManager::StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53402
 * Address: 0x002ce239  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53402
 * Status: analysis listing
 */

002ce238 <_ZN12StoryManagerC1Ev>:
  2ce238:	b570      	push	{r4, r5, r6, lr}
  2ce23a:	4b16      	ldr	r3, [pc, #88]	(2ce294 <_ZN12StoryManagerC1Ev+0x5c>)
  2ce23c:	2201      	movs	r2, #1
  2ce23e:	4d16      	ldr	r5, [pc, #88]	(2ce298 <_ZN12StoryManagerC1Ev+0x60>)
  2ce240:	6002      	str	r2, [r0, #0]
  2ce242:	2130      	movs	r1, #48
  2ce244:	2200      	movs	r2, #0
  2ce246:	5442      	strb	r2, [r0, r1]
  2ce248:	447b      	add	r3, pc
  2ce24a:	60c2      	str	r2, [r0, #12]
  2ce24c:	6102      	str	r2, [r0, #16]
  2ce24e:	6142      	str	r2, [r0, #20]
  2ce250:	6182      	str	r2, [r0, #24]
  2ce252:	61c2      	str	r2, [r0, #28]
  2ce254:	6202      	str	r2, [r0, #32]
  2ce256:	6242      	str	r2, [r0, #36]
  2ce258:	6282      	str	r2, [r0, #40]
  2ce25a:	62c2      	str	r2, [r0, #44]
  2ce25c:	2201      	movs	r2, #1
  2ce25e:	195d      	adds	r5, r3, r5
  2ce260:	4252      	negs	r2, r2
  2ce262:	1c04      	adds	r4, r0, #0
  2ce264:	1c29      	adds	r1, r5, #0
  2ce266:	6342      	str	r2, [r0, #52]
  2ce268:	2229      	movs	r2, #41
  2ce26a:	2301      	movs	r3, #1
  2ce26c:	20b0      	movs	r0, #176
  2ce26e:	f7b3 f957 	bl	281520 <_Z11CustomAllocjPKcii>
  2ce272:	1c06      	adds	r6, r0, #0
  2ce274:	f017 fae8 	bl	2e5848 <_ZN7MissionC1Ev>
  2ce278:	1c29      	adds	r1, r5, #0
  2ce27a:	6066      	str	r6, [r4, #4]
  2ce27c:	222a      	movs	r2, #42
  2ce27e:	2301      	movs	r3, #1
  2ce280:	2024      	movs	r0, #36
  2ce282:	f7b3 f94d 	bl	281520 <_Z11CustomAllocjPKcii>
  2ce286:	1c05      	adds	r5, r0, #0
  2ce288:	f019 fbc8 	bl	2e7a1c <_ZN4RaceC1Ev>
  2ce28c:	60a5      	str	r5, [r4, #8]
  2ce28e:	1c20      	adds	r0, r4, #0
  2ce290:	bd70      	pop	{r4, r5, r6, pc}
  2ce292:	46c0      	nop			(mov r8, r8)
  2ce294:	003a593c 	.word	0x003a593c
  2ce298:	fff47388 	.word	0xfff47388
