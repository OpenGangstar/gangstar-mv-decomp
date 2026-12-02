/* _Z24ResumeStateFromInterruptv
 * ResumeStateFromInterrupt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53544
 * Address: 0x00287281  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:ResumeStateFromInterrupt
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53544
 * Status: analysis listing
 */

00287280 <_Z24ResumeStateFromInterruptv>:
  287280:	b570      	push	{r4, r5, r6, lr}
  287282:	4c29      	ldr	r4, [pc, #164]	(287328 <_Z24ResumeStateFromInterruptv+0xa8>)
  287284:	4b29      	ldr	r3, [pc, #164]	(28732c <_Z24ResumeStateFromInterruptv+0xac>)
  287286:	447c      	add	r4, pc
  287288:	58e3      	ldr	r3, [r4, r3]
  28728a:	781d      	ldrb	r5, [r3, #0]
  28728c:	2d00      	cmp	r5, #0
  28728e:	d000      	beq.n	287292 <_Z24ResumeStateFromInterruptv+0x12>
  287290:	bd70      	pop	{r4, r5, r6, pc}
  287292:	f7fd fe83 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  287296:	f0e8 fa47 	bl	36f728 <_ZN12SoundManager15resumeAllSoundsEv>
  28729a:	f7fd fe7f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  28729e:	2100      	movs	r1, #0
  2872a0:	f0e6 fff4 	bl	36e28c <_ZN12SoundManager11BlockSoundsEb>
  2872a4:	4b22      	ldr	r3, [pc, #136]	(287330 <_Z24ResumeStateFromInterruptv+0xb0>)
  2872a6:	58e6      	ldr	r6, [r4, r3]
  2872a8:	7833      	ldrb	r3, [r6, #0]
  2872aa:	2b00      	cmp	r3, #0
  2872ac:	d116      	bne.n	2872dc <_Z24ResumeStateFromInterruptv+0x5c>
  2872ae:	f7fd fe93 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2872b2:	6903      	ldr	r3, [r0, #16]
  2872b4:	2103      	movs	r1, #3
  2872b6:	3b04      	subs	r3, #4
  2872b8:	6818      	ldr	r0, [r3, #0]
  2872ba:	6803      	ldr	r3, [r0, #0]
  2872bc:	6adb      	ldr	r3, [r3, #44]
  2872be:	4798      	blx	r3
  2872c0:	2800      	cmp	r0, #0
  2872c2:	d11e      	bne.n	287302 <_Z24ResumeStateFromInterruptv+0x82>
  2872c4:	4b1b      	ldr	r3, [pc, #108]	(287334 <_Z24ResumeStateFromInterruptv+0xb4>)
  2872c6:	2201      	movs	r2, #1
  2872c8:	58e3      	ldr	r3, [r4, r3]
  2872ca:	701a      	strb	r2, [r3, #0]
  2872cc:	4b1a      	ldr	r3, [pc, #104]	(287338 <_Z24ResumeStateFromInterruptv+0xb8>)
  2872ce:	58e3      	ldr	r3, [r4, r3]
  2872d0:	781b      	ldrb	r3, [r3, #0]
  2872d2:	2b00      	cmp	r3, #0
  2872d4:	d0dc      	beq.n	287290 <_Z24ResumeStateFromInterruptv+0x10>
  2872d6:	f013 f807 	bl	29a2e8 <_Z9IGP_Startv>
  2872da:	e7d9      	b.n	287290 <_Z24ResumeStateFromInterruptv+0x10>
  2872dc:	f7fb f894 	bl	282408 <_ZN11Application11GetInstanceEv>
  2872e0:	4b16      	ldr	r3, [pc, #88]	(28733c <_Z24ResumeStateFromInterruptv+0xbc>)
  2872e2:	58c0      	ldr	r0, [r0, r3]
  2872e4:	f7ff fc34 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  2872e8:	7035      	strb	r5, [r6, #0]
  2872ea:	f7fd fe57 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2872ee:	2100      	movs	r1, #0
  2872f0:	f0e8 fc0c 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  2872f4:	f7fd fe52 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2872f8:	210d      	movs	r1, #13
  2872fa:	2201      	movs	r2, #1
  2872fc:	f0e7 fb2a 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  287300:	e7e0      	b.n	2872c4 <_Z24ResumeStateFromInterruptv+0x44>
  287302:	f0ce fdeb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  287306:	f0cd fb37 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  28730a:	2801      	cmp	r0, #1
  28730c:	dd04      	ble.n	287318 <_Z24ResumeStateFromInterruptv+0x98>
  28730e:	f0ce fde5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  287312:	2100      	movs	r1, #0
  287314:	f0ce f80c 	bl	355330 <_ZN11MenuManager3popEb>
  287318:	f7fd fe40 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  28731c:	210d      	movs	r1, #13
  28731e:	2201      	movs	r2, #1
  287320:	f0e7 fb18 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  287324:	e7ce      	b.n	2872c4 <_Z24ResumeStateFromInterruptv+0x44>
  287326:	46c0      	nop			(mov r8, r8)
  287328:	003ec8fe 	.word	0x003ec8fe
  28732c:	000034f0 	.word	0x000034f0
  287330:	00002500 	.word	0x00002500
  287334:	00001728 	.word	0x00001728
  287338:	000021fc 	.word	0x000021fc
  28733c:	000179dc 	.word	0x000179dc
