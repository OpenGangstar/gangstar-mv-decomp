/* _ZN9GSFailure4dtorEPK12StateMachine
 * GSFailure::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50286
 * Address: 0x00299e1d  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50286
 * Status: analysis listing
 */

00299e1c <_ZN9GSFailure4dtorEPK12StateMachine>:
  299e1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  299e1e:	4647      	mov	r7, r8
  299e20:	b480      	push	{r7}
  299e22:	b082      	sub	sp, #8
  299e24:	1c06      	adds	r6, r0, #0
  299e26:	f7eb f8b9 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  299e2a:	2201      	movs	r2, #1
  299e2c:	2110      	movs	r1, #16
  299e2e:	4252      	negs	r2, r2
  299e30:	4b3d      	ldr	r3, [pc, #244]	(299f28 <_ZN9GSFailure4dtorEPK12StateMachine+0x10c>)
  299e32:	f0d5 fc0d 	bl	36f650 <_ZN12SoundManager4stopEiif>
  299e36:	f7eb f8b1 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  299e3a:	2201      	movs	r2, #1
  299e3c:	210e      	movs	r1, #14
  299e3e:	4252      	negs	r2, r2
  299e40:	4b39      	ldr	r3, [pc, #228]	(299f28 <_ZN9GSFailure4dtorEPK12StateMachine+0x10c>)
  299e42:	f0d5 fc05 	bl	36f650 <_ZN12SoundManager4stopEiif>
  299e46:	f0bc f849 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299e4a:	2201      	movs	r2, #1
  299e4c:	2104      	movs	r1, #4
  299e4e:	4252      	negs	r2, r2
  299e50:	2300      	movs	r3, #0
  299e52:	f0bb fa0f 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  299e56:	f0bc f841 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299e5a:	2201      	movs	r2, #1
  299e5c:	2105      	movs	r1, #5
  299e5e:	4252      	negs	r2, r2
  299e60:	2300      	movs	r3, #0
  299e62:	f0bb fa07 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  299e66:	f0bc f839 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299e6a:	2201      	movs	r2, #1
  299e6c:	2106      	movs	r1, #6
  299e6e:	4252      	negs	r2, r2
  299e70:	2300      	movs	r3, #0
  299e72:	4c2e      	ldr	r4, [pc, #184]	(299f2c <_ZN9GSFailure4dtorEPK12StateMachine+0x110>)
  299e74:	f0bb f9fe 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  299e78:	6875      	ldr	r5, [r6, #4]
  299e7a:	447c      	add	r4, pc
  299e7c:	2d00      	cmp	r5, #0
  299e7e:	d005      	beq.n	299e8c <_ZN9GSFailure4dtorEPK12StateMachine+0x70>
  299e80:	1c28      	adds	r0, r5, #0
  299e82:	f0c9 f919 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  299e86:	1c28      	adds	r0, r5, #0
  299e88:	f7e7 facc 	bl	281424 <_ZdlPv>
  299e8c:	4b28      	ldr	r3, [pc, #160]	(299f30 <_ZN9GSFailure4dtorEPK12StateMachine+0x114>)
  299e8e:	58e3      	ldr	r3, [r4, r3]
  299e90:	681f      	ldr	r7, [r3, #0]
  299e92:	1c38      	adds	r0, r7, #0
  299e94:	f01b fc1a 	bl	2b56cc <_ZN11CHudManager4showEv>
  299e98:	f06e ff76 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299e9c:	f06c ff28 	bl	306cf0 <_ZN13ScriptManager6resumeEv>
  299ea0:	f7e8 fab2 	bl	282408 <_ZN11Application11GetInstanceEv>
  299ea4:	4b23      	ldr	r3, [pc, #140]	(299f34 <_ZN9GSFailure4dtorEPK12StateMachine+0x118>)
  299ea6:	58c0      	ldr	r0, [r0, r3]
  299ea8:	f027 f93e 	bl	2c1128 <_ZN15CControlManager6unlockEv>
  299eac:	4b22      	ldr	r3, [pc, #136]	(299f38 <_ZN9GSFailure4dtorEPK12StateMachine+0x11c>)
  299eae:	58e3      	ldr	r3, [r4, r3]
  299eb0:	6818      	ldr	r0, [r3, #0]
  299eb2:	6803      	ldr	r3, [r0, #0]
  299eb4:	6a1b      	ldr	r3, [r3, #32]
  299eb6:	4798      	blx	r3
  299eb8:	4668      	mov	r0, sp
  299eba:	f031 ffc5 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  299ebe:	4668      	mov	r0, sp
  299ec0:	f031 f9ee 	bl	2cb2a0 <_ZNK8SaveGame14MiniSaveExistsEv>
  299ec4:	2800      	cmp	r0, #0
  299ec6:	d10a      	bne.n	299ede <_ZN9GSFailure4dtorEPK12StateMachine+0xc2>
  299ec8:	f7f4 fef8 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  299ecc:	2300      	movs	r3, #0
  299ece:	60f3      	str	r3, [r6, #12]
  299ed0:	4668      	mov	r0, sp
  299ed2:	f031 ff8f 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  299ed6:	b002      	add	sp, #8
  299ed8:	bc04      	pop	{r2}
  299eda:	4690      	mov	r8, r2
  299edc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  299ede:	f06e ff53 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299ee2:	4680      	mov	r8, r0
  299ee4:	f06e ff50 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299ee8:	6941      	ldr	r1, [r0, #20]
  299eea:	4640      	mov	r0, r8
  299eec:	f06c ffca 	bl	306e84 <_ZNK13ScriptManager16isChapterStartupEPK6Script>
  299ef0:	2800      	cmp	r0, #0
  299ef2:	d1e9      	bne.n	299ec8 <_ZN9GSFailure4dtorEPK12StateMachine+0xac>
  299ef4:	1c38      	adds	r0, r7, #0
  299ef6:	f01c fc2b 	bl	2b6750 <_ZN11CHudManager12showMinisaveEv>
  299efa:	4b10      	ldr	r3, [pc, #64]	(299f3c <_ZN9GSFailure4dtorEPK12StateMachine+0x120>)
  299efc:	58e4      	ldr	r4, [r4, r3]
  299efe:	7823      	ldrb	r3, [r4, #0]
  299f00:	2b00      	cmp	r3, #0
  299f02:	d1e1      	bne.n	299ec8 <_ZN9GSFailure4dtorEPK12StateMachine+0xac>
  299f04:	f0bb ffea 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299f08:	490d      	ldr	r1, [pc, #52]	(299f40 <_ZN9GSFailure4dtorEPK12StateMachine+0x124>)
  299f0a:	4a0e      	ldr	r2, [pc, #56]	(299f44 <_ZN9GSFailure4dtorEPK12StateMachine+0x128>)
  299f0c:	f0ba fce4 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  299f10:	f0bb ffe4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299f14:	f0bb fae2 	bl	3554dc <_ZN11MenuManager12showTutorialEv>
  299f18:	1c38      	adds	r0, r7, #0
  299f1a:	2109      	movs	r1, #9
  299f1c:	f01b fe72 	bl	2b5c04 <_ZN11CHudManager5blinkEi>
  299f20:	2301      	movs	r3, #1
  299f22:	7023      	strb	r3, [r4, #0]
  299f24:	e7d0      	b.n	299ec8 <_ZN9GSFailure4dtorEPK12StateMachine+0xac>
  299f26:	46c0      	nop			(mov r8, r8)
  299f28:	43fa0000 	.word	0x43fa0000
  299f2c:	003d9d0a 	.word	0x003d9d0a
  299f30:	000034a4 	.word	0x000034a4
  299f34:	000179e4 	.word	0x000179e4
  299f38:	00002844 	.word	0x00002844
  299f3c:	000019b0 	.word	0x000019b0
  299f40:	000030a5 	.word	0x000030a5
  299f44:	000030a6 	.word	0x000030a6
