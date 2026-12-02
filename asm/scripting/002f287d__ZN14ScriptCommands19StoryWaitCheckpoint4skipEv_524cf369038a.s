/* _ZN14ScriptCommands19StoryWaitCheckpoint4skipEv
 * ScriptCommands::StoryWaitCheckpoint::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53674
 * Address: 0x002f287d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53674
 * Status: analysis listing
 */

002f287c <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv>:
  2f287c:	b570      	push	{r4, r5, r6, lr}
  2f287e:	6843      	ldr	r3, [r0, #4]
  2f2880:	4c0f      	ldr	r4, [pc, #60]	(2f28c0 <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0x44>)
  2f2882:	695d      	ldr	r5, [r3, #20]
  2f2884:	447c      	add	r4, pc
  2f2886:	1c28      	adds	r0, r5, #0
  2f2888:	f7ac ff4a 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2f288c:	2800      	cmp	r0, #0
  2f288e:	d004      	beq.n	2f289a <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0x1e>
  2f2890:	682a      	ldr	r2, [r5, #0]
  2f2892:	23ac      	movs	r3, #172
  2f2894:	1c28      	adds	r0, r5, #0
  2f2896:	58d3      	ldr	r3, [r2, r3]
  2f2898:	4798      	blx	r3
  2f289a:	4b0a      	ldr	r3, [pc, #40]	(2f28c4 <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0x48>)
  2f289c:	1c29      	adds	r1, r5, #0
  2f289e:	58e3      	ldr	r3, [r4, r3]
  2f28a0:	6818      	ldr	r0, [r3, #0]
  2f28a2:	6803      	ldr	r3, [r0, #0]
  2f28a4:	6d1b      	ldr	r3, [r3, #80]
  2f28a6:	4798      	blx	r3
  2f28a8:	f016 fa6e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f28ac:	2301      	movs	r3, #1
  2f28ae:	425b      	negs	r3, r3
  2f28b0:	6043      	str	r3, [r0, #4]
  2f28b2:	2100      	movs	r1, #0
  2f28b4:	1c28      	adds	r0, r5, #0
  2f28b6:	2201      	movs	r2, #1
  2f28b8:	f7c4 f840 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f28bc:	bd70      	pop	{r4, r5, r6, pc}
  2f28be:	46c0      	nop			(mov r8, r8)
  2f28c0:	00381300 	.word	0x00381300
  2f28c4:	00002844 	.word	0x00002844
