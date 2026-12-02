/* _ZN14ScriptCommands10CineFadeIn6updateEi
 * ScriptCommands::CineFadeIn::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70499
 * Address: 0x002f39a9  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70499
 * Status: analysis listing
 */

002f39a8 <_ZN14ScriptCommands10CineFadeIn6updateEi>:
  2f39a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f39aa:	4647      	mov	r7, r8
  2f39ac:	b480      	push	{r7}
  2f39ae:	4c28      	ldr	r4, [pc, #160]	(2f3a50 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xa8>)
  2f39b0:	6903      	ldr	r3, [r0, #16]
  2f39b2:	1c06      	adds	r6, r0, #0
  2f39b4:	447c      	add	r4, pc
  2f39b6:	4688      	mov	r8, r1
  2f39b8:	2b00      	cmp	r3, #0
  2f39ba:	dd36      	ble.n	2f3a2a <_ZN14ScriptCommands10CineFadeIn6updateEi+0x82>
  2f39bc:	4f25      	ldr	r7, [pc, #148]	(2f3a54 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xac>)
  2f39be:	4a26      	ldr	r2, [pc, #152]	(2f3a58 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb0>)
  2f39c0:	59e5      	ldr	r5, [r4, r7]
  2f39c2:	682b      	ldr	r3, [r5, #0]
  2f39c4:	4293      	cmp	r3, r2
  2f39c6:	d034      	beq.n	2f3a32 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x8a>
  2f39c8:	2b00      	cmp	r3, #0
  2f39ca:	dd15      	ble.n	2f39f8 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x50>
  2f39cc:	f78e fd1c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f39d0:	4b22      	ldr	r3, [pc, #136]	(2f3a5c <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb4>)
  2f39d2:	58c0      	ldr	r0, [r0, r3]
  2f39d4:	f7cd fba4 	bl	2c1120 <_ZN15CControlManager4lockEv>
  2f39d8:	682b      	ldr	r3, [r5, #0]
  2f39da:	4642      	mov	r2, r8
  2f39dc:	1a9b      	subs	r3, r3, r2
  2f39de:	4a20      	ldr	r2, [pc, #128]	(2f3a60 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb8>)
  2f39e0:	602b      	str	r3, [r5, #0]
  2f39e2:	0218      	lsls	r0, r3, #8
  2f39e4:	6931      	ldr	r1, [r6, #16]
  2f39e6:	1ac0      	subs	r0, r0, r3
  2f39e8:	58a4      	ldr	r4, [r4, r2]
  2f39ea:	f78a ef08 	blx	27e7fc <_stack+0x1fe7fc>
  2f39ee:	6020      	str	r0, [r4, #0]
  2f39f0:	2000      	movs	r0, #0
  2f39f2:	bc04      	pop	{r2}
  2f39f4:	4690      	mov	r8, r2
  2f39f6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f39f8:	f015 f9c6 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f39fc:	f013 f9ac 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2f3a00:	2800      	cmp	r0, #0
  2f3a02:	d00b      	beq.n	2f3a1c <_ZN14ScriptCommands10CineFadeIn6updateEi+0x74>
  2f3a04:	4b14      	ldr	r3, [pc, #80]	(2f3a58 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb0>)
  2f3a06:	59e2      	ldr	r2, [r4, r7]
  2f3a08:	6013      	str	r3, [r2, #0]
  2f3a0a:	4a15      	ldr	r2, [pc, #84]	(2f3a60 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb8>)
  2f3a0c:	58a2      	ldr	r2, [r4, r2]
  2f3a0e:	6013      	str	r3, [r2, #0]
  2f3a10:	f7da f9a2 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f3a14:	f7da faac 	bl	2cdf70 <_ZN12StoryManager20missionResumeFadeOutEv>
  2f3a18:	2001      	movs	r0, #1
  2f3a1a:	e7ea      	b.n	2f39f2 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x4a>
  2f3a1c:	f78e fcf4 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f3a20:	4b0e      	ldr	r3, [pc, #56]	(2f3a5c <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb4>)
  2f3a22:	58c0      	ldr	r0, [r0, r3]
  2f3a24:	f7cd fb80 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  2f3a28:	e7ec      	b.n	2f3a04 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x5c>
  2f3a2a:	f7ff ff85 	bl	2f3938 <_ZN14ScriptCommands10CineFadeIn4initEv>
  2f3a2e:	2001      	movs	r0, #1
  2f3a30:	e7df      	b.n	2f39f2 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x4a>
  2f3a32:	f78e fce9 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f3a36:	4b09      	ldr	r3, [pc, #36]	(2f3a5c <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb4>)
  2f3a38:	58c0      	ldr	r0, [r0, r3]
  2f3a3a:	f7cd fb71 	bl	2c1120 <_ZN15CControlManager4lockEv>
  2f3a3e:	4b08      	ldr	r3, [pc, #32]	(2f3a60 <_ZN14ScriptCommands10CineFadeIn6updateEi+0xb8>)
  2f3a40:	22ff      	movs	r2, #255
  2f3a42:	2000      	movs	r0, #0
  2f3a44:	58e3      	ldr	r3, [r4, r3]
  2f3a46:	601a      	str	r2, [r3, #0]
  2f3a48:	6933      	ldr	r3, [r6, #16]
  2f3a4a:	602b      	str	r3, [r5, #0]
  2f3a4c:	e7d1      	b.n	2f39f2 <_ZN14ScriptCommands10CineFadeIn6updateEi+0x4a>
  2f3a4e:	46c0      	nop			(mov r8, r8)
  2f3a50:	003801d0 	.word	0x003801d0
  2f3a54:	00000a9c 	.word	0x00000a9c
  2f3a58:	fffffc19 	.word	0xfffffc19
  2f3a5c:	000179e4 	.word	0x000179e4
  2f3a60:	0000103c 	.word	0x0000103c
