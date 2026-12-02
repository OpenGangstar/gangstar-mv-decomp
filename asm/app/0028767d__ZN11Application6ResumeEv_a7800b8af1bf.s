/* _ZN11Application6ResumeEv
 * Application::Resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71187
 * Address: 0x0028767d  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71187
 * Status: analysis listing
 */

0028767c <_ZN11Application6ResumeEv>:
  28767c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28767e:	4c2a      	ldr	r4, [pc, #168]	(287728 <_ZN11Application6ResumeEv+0xac>)
  287680:	4b2a      	ldr	r3, [pc, #168]	(28772c <_ZN11Application6ResumeEv+0xb0>)
  287682:	1c05      	adds	r5, r0, #0
  287684:	447c      	add	r4, pc
  287686:	58e6      	ldr	r6, [r4, r3]
  287688:	6832      	ldr	r2, [r6, #0]
  28768a:	2a00      	cmp	r2, #0
  28768c:	d010      	beq.n	2876b0 <_ZN11Application6ResumeEv+0x34>
  28768e:	23b1      	movs	r3, #177
  287690:	00db      	lsls	r3, r3, #3
  287692:	58d3      	ldr	r3, [r2, r3]
  287694:	07da      	lsls	r2, r3, #31
  287696:	d40b      	bmi.n	2876b0 <_ZN11Application6ResumeEv+0x34>
  287698:	4f25      	ldr	r7, [pc, #148]	(287730 <_ZN11Application6ResumeEv+0xb4>)
  28769a:	59e3      	ldr	r3, [r4, r7]
  28769c:	6818      	ldr	r0, [r3, #0]
  28769e:	f02e f859 	bl	2b5754 <_ZNK11CHudManager8isLockedEv>
  2876a2:	2800      	cmp	r0, #0
  2876a4:	d105      	bne.n	2876b2 <_ZN11Application6ResumeEv+0x36>
  2876a6:	6830      	ldr	r0, [r6, #0]
  2876a8:	6803      	ldr	r3, [r0, #0]
  2876aa:	6a1b      	ldr	r3, [r3, #32]
  2876ac:	4798      	blx	r3
  2876ae:	e000      	b.n	2876b2 <_ZN11Application6ResumeEv+0x36>
  2876b0:	4f1f      	ldr	r7, [pc, #124]	(287730 <_ZN11Application6ResumeEv+0xb4>)
  2876b2:	4b20      	ldr	r3, [pc, #128]	(287734 <_ZN11Application6ResumeEv+0xb8>)
  2876b4:	4e20      	ldr	r6, [pc, #128]	(287738 <_ZN11Application6ResumeEv+0xbc>)
  2876b6:	58eb      	ldr	r3, [r5, r3]
  2876b8:	6a18      	ldr	r0, [r3, #32]
  2876ba:	6803      	ldr	r3, [r0, #0]
  2876bc:	68db      	ldr	r3, [r3, #12]
  2876be:	4798      	blx	r3
  2876c0:	4b1e      	ldr	r3, [pc, #120]	(28773c <_ZN11Application6ResumeEv+0xc0>)
  2876c2:	50e8      	str	r0, [r5, r3]
  2876c4:	3b24      	subs	r3, #36
  2876c6:	58e8      	ldr	r0, [r5, r3]
  2876c8:	f0df fdb8 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  2876cc:	59a8      	ldr	r0, [r5, r6]
  2876ce:	6803      	ldr	r3, [r0, #0]
  2876d0:	69db      	ldr	r3, [r3, #28]
  2876d2:	4798      	blx	r3
  2876d4:	59e3      	ldr	r3, [r4, r7]
  2876d6:	681f      	ldr	r7, [r3, #0]
  2876d8:	1c38      	adds	r0, r7, #0
  2876da:	f02e f87d 	bl	2b57d8 <_ZN11CHudManager16isMinimapVisibleEv>
  2876de:	2800      	cmp	r0, #0
  2876e0:	d10b      	bne.n	2876fa <_ZN11Application6ResumeEv+0x7e>
  2876e2:	f0ce fbfb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2876e6:	f0cd f94d 	bl	354984 <_ZNK11MenuManager12isInGameMenuEv>
  2876ea:	2800      	cmp	r0, #0
  2876ec:	d113      	bne.n	287716 <_ZN11Application6ResumeEv+0x9a>
  2876ee:	4b14      	ldr	r3, [pc, #80]	(287740 <_ZN11Application6ResumeEv+0xc4>)
  2876f0:	58e3      	ldr	r3, [r4, r3]
  2876f2:	781b      	ldrb	r3, [r3, #0]
  2876f4:	2b00      	cmp	r3, #0
  2876f6:	d109      	bne.n	28770c <_ZN11Application6ResumeEv+0x90>
  2876f8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2876fa:	1c38      	adds	r0, r7, #0
  2876fc:	f02e f82a 	bl	2b5754 <_ZNK11CHudManager8isLockedEv>
  287700:	2800      	cmp	r0, #0
  287702:	d1ee      	bne.n	2876e2 <_ZN11Application6ResumeEv+0x66>
  287704:	59a8      	ldr	r0, [r5, r6]
  287706:	f7ff fa23 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  28770a:	e7f5      	b.n	2876f8 <_ZN11Application6ResumeEv+0x7c>
  28770c:	f7fd fc64 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287710:	f7ff ff9c 	bl	28764c <_ZN12StateMachine11switchStateI10GSMainMenuEEPT_v>
  287714:	e7f0      	b.n	2876f8 <_ZN11Application6ResumeEv+0x7c>
  287716:	f0ce fbe1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  28771a:	490a      	ldr	r1, [pc, #40]	(287744 <_ZN11Application6ResumeEv+0xc8>)
  28771c:	2200      	movs	r2, #0
  28771e:	2301      	movs	r3, #1
  287720:	1861      	adds	r1, r4, r1
  287722:	f0cd fe4f 	bl	3553c4 <_ZN11MenuManager5popToEPKcbb>
  287726:	e7e7      	b.n	2876f8 <_ZN11Application6ResumeEv+0x7c>
  287728:	003ec500 	.word	0x003ec500
  28772c:	00002844 	.word	0x00002844
  287730:	000034a4 	.word	0x000034a4
  287734:	000179bc 	.word	0x000179bc
  287738:	000179dc 	.word	0x000179dc
  28773c:	000179f4 	.word	0x000179f4
  287740:	00003344 	.word	0x00003344
  287744:	fff43c94 	.word	0xfff43c94
