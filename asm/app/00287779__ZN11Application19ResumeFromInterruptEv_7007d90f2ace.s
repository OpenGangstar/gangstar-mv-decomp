/* _ZN11Application19ResumeFromInterruptEv
 * Application::ResumeFromInterrupt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70092
 * Address: 0x00287779  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70092
 * Status: analysis listing
 */

00287778 <_ZN11Application19ResumeFromInterruptEv>:
  287778:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28777a:	4c1c      	ldr	r4, [pc, #112]	(2877ec <_ZN11Application19ResumeFromInterruptEv+0x74>)
  28777c:	4b1c      	ldr	r3, [pc, #112]	(2877f0 <_ZN11Application19ResumeFromInterruptEv+0x78>)
  28777e:	1c05      	adds	r5, r0, #0
  287780:	447c      	add	r4, pc
  287782:	58e3      	ldr	r3, [r4, r3]
  287784:	781e      	ldrb	r6, [r3, #0]
  287786:	2e00      	cmp	r6, #0
  287788:	d12e      	bne.n	2877e8 <_ZN11Application19ResumeFromInterruptEv+0x70>
  28778a:	4b1a      	ldr	r3, [pc, #104]	(2877f4 <_ZN11Application19ResumeFromInterruptEv+0x7c>)
  28778c:	481a      	ldr	r0, [pc, #104]	(2877f8 <_ZN11Application19ResumeFromInterruptEv+0x80>)
  28778e:	491b      	ldr	r1, [pc, #108]	(2877fc <_ZN11Application19ResumeFromInterruptEv+0x84>)
  287790:	58e3      	ldr	r3, [r4, r3]
  287792:	2201      	movs	r2, #1
  287794:	1861      	adds	r1, r4, r1
  287796:	701a      	strb	r2, [r3, #0]
  287798:	1820      	adds	r0, r4, r0
  28779a:	f0ec f841 	bl	373820 <appDebugLog>
  28779e:	1c28      	adds	r0, r5, #0
  2877a0:	f7fb fffe 	bl	2837a0 <_ZN11Application10resumeGameEv>
  2877a4:	f7fd fc18 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2877a8:	6903      	ldr	r3, [r0, #16]
  2877aa:	4f15      	ldr	r7, [pc, #84]	(287800 <_ZN11Application19ResumeFromInterruptEv+0x88>)
  2877ac:	2101      	movs	r1, #1
  2877ae:	3b04      	subs	r3, #4
  2877b0:	6818      	ldr	r0, [r3, #0]
  2877b2:	6803      	ldr	r3, [r0, #0]
  2877b4:	6adb      	ldr	r3, [r3, #44]
  2877b6:	4798      	blx	r3
  2877b8:	59e8      	ldr	r0, [r5, r7]
  2877ba:	6803      	ldr	r3, [r0, #0]
  2877bc:	68db      	ldr	r3, [r3, #12]
  2877be:	4798      	blx	r3
  2877c0:	f7fd fc0a 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2877c4:	f7ff ffc0 	bl	287748 <_ZN12StateMachine9pushStateI18GSInterruptLoadingEEPT_v>
  2877c8:	f7fd fc06 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2877cc:	6903      	ldr	r3, [r0, #16]
  2877ce:	4a0d      	ldr	r2, [pc, #52]	(287804 <_ZN11Application19ResumeFromInterruptEv+0x8c>)
  2877d0:	59e9      	ldr	r1, [r5, r7]
  2877d2:	3b04      	subs	r3, #4
  2877d4:	58aa      	ldr	r2, [r5, r2]
  2877d6:	681b      	ldr	r3, [r3, #0]
  2877d8:	6909      	ldr	r1, [r1, #16]
  2877da:	611a      	str	r2, [r3, #16]
  2877dc:	4a0a      	ldr	r2, [pc, #40]	(287808 <_ZN11Application19ResumeFromInterruptEv+0x90>)
  2877de:	6099      	str	r1, [r3, #8]
  2877e0:	58a2      	ldr	r2, [r4, r2]
  2877e2:	7811      	ldrb	r1, [r2, #0]
  2877e4:	7519      	strb	r1, [r3, #20]
  2877e6:	7016      	strb	r6, [r2, #0]
  2877e8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2877ea:	46c0      	nop			(mov r8, r8)
  2877ec:	003ec404 	.word	0x003ec404
  2877f0:	000034f0 	.word	0x000034f0
  2877f4:	00002d0c 	.word	0x00002d0c
  2877f8:	fff43a64 	.word	0xfff43a64
  2877fc:	fff43c98 	.word	0xfff43c98
  287800:	000179bc 	.word	0x000179bc
  287804:	00017a0c 	.word	0x00017a0c
  287808:	00003344 	.word	0x00003344
