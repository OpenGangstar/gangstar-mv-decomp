/* _ZN13ScriptManager4drawEv
 * ScriptManager::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59950
 * Address: 0x00307f05  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59950
 * Status: analysis listing
 */

00307f04 <_ZN13ScriptManager4drawEv>:
  307f04:	b530      	push	{r4, r5, lr}
  307f06:	2330      	movs	r3, #48
  307f08:	4c22      	ldr	r4, [pc, #136]	(307f94 <_ZN13ScriptManager4drawEv+0x90>)
  307f0a:	5cc3      	ldrb	r3, [r0, r3]
  307f0c:	b083      	sub	sp, #12
  307f0e:	447c      	add	r4, pc
  307f10:	1c05      	adds	r5, r0, #0
  307f12:	2b00      	cmp	r3, #0
  307f14:	d001      	beq.n	307f1a <_ZN13ScriptManager4drawEv+0x16>
  307f16:	b003      	add	sp, #12
  307f18:	bd30      	pop	{r4, r5, pc}
  307f1a:	f77a fa75 	bl	282408 <_ZN11Application11GetInstanceEv>
  307f1e:	a901      	add	r1, sp, #4
  307f20:	466a      	mov	r2, sp
  307f22:	f77b fbd3 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  307f26:	1c28      	adds	r0, r5, #0
  307f28:	f7fe ff16 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  307f2c:	2800      	cmp	r0, #0
  307f2e:	d129      	bne.n	307f84 <_ZN13ScriptManager4drawEv+0x80>
  307f30:	4b19      	ldr	r3, [pc, #100]	(307f98 <_ZN13ScriptManager4drawEv+0x94>)
  307f32:	491a      	ldr	r1, [pc, #104]	(307f9c <_ZN13ScriptManager4drawEv+0x98>)
  307f34:	58e2      	ldr	r2, [r4, r3]
  307f36:	6813      	ldr	r3, [r2, #0]
  307f38:	428b      	cmp	r3, r1
  307f3a:	d006      	beq.n	307f4a <_ZN13ScriptManager4drawEv+0x46>
  307f3c:	2bff      	cmp	r3, #255
  307f3e:	dc1e      	bgt.n	307f7e <_ZN13ScriptManager4drawEv+0x7a>
  307f40:	2b00      	cmp	r3, #0
  307f42:	db23      	blt.n	307f8c <_ZN13ScriptManager4drawEv+0x88>
  307f44:	1c28      	adds	r0, r5, #0
  307f46:	f7ff fe49 	bl	307bdc <_ZNK13ScriptManager8drawFadeEv>
  307f4a:	6aa8      	ldr	r0, [r5, #40]
  307f4c:	6903      	ldr	r3, [r0, #16]
  307f4e:	3301      	adds	r3, #1
  307f50:	d001      	beq.n	307f56 <_ZN13ScriptManager4drawEv+0x52>
  307f52:	f05b f955 	bl	363200 <_ZN10AnimObject4DrawEv>
  307f56:	f7c5 feff 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  307f5a:	2800      	cmp	r0, #0
  307f5c:	d004      	beq.n	307f68 <_ZN13ScriptManager4drawEv+0x64>
  307f5e:	f7c5 fefb 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  307f62:	6840      	ldr	r0, [r0, #4]
  307f64:	f7dc ff24 	bl	2e4db0 <_ZN7Mission4drawEv>
  307f68:	6ae8      	ldr	r0, [r5, #44]
  307f6a:	6803      	ldr	r3, [r0, #0]
  307f6c:	695b      	ldr	r3, [r3, #20]
  307f6e:	4798      	blx	r3
  307f70:	2800      	cmp	r0, #0
  307f72:	d0d0      	beq.n	307f16 <_ZN13ScriptManager4drawEv+0x12>
  307f74:	6ae8      	ldr	r0, [r5, #44]
  307f76:	6803      	ldr	r3, [r0, #0]
  307f78:	6bdb      	ldr	r3, [r3, #60]
  307f7a:	4798      	blx	r3
  307f7c:	e7cb      	b.n	307f16 <_ZN13ScriptManager4drawEv+0x12>
  307f7e:	23ff      	movs	r3, #255
  307f80:	6013      	str	r3, [r2, #0]
  307f82:	e7df      	b.n	307f44 <_ZN13ScriptManager4drawEv+0x40>
  307f84:	1c28      	adds	r0, r5, #0
  307f86:	f7ff fe53 	bl	307c30 <_ZNK13ScriptManager17drawCinematicBarsEv>
  307f8a:	e7d1      	b.n	307f30 <_ZN13ScriptManager4drawEv+0x2c>
  307f8c:	2300      	movs	r3, #0
  307f8e:	6013      	str	r3, [r2, #0]
  307f90:	e7d8      	b.n	307f44 <_ZN13ScriptManager4drawEv+0x40>
  307f92:	46c0      	nop			(mov r8, r8)
  307f94:	0036bc76 	.word	0x0036bc76
  307f98:	0000103c 	.word	0x0000103c
  307f9c:	fffffc19 	.word	0xfffffc19
