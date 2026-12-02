/* _Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv
 * aTransitionCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70915
 * Address: 0x003477a5  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:aTransitionCallback; source-marker subsystem differs:vehicles
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70915
 * Status: analysis listing
 */

003477a4 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv>:
  3477a4:	b570      	push	{r4, r5, r6, lr}
  3477a6:	4c21      	ldr	r4, [pc, #132]	(34782c <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x88>)
  3477a8:	1c0d      	adds	r5, r1, #0
  3477aa:	4921      	ldr	r1, [pc, #132]	(347830 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x8c>)
  3477ac:	447c      	add	r4, pc
  3477ae:	1c28      	adds	r0, r5, #0
  3477b0:	1861      	adds	r1, r4, r1
  3477b2:	f7ff ff81 	bl	3476b8 <_ZN7Vehicle13isCurrentAnimEPKc>
  3477b6:	2800      	cmp	r0, #0
  3477b8:	d00b      	beq.n	3477d2 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x2e>
  3477ba:	491e      	ldr	r1, [pc, #120]	(347834 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x90>)
  3477bc:	23fe      	movs	r3, #254
  3477be:	1861      	adds	r1, r4, r1
  3477c0:	1c28      	adds	r0, r5, #0
  3477c2:	2200      	movs	r2, #0
  3477c4:	059b      	lsls	r3, r3, #22
  3477c6:	f7ff ffbf 	bl	347748 <_ZN7Vehicle7setAnimEPKcbf>
  3477ca:	1c28      	adds	r0, r5, #0
  3477cc:	f7ff ff9a 	bl	347704 <_ZN7Vehicle20playCurAnimFromStartEv>
  3477d0:	bd70      	pop	{r4, r5, r6, pc}
  3477d2:	4919      	ldr	r1, [pc, #100]	(347838 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x94>)
  3477d4:	1c28      	adds	r0, r5, #0
  3477d6:	1861      	adds	r1, r4, r1
  3477d8:	f7ff ff6e 	bl	3476b8 <_ZN7Vehicle13isCurrentAnimEPKc>
  3477dc:	2800      	cmp	r0, #0
  3477de:	d1ec      	bne.n	3477ba <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x16>
  3477e0:	4916      	ldr	r1, [pc, #88]	(34783c <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x98>)
  3477e2:	1c28      	adds	r0, r5, #0
  3477e4:	1861      	adds	r1, r4, r1
  3477e6:	f7ff ff67 	bl	3476b8 <_ZN7Vehicle13isCurrentAnimEPKc>
  3477ea:	2800      	cmp	r0, #0
  3477ec:	d1e5      	bne.n	3477ba <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x16>
  3477ee:	4914      	ldr	r1, [pc, #80]	(347840 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x9c>)
  3477f0:	1c28      	adds	r0, r5, #0
  3477f2:	1861      	adds	r1, r4, r1
  3477f4:	f7ff ff60 	bl	3476b8 <_ZN7Vehicle13isCurrentAnimEPKc>
  3477f8:	2800      	cmp	r0, #0
  3477fa:	d1de      	bne.n	3477ba <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x16>
  3477fc:	4911      	ldr	r1, [pc, #68]	(347844 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xa0>)
  3477fe:	1c28      	adds	r0, r5, #0
  347800:	1861      	adds	r1, r4, r1
  347802:	f7ff ff59 	bl	3476b8 <_ZN7Vehicle13isCurrentAnimEPKc>
  347806:	2800      	cmp	r0, #0
  347808:	d1d7      	bne.n	3477ba <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x16>
  34780a:	490f      	ldr	r1, [pc, #60]	(347848 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xa4>)
  34780c:	1c28      	adds	r0, r5, #0
  34780e:	1861      	adds	r1, r4, r1
  347810:	f7ff ff52 	bl	3476b8 <_ZN7Vehicle13isCurrentAnimEPKc>
  347814:	2800      	cmp	r0, #0
  347816:	d1d0      	bne.n	3477ba <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x16>
  347818:	490c      	ldr	r1, [pc, #48]	(34784c <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xa8>)
  34781a:	1c28      	adds	r0, r5, #0
  34781c:	1861      	adds	r1, r4, r1
  34781e:	f7ff ff4b 	bl	3476b8 <_ZN7Vehicle13isCurrentAnimEPKc>
  347822:	2800      	cmp	r0, #0
  347824:	d0d1      	beq.n	3477ca <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x26>
  347826:	490a      	ldr	r1, [pc, #40]	(347850 <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0xac>)
  347828:	e7c8      	b.n	3477bc <_Z19aTransitionCallbackPN6glitch5scene19ITimelineControllerEPv+0x18>
  34782a:	46c0      	nop			(mov r8, r8)
  34782c:	0032c3d8 	.word	0x0032c3d8
  347830:	fff4ba38 	.word	0xfff4ba38
  347834:	fff4ed74 	.word	0xfff4ed74
  347838:	fff4ba58 	.word	0xfff4ba58
  34783c:	fff4ed14 	.word	0xfff4ed14
  347840:	fff4ed2c 	.word	0xfff4ed2c
  347844:	fff4ed44 	.word	0xfff4ed44
  347848:	fff4ed5c 	.word	0xfff4ed5c
  34784c:	fff4ed94 	.word	0xfff4ed94
  347850:	fff4ed84 	.word	0xfff4ed84
