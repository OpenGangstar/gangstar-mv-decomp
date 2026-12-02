/* _ZN14ScriptCommands10CineFadeIn4initEv
 * ScriptCommands::CineFadeIn::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48167
 * Address: 0x002f3939  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48167
 * Status: analysis listing
 */

002f3938 <_ZN14ScriptCommands10CineFadeIn4initEv>:
  2f3938:	b510      	push	{r4, lr}
  2f393a:	4c12      	ldr	r4, [pc, #72]	(2f3984 <_ZN14ScriptCommands10CineFadeIn4initEv+0x4c>)
  2f393c:	447c      	add	r4, pc
  2f393e:	f015 fa23 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3942:	f013 fa09 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2f3946:	2800      	cmp	r0, #0
  2f3948:	d10f      	bne.n	2f396a <_ZN14ScriptCommands10CineFadeIn4initEv+0x32>
  2f394a:	4b0f      	ldr	r3, [pc, #60]	(2f3988 <_ZN14ScriptCommands10CineFadeIn4initEv+0x50>)
  2f394c:	58e3      	ldr	r3, [r4, r3]
  2f394e:	781b      	ldrb	r3, [r3, #0]
  2f3950:	2b00      	cmp	r3, #0
  2f3952:	d10a      	bne.n	2f396a <_ZN14ScriptCommands10CineFadeIn4initEv+0x32>
  2f3954:	f78e fd58 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f3958:	4b0c      	ldr	r3, [pc, #48]	(2f398c <_ZN14ScriptCommands10CineFadeIn4initEv+0x54>)
  2f395a:	58c0      	ldr	r0, [r0, r3]
  2f395c:	f7cd fbe4 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  2f3960:	4b0b      	ldr	r3, [pc, #44]	(2f3990 <_ZN14ScriptCommands10CineFadeIn4initEv+0x58>)
  2f3962:	58e3      	ldr	r3, [r4, r3]
  2f3964:	6818      	ldr	r0, [r3, #0]
  2f3966:	f7c1 feb1 	bl	2b56cc <_ZN11CHudManager4showEv>
  2f396a:	4b0a      	ldr	r3, [pc, #40]	(2f3994 <_ZN14ScriptCommands10CineFadeIn4initEv+0x5c>)
  2f396c:	58e2      	ldr	r2, [r4, r3]
  2f396e:	4b0a      	ldr	r3, [pc, #40]	(2f3998 <_ZN14ScriptCommands10CineFadeIn4initEv+0x60>)
  2f3970:	6013      	str	r3, [r2, #0]
  2f3972:	4a0a      	ldr	r2, [pc, #40]	(2f399c <_ZN14ScriptCommands10CineFadeIn4initEv+0x64>)
  2f3974:	58a2      	ldr	r2, [r4, r2]
  2f3976:	6013      	str	r3, [r2, #0]
  2f3978:	f7da f9ee 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f397c:	f7da faf8 	bl	2cdf70 <_ZN12StoryManager20missionResumeFadeOutEv>
  2f3980:	bd10      	pop	{r4, pc}
  2f3982:	46c0      	nop			(mov r8, r8)
  2f3984:	00380248 	.word	0x00380248
  2f3988:	00003344 	.word	0x00003344
  2f398c:	000179e4 	.word	0x000179e4
  2f3990:	000034a4 	.word	0x000034a4
  2f3994:	00000a9c 	.word	0x00000a9c
  2f3998:	fffffc19 	.word	0xfffffc19
  2f399c:	0000103c 	.word	0x0000103c
