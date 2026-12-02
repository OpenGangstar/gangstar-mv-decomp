/* _ZN18GSInterruptLoading4ctorEPK12StateMachine
 * GSInterruptLoading::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67145
 * Address: 0x0029ac51  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67145
 * Status: analysis listing
 */

0029ac50 <_ZN18GSInterruptLoading4ctorEPK12StateMachine>:
  29ac50:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29ac52:	4657      	mov	r7, sl
  29ac54:	4646      	mov	r6, r8
  29ac56:	b4c0      	push	{r6, r7}
  29ac58:	4c44      	ldr	r4, [pc, #272]	(29ad6c <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x11c>)
  29ac5a:	4b45      	ldr	r3, [pc, #276]	(29ad70 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x120>)
  29ac5c:	2201      	movs	r2, #1
  29ac5e:	447c      	add	r4, pc
  29ac60:	58e3      	ldr	r3, [r4, r3]
  29ac62:	4d44      	ldr	r5, [pc, #272]	(29ad74 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x124>)
  29ac64:	4680      	mov	r8, r0
  29ac66:	701a      	strb	r2, [r3, #0]
  29ac68:	4b43      	ldr	r3, [pc, #268]	(29ad78 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x128>)
  29ac6a:	58e3      	ldr	r3, [r4, r3]
  29ac6c:	6818      	ldr	r0, [r3, #0]
  29ac6e:	f0cc fae5 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29ac72:	5963      	ldr	r3, [r4, r5]
  29ac74:	6818      	ldr	r0, [r3, #0]
  29ac76:	2800      	cmp	r0, #0
  29ac78:	d002      	beq.n	29ac80 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x30>
  29ac7a:	6803      	ldr	r3, [r0, #0]
  29ac7c:	685b      	ldr	r3, [r3, #4]
  29ac7e:	4798      	blx	r3
  29ac80:	5963      	ldr	r3, [r4, r5]
  29ac82:	4f3e      	ldr	r7, [pc, #248]	(29ad7c <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x12c>)
  29ac84:	2200      	movs	r2, #0
  29ac86:	601a      	str	r2, [r3, #0]
  29ac88:	59e3      	ldr	r3, [r4, r7]
  29ac8a:	6818      	ldr	r0, [r3, #0]
  29ac8c:	2800      	cmp	r0, #0
  29ac8e:	d002      	beq.n	29ac96 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x46>
  29ac90:	6803      	ldr	r3, [r0, #0]
  29ac92:	685b      	ldr	r3, [r3, #4]
  29ac94:	4798      	blx	r3
  29ac96:	59e3      	ldr	r3, [r4, r7]
  29ac98:	2200      	movs	r2, #0
  29ac9a:	601a      	str	r2, [r3, #0]
  29ac9c:	f0bb f91e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29aca0:	f0ba f872 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29aca4:	f7e7 fbb0 	bl	282408 <_ZN11Application11GetInstanceEv>
  29aca8:	f7e7 fbae 	bl	282408 <_ZN11Application11GetInstanceEv>
  29acac:	4b34      	ldr	r3, [pc, #208]	(29ad80 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x130>)
  29acae:	5966      	ldr	r6, [r4, r5]
  29acb0:	58c3      	ldr	r3, [r0, r3]
  29acb2:	691a      	ldr	r2, [r3, #16]
  29acb4:	23cc      	movs	r3, #204
  29acb6:	58d3      	ldr	r3, [r2, r3]
  29acb8:	3b04      	subs	r3, #4
  29acba:	681b      	ldr	r3, [r3, #0]
  29acbc:	69d9      	ldr	r1, [r3, #28]
  29acbe:	695a      	ldr	r2, [r3, #20]
  29acc0:	6833      	ldr	r3, [r6, #0]
  29acc2:	2b00      	cmp	r3, #0
  29acc4:	d019      	beq.n	29acfa <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0xaa>
  29acc6:	59e6      	ldr	r6, [r4, r7]
  29acc8:	6833      	ldr	r3, [r6, #0]
  29acca:	2b00      	cmp	r3, #0
  29accc:	d030      	beq.n	29ad30 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0xe0>
  29acce:	5963      	ldr	r3, [r4, r5]
  29acd0:	2500      	movs	r5, #0
  29acd2:	681a      	ldr	r2, [r3, #0]
  29acd4:	2321      	movs	r3, #33
  29acd6:	54d5      	strb	r5, [r2, r3]
  29acd8:	59e2      	ldr	r2, [r4, r7]
  29acda:	6812      	ldr	r2, [r2, #0]
  29acdc:	54d5      	strb	r5, [r2, r3]
  29acde:	f0bb f8fd 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29ace2:	22c0      	movs	r2, #192
  29ace4:	2107      	movs	r1, #7
  29ace6:	01d2      	lsls	r2, r2, #7
  29ace8:	2300      	movs	r3, #0
  29acea:	f0ba fac3 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29acee:	4643      	mov	r3, r8
  29acf0:	60dd      	str	r5, [r3, #12]
  29acf2:	bc0c      	pop	{r2, r3}
  29acf4:	4690      	mov	r8, r2
  29acf6:	469a      	mov	sl, r3
  29acf8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29acfa:	23c8      	movs	r3, #200
  29acfc:	1a8a      	subs	r2, r1, r2
  29acfe:	009b      	lsls	r3, r3, #2
  29ad00:	429a      	cmp	r2, r3
  29ad02:	d02e      	beq.n	29ad62 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x112>
  29ad04:	4b1f      	ldr	r3, [pc, #124]	(29ad84 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x134>)
  29ad06:	429a      	cmp	r2, r3
  29ad08:	d021      	beq.n	29ad4e <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0xfe>
  29ad0a:	491f      	ldr	r1, [pc, #124]	(29ad88 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x138>)
  29ad0c:	2034      	movs	r0, #52
  29ad0e:	2256      	movs	r2, #86
  29ad10:	1861      	adds	r1, r4, r1
  29ad12:	2301      	movs	r3, #1
  29ad14:	f7e6 fc04 	bl	281520 <_Z11CustomAllocjPKcii>
  29ad18:	491c      	ldr	r1, [pc, #112]	(29ad8c <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x13c>)
  29ad1a:	4682      	mov	sl, r0
  29ad1c:	1861      	adds	r1, r4, r1
  29ad1e:	4650      	mov	r0, sl
  29ad20:	f0c9 ff02 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29ad24:	4653      	mov	r3, sl
  29ad26:	6033      	str	r3, [r6, #0]
  29ad28:	59e6      	ldr	r6, [r4, r7]
  29ad2a:	6833      	ldr	r3, [r6, #0]
  29ad2c:	2b00      	cmp	r3, #0
  29ad2e:	d1ce      	bne.n	29acce <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x7e>
  29ad30:	4915      	ldr	r1, [pc, #84]	(29ad88 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x138>)
  29ad32:	2301      	movs	r3, #1
  29ad34:	225a      	movs	r2, #90
  29ad36:	1861      	adds	r1, r4, r1
  29ad38:	2034      	movs	r0, #52
  29ad3a:	f7e6 fbf1 	bl	281520 <_Z11CustomAllocjPKcii>
  29ad3e:	4914      	ldr	r1, [pc, #80]	(29ad90 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x140>)
  29ad40:	4682      	mov	sl, r0
  29ad42:	1861      	adds	r1, r4, r1
  29ad44:	f0c9 fef0 	bl	364b28 <_ZN7ASpriteC1EPKc>
  29ad48:	4653      	mov	r3, sl
  29ad4a:	6033      	str	r3, [r6, #0]
  29ad4c:	e7bf      	b.n	29acce <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x7e>
  29ad4e:	490e      	ldr	r1, [pc, #56]	(29ad88 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x138>)
  29ad50:	2034      	movs	r0, #52
  29ad52:	2252      	movs	r2, #82
  29ad54:	1861      	adds	r1, r4, r1
  29ad56:	2301      	movs	r3, #1
  29ad58:	f7e6 fbe2 	bl	281520 <_Z11CustomAllocjPKcii>
  29ad5c:	490d      	ldr	r1, [pc, #52]	(29ad94 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x144>)
  29ad5e:	4682      	mov	sl, r0
  29ad60:	e7dc      	b.n	29ad1c <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0xcc>
  29ad62:	4909      	ldr	r1, [pc, #36]	(29ad88 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0x138>)
  29ad64:	2034      	movs	r0, #52
  29ad66:	224d      	movs	r2, #77
  29ad68:	1861      	adds	r1, r4, r1
  29ad6a:	e7d2      	b.n	29ad12 <_ZN18GSInterruptLoading4ctorEPK12StateMachine+0xc2>
  29ad6c:	003d8f26 	.word	0x003d8f26
  29ad70:	000025e0 	.word	0x000025e0
  29ad74:	000019ac 	.word	0x000019ac
  29ad78:	00000554 	.word	0x00000554
  29ad7c:	00000f60 	.word	0x00000f60
  29ad80:	000179bc 	.word	0x000179bc
  29ad84:	00000356 	.word	0x00000356
  29ad88:	fff45140 	.word	0xfff45140
  29ad8c:	fff45188 	.word	0xfff45188
  29ad90:	fff451b0 	.word	0xfff451b0
  29ad94:	fff4519c 	.word	0xfff4519c
