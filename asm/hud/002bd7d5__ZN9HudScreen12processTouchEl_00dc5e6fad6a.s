/* _ZN9HudScreen12processTouchEl
 * HudScreen::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52183
 * Address: 0x002bd7d5  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52183
 * Status: analysis listing
 */

002bd7d4 <_ZN9HudScreen12processTouchEl>:
  2bd7d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bd7d6:	4647      	mov	r7, r8
  2bd7d8:	b480      	push	{r7}
  2bd7da:	2358      	movs	r3, #88
  2bd7dc:	4d43      	ldr	r5, [pc, #268]	(2bd8ec <_ZN9HudScreen12processTouchEl+0x118>)
  2bd7de:	5cc3      	ldrb	r3, [r0, r3]
  2bd7e0:	b082      	sub	sp, #8
  2bd7e2:	447d      	add	r5, pc
  2bd7e4:	1c04      	adds	r4, r0, #0
  2bd7e6:	1c0f      	adds	r7, r1, #0
  2bd7e8:	2b00      	cmp	r3, #0
  2bd7ea:	d109      	bne.n	2bd800 <_ZN9HudScreen12processTouchEl+0x2c>
  2bd7ec:	f04b facc 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2bd7f0:	f049 fab2 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2bd7f4:	2359      	movs	r3, #89
  2bd7f6:	54e0      	strb	r0, [r4, r3]
  2bd7f8:	b002      	add	sp, #8
  2bd7fa:	bc04      	pop	{r2}
  2bd7fc:	4690      	mov	r8, r2
  2bd7fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bd800:	f093 fb34 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bd804:	6843      	ldr	r3, [r0, #4]
  2bd806:	2b04      	cmp	r3, #4
  2bd808:	d0f0      	beq.n	2bd7ec <_ZN9HudScreen12processTouchEl+0x18>
  2bd80a:	f098 fb67 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bd80e:	f097 f8bb 	bl	354988 <_ZNK11MenuManager15consumedCursorsEv>
  2bd812:	2800      	cmp	r0, #0
  2bd814:	d1ea      	bne.n	2bd7ec <_ZN9HudScreen12processTouchEl+0x18>
  2bd816:	f04b fab7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2bd81a:	f049 fa9d 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2bd81e:	2800      	cmp	r0, #0
  2bd820:	d1e4      	bne.n	2bd7ec <_ZN9HudScreen12processTouchEl+0x18>
  2bd822:	4b33      	ldr	r3, [pc, #204]	(2bd8f0 <_ZN9HudScreen12processTouchEl+0x11c>)
  2bd824:	58eb      	ldr	r3, [r5, r3]
  2bd826:	681e      	ldr	r6, [r3, #0]
  2bd828:	f7c4 fdee 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bd82c:	4b31      	ldr	r3, [pc, #196]	(2bd8f4 <_ZN9HudScreen12processTouchEl+0x120>)
  2bd82e:	58c3      	ldr	r3, [r0, r3]
  2bd830:	6a18      	ldr	r0, [r3, #32]
  2bd832:	6803      	ldr	r3, [r0, #0]
  2bd834:	68db      	ldr	r3, [r3, #12]
  2bd836:	4798      	blx	r3
  2bd838:	6de3      	ldr	r3, [r4, #92]
  2bd83a:	2b00      	cmp	r3, #0
  2bd83c:	d100      	bne.n	2bd840 <_ZN9HudScreen12processTouchEl+0x6c>
  2bd83e:	65e0      	str	r0, [r4, #92]
  2bd840:	1c7a      	adds	r2, r7, #1
  2bd842:	d029      	beq.n	2bd898 <_ZN9HudScreen12processTouchEl+0xc4>
  2bd844:	6833      	ldr	r3, [r6, #0]
  2bd846:	4668      	mov	r0, sp
  2bd848:	1c31      	adds	r1, r6, #0
  2bd84a:	6cdb      	ldr	r3, [r3, #76]
  2bd84c:	1c3a      	adds	r2, r7, #0
  2bd84e:	4798      	blx	r3
  2bd850:	4b29      	ldr	r3, [pc, #164]	(2bd8f8 <_ZN9HudScreen12processTouchEl+0x124>)
  2bd852:	466a      	mov	r2, sp
  2bd854:	8890      	ldrh	r0, [r2, #4]
  2bd856:	58eb      	ldr	r3, [r5, r3]
  2bd858:	88d1      	ldrh	r1, [r2, #6]
  2bd85a:	225a      	movs	r2, #90
  2bd85c:	3308      	adds	r3, #8
  2bd85e:	9300      	str	r3, [sp, #0]
  2bd860:	5ca3      	ldrb	r3, [r4, r2]
  2bd862:	2b00      	cmp	r3, #0
  2bd864:	d029      	beq.n	2bd8ba <_ZN9HudScreen12processTouchEl+0xe6>
  2bd866:	6ee3      	ldr	r3, [r4, #108]
  2bd868:	0405      	lsls	r5, r0, #16
  2bd86a:	142d      	asrs	r5, r5, #16
  2bd86c:	195b      	adds	r3, r3, r5
  2bd86e:	66e3      	str	r3, [r4, #108]
  2bd870:	040b      	lsls	r3, r1, #16
  2bd872:	141b      	asrs	r3, r3, #16
  2bd874:	4698      	mov	r8, r3
  2bd876:	6f23      	ldr	r3, [r4, #112]
  2bd878:	4443      	add	r3, r8
  2bd87a:	6723      	str	r3, [r4, #112]
  2bd87c:	f093 faf6 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bd880:	2100      	movs	r1, #0
  2bd882:	f092 fd13 	bl	3502ac <_ZNK13CameraManager14isActiveCameraEi>
  2bd886:	2800      	cmp	r0, #0
  2bd888:	d126      	bne.n	2bd8d8 <_ZN9HudScreen12processTouchEl+0x104>
  2bd88a:	f093 faef 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bd88e:	2101      	movs	r1, #1
  2bd890:	f092 fd0c 	bl	3502ac <_ZNK13CameraManager14isActiveCameraEi>
  2bd894:	2800      	cmp	r0, #0
  2bd896:	d116      	bne.n	2bd8c6 <_ZN9HudScreen12processTouchEl+0xf2>
  2bd898:	6833      	ldr	r3, [r6, #0]
  2bd89a:	1c30      	adds	r0, r6, #0
  2bd89c:	1c39      	adds	r1, r7, #0
  2bd89e:	6c1b      	ldr	r3, [r3, #64]
  2bd8a0:	4798      	blx	r3
  2bd8a2:	2800      	cmp	r0, #0
  2bd8a4:	d005      	beq.n	2bd8b2 <_ZN9HudScreen12processTouchEl+0xde>
  2bd8a6:	2204      	movs	r2, #4
  2bd8a8:	5e83      	ldrsh	r3, [r0, r2]
  2bd8aa:	6663      	str	r3, [r4, #100]
  2bd8ac:	2206      	movs	r2, #6
  2bd8ae:	5e83      	ldrsh	r3, [r0, r2]
  2bd8b0:	66a3      	str	r3, [r4, #104]
  2bd8b2:	2201      	movs	r2, #1
  2bd8b4:	2359      	movs	r3, #89
  2bd8b6:	54e2      	strb	r2, [r4, r3]
  2bd8b8:	e79e      	b.n	2bd7f8 <_ZN9HudScreen12processTouchEl+0x24>
  2bd8ba:	2501      	movs	r5, #1
  2bd8bc:	66e3      	str	r3, [r4, #108]
  2bd8be:	6723      	str	r3, [r4, #112]
  2bd8c0:	54a5      	strb	r5, [r4, r2]
  2bd8c2:	2300      	movs	r3, #0
  2bd8c4:	e7d0      	b.n	2bd868 <_ZN9HudScreen12processTouchEl+0x94>
  2bd8c6:	f093 fad1 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bd8ca:	6880      	ldr	r0, [r0, #8]
  2bd8cc:	1c29      	adds	r1, r5, #0
  2bd8ce:	4642      	mov	r2, r8
  2bd8d0:	6803      	ldr	r3, [r0, #0]
  2bd8d2:	699b      	ldr	r3, [r3, #24]
  2bd8d4:	4798      	blx	r3
  2bd8d6:	e7df      	b.n	2bd898 <_ZN9HudScreen12processTouchEl+0xc4>
  2bd8d8:	f093 fac8 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bd8dc:	6880      	ldr	r0, [r0, #8]
  2bd8de:	1c29      	adds	r1, r5, #0
  2bd8e0:	4642      	mov	r2, r8
  2bd8e2:	6803      	ldr	r3, [r0, #0]
  2bd8e4:	699b      	ldr	r3, [r3, #24]
  2bd8e6:	4798      	blx	r3
  2bd8e8:	e7cf      	b.n	2bd88a <_ZN9HudScreen12processTouchEl+0xb6>
  2bd8ea:	46c0      	nop			(mov r8, r8)
  2bd8ec:	003b63a2 	.word	0x003b63a2
  2bd8f0:	00000554 	.word	0x00000554
  2bd8f4:	000179bc 	.word	0x000179bc
  2bd8f8:	00001940 	.word	0x00001940
