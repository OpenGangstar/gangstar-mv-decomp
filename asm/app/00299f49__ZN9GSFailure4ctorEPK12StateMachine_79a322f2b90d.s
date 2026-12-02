/* _ZN9GSFailure4ctorEPK12StateMachine
 * GSFailure::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69136
 * Address: 0x00299f49  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69136
 * Status: analysis listing
 */

00299f48 <_ZN9GSFailure4ctorEPK12StateMachine>:
  299f48:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  299f4a:	4c4a      	ldr	r4, [pc, #296]	(29a074 <_ZN9GSFailure4ctorEPK12StateMachine+0x12c>)
  299f4c:	4b4a      	ldr	r3, [pc, #296]	(29a078 <_ZN9GSFailure4ctorEPK12StateMachine+0x130>)
  299f4e:	1c05      	adds	r5, r0, #0
  299f50:	447c      	add	r4, pc
  299f52:	58e3      	ldr	r3, [r4, r3]
  299f54:	6818      	ldr	r0, [r3, #0]
  299f56:	f0cd f971 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  299f5a:	4b48      	ldr	r3, [pc, #288]	(29a07c <_ZN9GSFailure4ctorEPK12StateMachine+0x134>)
  299f5c:	58e3      	ldr	r3, [r4, r3]
  299f5e:	681f      	ldr	r7, [r3, #0]
  299f60:	1c38      	adds	r0, r7, #0
  299f62:	f01b fbc7 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  299f66:	23cc      	movs	r3, #204
  299f68:	58f8      	ldr	r0, [r7, r3]
  299f6a:	2100      	movs	r1, #0
  299f6c:	f021 fa52 	bl	2bb414 <_ZN7Message12clearMessageEb>
  299f70:	f06e ff0a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299f74:	f06d fa60 	bl	307438 <_ZN13ScriptManager5pauseEv>
  299f78:	4941      	ldr	r1, [pc, #260]	(29a080 <_ZN9GSFailure4ctorEPK12StateMachine+0x138>)
  299f7a:	2239      	movs	r2, #57
  299f7c:	2301      	movs	r3, #1
  299f7e:	1861      	adds	r1, r4, r1
  299f80:	202c      	movs	r0, #44
  299f82:	f7e7 facd 	bl	281520 <_Z11CustomAllocjPKcii>
  299f86:	1c06      	adds	r6, r0, #0
  299f88:	f0c9 f85a 	bl	363040 <_ZN10AnimObjectC1Ev>
  299f8c:	606e      	str	r6, [r5, #4]
  299f8e:	f06e fefb 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299f92:	f06c ff0b 	bl	306dac <_ZNK13ScriptManager22getCinematicsHudSpriteEv>
  299f96:	2100      	movs	r1, #0
  299f98:	62b0      	str	r0, [r6, #40]
  299f9a:	1c0b      	adds	r3, r1, #0
  299f9c:	1c0a      	adds	r2, r1, #0
  299f9e:	6868      	ldr	r0, [r5, #4]
  299fa0:	f0c9 f89a 	bl	3630d8 <_ZN10AnimObject11SetPositionEfff>
  299fa4:	2103      	movs	r1, #3
  299fa6:	2200      	movs	r2, #0
  299fa8:	6868      	ldr	r0, [r5, #4]
  299faa:	f0c9 f8b3 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  299fae:	1c38      	adds	r0, r7, #0
  299fb0:	f01b fc46 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  299fb4:	23fa      	movs	r3, #250
  299fb6:	009b      	lsls	r3, r3, #2
  299fb8:	60ab      	str	r3, [r5, #8]
  299fba:	f033 fecd 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  299fbe:	6846      	ldr	r6, [r0, #4]
  299fc0:	1c30      	adds	r0, r6, #0
  299fc2:	f04a fec5 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  299fc6:	2805      	cmp	r0, #5
  299fc8:	d043      	beq.n	29a052 <_ZN9GSFailure4ctorEPK12StateMachine+0x10a>
  299fca:	1c30      	adds	r0, r6, #0
  299fcc:	f04a ff9a 	bl	2e4f04 <_ZN7Mission4failEv>
  299fd0:	4e2c      	ldr	r6, [pc, #176]	(29a084 <_ZN9GSFailure4ctorEPK12StateMachine+0x13c>)
  299fd2:	59a3      	ldr	r3, [r4, r6]
  299fd4:	6818      	ldr	r0, [r3, #0]
  299fd6:	6803      	ldr	r3, [r0, #0]
  299fd8:	6c5b      	ldr	r3, [r3, #68]
  299fda:	4798      	blx	r3
  299fdc:	60e8      	str	r0, [r5, #12]
  299fde:	2800      	cmp	r0, #0
  299fe0:	d003      	beq.n	299fea <_ZN9GSFailure4ctorEPK12StateMachine+0xa2>
  299fe2:	6802      	ldr	r2, [r0, #0]
  299fe4:	23a4      	movs	r3, #164
  299fe6:	58d3      	ldr	r3, [r2, r3]
  299fe8:	4798      	blx	r3
  299fea:	f7ea ffd7 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  299fee:	f0d4 fb77 	bl	36e6e0 <_ZN12SoundManager13beginCutsceneEv>
  299ff2:	59a4      	ldr	r4, [r4, r6]
  299ff4:	6823      	ldr	r3, [r4, #0]
  299ff6:	685a      	ldr	r2, [r3, #4]
  299ff8:	1d18      	adds	r0, r3, #4
  299ffa:	2388      	movs	r3, #136
  299ffc:	58d3      	ldr	r3, [r2, r3]
  299ffe:	4798      	blx	r3
  29a000:	2800      	cmp	r0, #0
  29a002:	d12a      	bne.n	29a05a <_ZN9GSFailure4ctorEPK12StateMachine+0x112>
  29a004:	6822      	ldr	r2, [r4, #0]
  29a006:	23ea      	movs	r3, #234
  29a008:	00db      	lsls	r3, r3, #3
  29a00a:	5cd3      	ldrb	r3, [r2, r3]
  29a00c:	2b00      	cmp	r3, #0
  29a00e:	d10b      	bne.n	29a028 <_ZN9GSFailure4ctorEPK12StateMachine+0xe0>
  29a010:	2104      	movs	r1, #4
  29a012:	2200      	movs	r2, #0
  29a014:	6868      	ldr	r0, [r5, #4]
  29a016:	f0c9 f87d 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  29a01a:	f7ea ffbf 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29a01e:	2110      	movs	r1, #16
  29a020:	2200      	movs	r2, #0
  29a022:	f0d6 fbed 	bl	370800 <_ZN12SoundManager17playPriorityAudioEib>
  29a026:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29a028:	f7ea ffb8 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29a02c:	2190      	movs	r1, #144
  29a02e:	2201      	movs	r2, #1
  29a030:	0049      	lsls	r1, r1, #1
  29a032:	4252      	negs	r2, r2
  29a034:	2300      	movs	r3, #0
  29a036:	f0d5 fb0b 	bl	36f650 <_ZN12SoundManager4stopEiif>
  29a03a:	6868      	ldr	r0, [r5, #4]
  29a03c:	2105      	movs	r1, #5
  29a03e:	2200      	movs	r2, #0
  29a040:	f0c9 f868 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  29a044:	f7ea ffaa 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29a048:	210e      	movs	r1, #14
  29a04a:	2200      	movs	r2, #0
  29a04c:	f0d6 fbd8 	bl	370800 <_ZN12SoundManager17playPriorityAudioEib>
  29a050:	e7e9      	b.n	29a026 <_ZN9GSFailure4ctorEPK12StateMachine+0xde>
  29a052:	1c30      	adds	r0, r6, #0
  29a054:	f04a ff24 	bl	2e4ea0 <_ZN7Mission4idleEv>
  29a058:	e7ba      	b.n	299fd0 <_ZN9GSFailure4ctorEPK12StateMachine+0x88>
  29a05a:	f7ea ff9f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29a05e:	2190      	movs	r1, #144
  29a060:	2201      	movs	r2, #1
  29a062:	0049      	lsls	r1, r1, #1
  29a064:	4252      	negs	r2, r2
  29a066:	2300      	movs	r3, #0
  29a068:	f0d5 faf2 	bl	36f650 <_ZN12SoundManager4stopEiif>
  29a06c:	6868      	ldr	r0, [r5, #4]
  29a06e:	2103      	movs	r1, #3
  29a070:	e7e5      	b.n	29a03e <_ZN9GSFailure4ctorEPK12StateMachine+0xf6>
  29a072:	46c0      	nop			(mov r8, r8)
  29a074:	003d9c34 	.word	0x003d9c34
  29a078:	00000554 	.word	0x00000554
  29a07c:	000034a4 	.word	0x000034a4
  29a080:	fff44ed8 	.word	0xfff44ed8
  29a084:	00002844 	.word	0x00002844
