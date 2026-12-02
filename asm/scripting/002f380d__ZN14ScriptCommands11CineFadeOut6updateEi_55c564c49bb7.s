/* _ZN14ScriptCommands11CineFadeOut6updateEi
 * ScriptCommands::CineFadeOut::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65490
 * Address: 0x002f380d  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65490
 * Status: analysis listing
 */

002f380c <_ZN14ScriptCommands11CineFadeOut6updateEi>:
  2f380c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f380e:	4657      	mov	r7, sl
  2f3810:	464e      	mov	r6, r9
  2f3812:	4645      	mov	r5, r8
  2f3814:	b4e0      	push	{r5, r6, r7}
  2f3816:	4c30      	ldr	r4, [pc, #192]	(2f38d8 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xcc>)
  2f3818:	6903      	ldr	r3, [r0, #16]
  2f381a:	1c06      	adds	r6, r0, #0
  2f381c:	447c      	add	r4, pc
  2f381e:	4689      	mov	r9, r1
  2f3820:	2b00      	cmp	r3, #0
  2f3822:	dd47      	ble.n	2f38b4 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xa8>
  2f3824:	4a2d      	ldr	r2, [pc, #180]	(2f38dc <_ZN14ScriptCommands11CineFadeOut6updateEi+0xd0>)
  2f3826:	4b2e      	ldr	r3, [pc, #184]	(2f38e0 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xd4>)
  2f3828:	58a7      	ldr	r7, [r4, r2]
  2f382a:	4690      	mov	r8, r2
  2f382c:	683a      	ldr	r2, [r7, #0]
  2f382e:	429a      	cmp	r2, r3
  2f3830:	d044      	beq.n	2f38bc <_ZN14ScriptCommands11CineFadeOut6updateEi+0xb0>
  2f3832:	4b2c      	ldr	r3, [pc, #176]	(2f38e4 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xd8>)
  2f3834:	58e5      	ldr	r5, [r4, r3]
  2f3836:	469a      	mov	sl, r3
  2f3838:	682b      	ldr	r3, [r5, #0]
  2f383a:	2b00      	cmp	r3, #0
  2f383c:	dd16      	ble.n	2f386c <_ZN14ScriptCommands11CineFadeOut6updateEi+0x60>
  2f383e:	f78e fde3 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f3842:	4b29      	ldr	r3, [pc, #164]	(2f38e8 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xdc>)
  2f3844:	58c0      	ldr	r0, [r0, r3]
  2f3846:	f7cd fc6b 	bl	2c1120 <_ZN15CControlManager4lockEv>
  2f384a:	682b      	ldr	r3, [r5, #0]
  2f384c:	464a      	mov	r2, r9
  2f384e:	1a9b      	subs	r3, r3, r2
  2f3850:	602b      	str	r3, [r5, #0]
  2f3852:	0218      	lsls	r0, r3, #8
  2f3854:	6931      	ldr	r1, [r6, #16]
  2f3856:	1a18      	subs	r0, r3, r0
  2f3858:	f78a efd0 	blx	27e7fc <_stack+0x1fe7fc>
  2f385c:	30ff      	adds	r0, #255
  2f385e:	6038      	str	r0, [r7, #0]
  2f3860:	2000      	movs	r0, #0
  2f3862:	bc1c      	pop	{r2, r3, r4}
  2f3864:	4690      	mov	r8, r2
  2f3866:	4699      	mov	r9, r3
  2f3868:	46a2      	mov	sl, r4
  2f386a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f386c:	f015 fa8c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3870:	f013 fa72 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2f3874:	2800      	cmp	r0, #0
  2f3876:	d10f      	bne.n	2f3898 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x8c>
  2f3878:	4b1c      	ldr	r3, [pc, #112]	(2f38ec <_ZN14ScriptCommands11CineFadeOut6updateEi+0xe0>)
  2f387a:	58e3      	ldr	r3, [r4, r3]
  2f387c:	781b      	ldrb	r3, [r3, #0]
  2f387e:	2b00      	cmp	r3, #0
  2f3880:	d10a      	bne.n	2f3898 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x8c>
  2f3882:	f78e fdc1 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f3886:	4b18      	ldr	r3, [pc, #96]	(2f38e8 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xdc>)
  2f3888:	58c0      	ldr	r0, [r0, r3]
  2f388a:	f7cd fc4d 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  2f388e:	4b18      	ldr	r3, [pc, #96]	(2f38f0 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xe4>)
  2f3890:	58e3      	ldr	r3, [r4, r3]
  2f3892:	6818      	ldr	r0, [r3, #0]
  2f3894:	f7c1 ff1a 	bl	2b56cc <_ZN11CHudManager4showEv>
  2f3898:	4642      	mov	r2, r8
  2f389a:	58a3      	ldr	r3, [r4, r2]
  2f389c:	22ff      	movs	r2, #255
  2f389e:	601a      	str	r2, [r3, #0]
  2f38a0:	4652      	mov	r2, sl
  2f38a2:	58a3      	ldr	r3, [r4, r2]
  2f38a4:	4a0e      	ldr	r2, [pc, #56]	(2f38e0 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xd4>)
  2f38a6:	601a      	str	r2, [r3, #0]
  2f38a8:	f7da fa56 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f38ac:	f7da fb68 	bl	2cdf80 <_ZN12StoryManager18missionSkipFadeOutEv>
  2f38b0:	2001      	movs	r0, #1
  2f38b2:	e7d6      	b.n	2f3862 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x56>
  2f38b4:	f7ff ff80 	bl	2f37b8 <_ZN14ScriptCommands11CineFadeOut4initEv>
  2f38b8:	2001      	movs	r0, #1
  2f38ba:	e7d2      	b.n	2f3862 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x56>
  2f38bc:	f78e fda4 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f38c0:	4b09      	ldr	r3, [pc, #36]	(2f38e8 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xdc>)
  2f38c2:	58c0      	ldr	r0, [r0, r3]
  2f38c4:	f7cd fc2c 	bl	2c1120 <_ZN15CControlManager4lockEv>
  2f38c8:	2300      	movs	r3, #0
  2f38ca:	603b      	str	r3, [r7, #0]
  2f38cc:	4b05      	ldr	r3, [pc, #20]	(2f38e4 <_ZN14ScriptCommands11CineFadeOut6updateEi+0xd8>)
  2f38ce:	6932      	ldr	r2, [r6, #16]
  2f38d0:	2000      	movs	r0, #0
  2f38d2:	58e3      	ldr	r3, [r4, r3]
  2f38d4:	601a      	str	r2, [r3, #0]
  2f38d6:	e7c4      	b.n	2f3862 <_ZN14ScriptCommands11CineFadeOut6updateEi+0x56>
  2f38d8:	00380368 	.word	0x00380368
  2f38dc:	0000103c 	.word	0x0000103c
  2f38e0:	fffffc19 	.word	0xfffffc19
  2f38e4:	00000a9c 	.word	0x00000a9c
  2f38e8:	000179e4 	.word	0x000179e4
  2f38ec:	00003344 	.word	0x00003344
  2f38f0:	000034a4 	.word	0x000034a4
