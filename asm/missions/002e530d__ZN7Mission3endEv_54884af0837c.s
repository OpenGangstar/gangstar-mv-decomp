/* _ZN7Mission3endEv
 * Mission::end()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55014
 * Address: 0x002e530d  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55014
 * Status: analysis listing
 */

002e530c <_ZN7Mission3endEv>:
  2e530c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e530e:	4e34      	ldr	r6, [pc, #208]	(2e53e0 <_ZN7Mission3endEv+0xd4>)
  2e5310:	6843      	ldr	r3, [r0, #4]
  2e5312:	1c04      	adds	r4, r0, #0
  2e5314:	447e      	add	r6, pc
  2e5316:	2000      	movs	r0, #0
  2e5318:	2b00      	cmp	r3, #0
  2e531a:	db60      	blt.n	2e53de <_ZN7Mission3endEv+0xd2>
  2e531c:	1c20      	adds	r0, r4, #0
  2e531e:	f7ff fcff 	bl	2e4d20 <_ZN7Mission15clearConditionsEv>
  2e5322:	4b30      	ldr	r3, [pc, #192]	(2e53e4 <_ZN7Mission3endEv+0xd8>)
  2e5324:	6862      	ldr	r2, [r4, #4]
  2e5326:	1c20      	adds	r0, r4, #0
  2e5328:	60a3      	str	r3, [r4, #8]
  2e532a:	60e3      	str	r3, [r4, #12]
  2e532c:	6d23      	ldr	r3, [r4, #80]
  2e532e:	0092      	lsls	r2, r2, #2
  2e5330:	58d3      	ldr	r3, [r2, r3]
  2e5332:	6899      	ldr	r1, [r3, #8]
  2e5334:	f7ff fca6 	bl	2e4c84 <_ZN7Mission14setTextToPrintEi>
  2e5338:	4b2b      	ldr	r3, [pc, #172]	(2e53e8 <_ZN7Mission3endEv+0xdc>)
  2e533a:	6961      	ldr	r1, [r4, #20]
  2e533c:	58f3      	ldr	r3, [r6, r3]
  2e533e:	681a      	ldr	r2, [r3, #0]
  2e5340:	23c4      	movs	r3, #196
  2e5342:	58d0      	ldr	r0, [r2, r3]
  2e5344:	68e2      	ldr	r2, [r4, #12]
  2e5346:	2309      	movs	r3, #9
  2e5348:	f7d6 f874 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2e534c:	4b27      	ldr	r3, [pc, #156]	(2e53ec <_ZN7Mission3endEv+0xe0>)
  2e534e:	6862      	ldr	r2, [r4, #4]
  2e5350:	58f5      	ldr	r5, [r6, r3]
  2e5352:	6d23      	ldr	r3, [r4, #80]
  2e5354:	0092      	lsls	r2, r2, #2
  2e5356:	6828      	ldr	r0, [r5, #0]
  2e5358:	58d3      	ldr	r3, [r2, r3]
  2e535a:	68e2      	ldr	r2, [r4, #12]
  2e535c:	6819      	ldr	r1, [r3, #0]
  2e535e:	f043 f813 	bl	328388 <_ZN6Player7addCashEii>
  2e5362:	4b23      	ldr	r3, [pc, #140]	(2e53f0 <_ZN7Mission3endEv+0xe4>)
  2e5364:	6862      	ldr	r2, [r4, #4]
  2e5366:	58f3      	ldr	r3, [r6, r3]
  2e5368:	0092      	lsls	r2, r2, #2
  2e536a:	2600      	movs	r6, #0
  2e536c:	681f      	ldr	r7, [r3, #0]
  2e536e:	6d23      	ldr	r3, [r4, #80]
  2e5370:	1c38      	adds	r0, r7, #0
  2e5372:	58d3      	ldr	r3, [r2, r3]
  2e5374:	6819      	ldr	r1, [r3, #0]
  2e5376:	f7e8 f905 	bl	2cd584 <_ZN18AchievementManager17recordMissionCashEi>
  2e537a:	6828      	ldr	r0, [r5, #0]
  2e537c:	f042 fe90 	bl	3280a0 <_ZN6Player17clearPhotoTargetsEv>
  2e5380:	2305      	movs	r3, #5
  2e5382:	61e3      	str	r3, [r4, #28]
  2e5384:	2320      	movs	r3, #32
  2e5386:	54e6      	strb	r6, [r4, r3]
  2e5388:	f79f fe08 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2e538c:	2201      	movs	r2, #1
  2e538e:	1c05      	adds	r5, r0, #0
  2e5390:	4252      	negs	r2, r2
  2e5392:	2111      	movs	r1, #17
  2e5394:	2300      	movs	r3, #0
  2e5396:	f08a f95b 	bl	36f650 <_ZN12SoundManager4stopEiif>
  2e539a:	1c28      	adds	r0, r5, #0
  2e539c:	f089 f87a 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  2e53a0:	2388      	movs	r3, #136
  2e53a2:	50e0      	str	r0, [r4, r3]
  2e53a4:	2100      	movs	r1, #0
  2e53a6:	1c28      	adds	r0, r5, #0
  2e53a8:	f089 fb86 	bl	36eab8 <_ZN12SoundManager16setJustSfxVolumeEf>
  2e53ac:	210f      	movs	r1, #15
  2e53ae:	2200      	movs	r2, #0
  2e53b0:	1c28      	adds	r0, r5, #0
  2e53b2:	f08b fa25 	bl	370800 <_ZN12SoundManager17playPriorityAudioEib>
  2e53b6:	1c38      	adds	r0, r7, #0
  2e53b8:	f7e8 f842 	bl	2cd440 <_ZN18AchievementManager18recordMissionEndedEv>
  2e53bc:	f7a3 f92e 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2e53c0:	f7e4 fd72 	bl	2c9ea8 <_ZN18WantedLevelManager16resetWantedLevelEv>
  2e53c4:	2380      	movs	r3, #128
  2e53c6:	6862      	ldr	r2, [r4, #4]
  2e53c8:	50e6      	str	r6, [r4, r3]
  2e53ca:	6d23      	ldr	r3, [r4, #80]
  2e53cc:	0092      	lsls	r2, r2, #2
  2e53ce:	1c20      	adds	r0, r4, #0
  2e53d0:	58d3      	ldr	r3, [r2, r3]
  2e53d2:	6859      	ldr	r1, [r3, #4]
  2e53d4:	69da      	ldr	r2, [r3, #28]
  2e53d6:	699b      	ldr	r3, [r3, #24]
  2e53d8:	f7ff ff60 	bl	2e529c <_ZN7Mission23setMissionInMissionMaskEiii>
  2e53dc:	2001      	movs	r0, #1
  2e53de:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e53e0:	0038e870 	.word	0x0038e870
  2e53e4:	00000bb8 	.word	0x00000bb8
  2e53e8:	000034a4 	.word	0x000034a4
  2e53ec:	00002844 	.word	0x00002844
  2e53f0:	00000950 	.word	0x00000950
