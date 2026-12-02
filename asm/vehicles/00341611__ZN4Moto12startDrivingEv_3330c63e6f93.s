/* _ZN4Moto12startDrivingEv
 * Moto::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66651
 * Address: 0x00341611  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66651
 * Status: analysis listing
 */

00341610 <_ZN4Moto12startDrivingEv>:
  341610:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  341612:	1c05      	adds	r5, r0, #0
  341614:	f007 f9a6 	bl	348964 <_ZN7Vehicle12startDrivingEv>
  341618:	f78c fb9e 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  34161c:	4c1a      	ldr	r4, [pc, #104]	(341688 <_ZN4Moto12startDrivingEv+0x78>)
  34161e:	6803      	ldr	r3, [r0, #0]
  341620:	2601      	movs	r6, #1
  341622:	447c      	add	r4, pc
  341624:	4233      	tst	r3, r6
  341626:	d004      	beq.n	341632 <_ZN4Moto12startDrivingEv+0x22>
  341628:	4b18      	ldr	r3, [pc, #96]	(34168c <_ZN4Moto12startDrivingEv+0x7c>)
  34162a:	58e7      	ldr	r7, [r4, r3]
  34162c:	783b      	ldrb	r3, [r7, #0]
  34162e:	2b00      	cmp	r3, #0
  341630:	d000      	beq.n	341634 <_ZN4Moto12startDrivingEv+0x24>
  341632:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  341634:	f7c7 fba8 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  341638:	f7c5 fb8e 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  34163c:	2800      	cmp	r0, #0
  34163e:	d1f8      	bne.n	341632 <_ZN4Moto12startDrivingEv+0x22>
  341640:	4b13      	ldr	r3, [pc, #76]	(341690 <_ZN4Moto12startDrivingEv+0x80>)
  341642:	58e3      	ldr	r3, [r4, r3]
  341644:	681a      	ldr	r2, [r3, #0]
  341646:	1d13      	adds	r3, r2, #4
  341648:	1e51      	subs	r1, r2, #1
  34164a:	418a      	sbcs	r2, r1
  34164c:	4252      	negs	r2, r2
  34164e:	4013      	ands	r3, r2
  341650:	22a0      	movs	r2, #160
  341652:	0092      	lsls	r2, r2, #2
  341654:	58aa      	ldr	r2, [r5, r2]
  341656:	4293      	cmp	r3, r2
  341658:	d1eb      	bne.n	341632 <_ZN4Moto12startDrivingEv+0x22>
  34165a:	703e      	strb	r6, [r7, #0]
  34165c:	f014 fc3e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  341660:	490c      	ldr	r1, [pc, #48]	(341694 <_ZN4Moto12startDrivingEv+0x84>)
  341662:	4a0d      	ldr	r2, [pc, #52]	(341698 <_ZN4Moto12startDrivingEv+0x88>)
  341664:	f013 f938 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  341668:	f014 fc38 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  34166c:	f013 f984 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  341670:	2800      	cmp	r0, #0
  341672:	dd04      	ble.n	34167e <_ZN4Moto12startDrivingEv+0x6e>
  341674:	f014 fc32 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  341678:	2100      	movs	r1, #0
  34167a:	f013 ff41 	bl	355500 <_ZN11MenuManager6popAllEb>
  34167e:	f014 fc2d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  341682:	f013 ff2b 	bl	3554dc <_ZN11MenuManager12showTutorialEv>
  341686:	e7d4      	b.n	341632 <_ZN4Moto12startDrivingEv+0x22>
  341688:	00332562 	.word	0x00332562
  34168c:	00001560 	.word	0x00001560
  341690:	00002844 	.word	0x00002844
  341694:	000030a3 	.word	0x000030a3
  341698:	000030a4 	.word	0x000030a4
