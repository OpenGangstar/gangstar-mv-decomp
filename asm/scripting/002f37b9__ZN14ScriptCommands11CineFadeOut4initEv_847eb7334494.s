/* _ZN14ScriptCommands11CineFadeOut4initEv
 * ScriptCommands::CineFadeOut::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51091
 * Address: 0x002f37b9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51091
 * Status: analysis listing
 */

002f37b8 <_ZN14ScriptCommands11CineFadeOut4initEv>:
  2f37b8:	b510      	push	{r4, lr}
  2f37ba:	4c0d      	ldr	r4, [pc, #52]	(2f37f0 <_ZN14ScriptCommands11CineFadeOut4initEv+0x38>)
  2f37bc:	447c      	add	r4, pc
  2f37be:	f015 fae3 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f37c2:	f013 fac9 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2f37c6:	2800      	cmp	r0, #0
  2f37c8:	d105      	bne.n	2f37d6 <_ZN14ScriptCommands11CineFadeOut4initEv+0x1e>
  2f37ca:	f78e fe1d 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f37ce:	4b09      	ldr	r3, [pc, #36]	(2f37f4 <_ZN14ScriptCommands11CineFadeOut4initEv+0x3c>)
  2f37d0:	58c0      	ldr	r0, [r0, r3]
  2f37d2:	f7cd fca9 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  2f37d6:	4b08      	ldr	r3, [pc, #32]	(2f37f8 <_ZN14ScriptCommands11CineFadeOut4initEv+0x40>)
  2f37d8:	22ff      	movs	r2, #255
  2f37da:	58e3      	ldr	r3, [r4, r3]
  2f37dc:	601a      	str	r2, [r3, #0]
  2f37de:	4b07      	ldr	r3, [pc, #28]	(2f37fc <_ZN14ScriptCommands11CineFadeOut4initEv+0x44>)
  2f37e0:	4a07      	ldr	r2, [pc, #28]	(2f3800 <_ZN14ScriptCommands11CineFadeOut4initEv+0x48>)
  2f37e2:	58e3      	ldr	r3, [r4, r3]
  2f37e4:	601a      	str	r2, [r3, #0]
  2f37e6:	f7da fab7 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f37ea:	f7da fbc9 	bl	2cdf80 <_ZN12StoryManager18missionSkipFadeOutEv>
  2f37ee:	bd10      	pop	{r4, pc}
  2f37f0:	003803c8 	.word	0x003803c8
  2f37f4:	000179e4 	.word	0x000179e4
  2f37f8:	0000103c 	.word	0x0000103c
  2f37fc:	00000a9c 	.word	0x00000a9c
  2f3800:	fffffc19 	.word	0xfffffc19
