/* _ZN11Application6UpdateEv
 * Application::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58801
 * Address: 0x0028df09  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58801
 * Status: analysis listing
 */

0028df08 <_ZN11Application6UpdateEv>:
  28df08:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28df0a:	4c17      	ldr	r4, [pc, #92]	(28df68 <_ZN11Application6UpdateEv+0x60>)
  28df0c:	4b17      	ldr	r3, [pc, #92]	(28df6c <_ZN11Application6UpdateEv+0x64>)
  28df0e:	1c06      	adds	r6, r0, #0
  28df10:	447c      	add	r4, pc
  28df12:	58e3      	ldr	r3, [r4, r3]
  28df14:	781a      	ldrb	r2, [r3, #0]
  28df16:	2a00      	cmp	r2, #0
  28df18:	d101      	bne.n	28df1e <_ZN11Application6UpdateEv+0x16>
  28df1a:	2201      	movs	r2, #1
  28df1c:	701a      	strb	r2, [r3, #0]
  28df1e:	4b14      	ldr	r3, [pc, #80]	(28df70 <_ZN11Application6UpdateEv+0x68>)
  28df20:	58e7      	ldr	r7, [r4, r3]
  28df22:	783d      	ldrb	r5, [r7, #0]
  28df24:	2d00      	cmp	r5, #0
  28df26:	d10d      	bne.n	28df44 <_ZN11Application6UpdateEv+0x3c>
  28df28:	4b12      	ldr	r3, [pc, #72]	(28df74 <_ZN11Application6UpdateEv+0x6c>)
  28df2a:	58e4      	ldr	r4, [r4, r3]
  28df2c:	7823      	ldrb	r3, [r4, #0]
  28df2e:	2b00      	cmp	r3, #0
  28df30:	d103      	bne.n	28df3a <_ZN11Application6UpdateEv+0x32>
  28df32:	1c30      	adds	r0, r6, #0
  28df34:	f7ff fe78 	bl	28dc28 <_ZN11Application16UpdateAfterMovieEv>
  28df38:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  28df3a:	1c30      	adds	r0, r6, #0
  28df3c:	f7fd fd54 	bl	28b9e8 <_ZN11Application8PostInitEv>
  28df40:	7025      	strb	r5, [r4, #0]
  28df42:	e7f6      	b.n	28df32 <_ZN11Application6UpdateEv+0x2a>
  28df44:	f7f4 fa60 	bl	282408 <_ZN11Application11GetInstanceEv>
  28df48:	4b0b      	ldr	r3, [pc, #44]	(28df78 <_ZN11Application6UpdateEv+0x70>)
  28df4a:	58c0      	ldr	r0, [r0, r3]
  28df4c:	f7f9 fc5e 	bl	28780c <_ZN12StateMachine11switchStateI9GSLoadingEEPT_v>
  28df50:	4b0a      	ldr	r3, [pc, #40]	(28df7c <_ZN11Application6UpdateEv+0x74>)
  28df52:	58e3      	ldr	r3, [r4, r3]
  28df54:	6818      	ldr	r0, [r3, #0]
  28df56:	f028 faf9 	bl	2b654c <_ZN11CHudManager7disableEv>
  28df5a:	4a09      	ldr	r2, [pc, #36]	(28df80 <_ZN11Application6UpdateEv+0x78>)
  28df5c:	2300      	movs	r3, #0
  28df5e:	703b      	strb	r3, [r7, #0]
  28df60:	58a2      	ldr	r2, [r4, r2]
  28df62:	7013      	strb	r3, [r2, #0]
  28df64:	e7e8      	b.n	28df38 <_ZN11Application6UpdateEv+0x30>
  28df66:	46c0      	nop			(mov r8, r8)
  28df68:	003e5c74 	.word	0x003e5c74
  28df6c:	00001a18 	.word	0x00001a18
  28df70:	0000186c 	.word	0x0000186c
  28df74:	000034f0 	.word	0x000034f0
  28df78:	000179dc 	.word	0x000179dc
  28df7c:	000034a4 	.word	0x000034a4
  28df80:	00001af4 	.word	0x00001af4
