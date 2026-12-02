/* _ZN8GSSplash6updateEP12StateMachine
 * GSSplash::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55462
 * Address: 0x0029bfc5  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSSplash
 * Source file candidate: GSSplash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55462
 * Status: analysis listing
 */

0029bfc4 <_ZN8GSSplash6updateEP12StateMachine>:
  29bfc4:	b5f0      	push	{r4, r5, r6, r7, lr}
  29bfc6:	4657      	mov	r7, sl
  29bfc8:	4646      	mov	r6, r8
  29bfca:	b4c0      	push	{r6, r7}
  29bfcc:	4c4b      	ldr	r4, [pc, #300]	(29c0fc <_ZN8GSSplash6updateEP12StateMachine+0x138>)
  29bfce:	4b4c      	ldr	r3, [pc, #304]	(29c100 <_ZN8GSSplash6updateEP12StateMachine+0x13c>)
  29bfd0:	b087      	sub	sp, #28
  29bfd2:	447c      	add	r4, pc
  29bfd4:	58e3      	ldr	r3, [r4, r3]
  29bfd6:	468a      	mov	sl, r1
  29bfd8:	781d      	ldrb	r5, [r3, #0]
  29bfda:	2d00      	cmp	r5, #0
  29bfdc:	d067      	beq.n	29c0ae <_ZN8GSSplash6updateEP12StateMachine+0xea>
  29bfde:	4e49      	ldr	r6, [pc, #292]	(29c104 <_ZN8GSSplash6updateEP12StateMachine+0x140>)
  29bfe0:	4d49      	ldr	r5, [pc, #292]	(29c108 <_ZN8GSSplash6updateEP12StateMachine+0x144>)
  29bfe2:	5963      	ldr	r3, [r4, r5]
  29bfe4:	781b      	ldrb	r3, [r3, #0]
  29bfe6:	2b00      	cmp	r3, #0
  29bfe8:	d059      	beq.n	29c09e <_ZN8GSSplash6updateEP12StateMachine+0xda>
  29bfea:	f7e6 fa0d 	bl	282408 <_ZN11Application11GetInstanceEv>
  29bfee:	4b47      	ldr	r3, [pc, #284]	(29c10c <_ZN8GSSplash6updateEP12StateMachine+0x148>)
  29bff0:	58c3      	ldr	r3, [r0, r3]
  29bff2:	6a18      	ldr	r0, [r3, #32]
  29bff4:	6803      	ldr	r3, [r0, #0]
  29bff6:	68db      	ldr	r3, [r3, #12]
  29bff8:	4798      	blx	r3
  29bffa:	0583      	lsls	r3, r0, #22
  29bffc:	d542      	bpl.n	29c084 <_ZN8GSSplash6updateEP12StateMachine+0xc0>
  29bffe:	5963      	ldr	r3, [r4, r5]
  29c000:	781b      	ldrb	r3, [r3, #0]
  29c002:	2b00      	cmp	r3, #0
  29c004:	d100      	bne.n	29c008 <_ZN8GSSplash6updateEP12StateMachine+0x44>
  29c006:	e070      	b.n	29c0ea <_ZN8GSSplash6updateEP12StateMachine+0x126>
  29c008:	59a3      	ldr	r3, [r4, r6]
  29c00a:	4e40      	ldr	r6, [pc, #256]	(29c10c <_ZN8GSSplash6updateEP12StateMachine+0x148>)
  29c00c:	27cc      	movs	r7, #204
  29c00e:	681d      	ldr	r5, [r3, #0]
  29c010:	f7e6 f9fa 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c014:	5983      	ldr	r3, [r0, r6]
  29c016:	691b      	ldr	r3, [r3, #16]
  29c018:	59db      	ldr	r3, [r3, r7]
  29c01a:	3b04      	subs	r3, #4
  29c01c:	681b      	ldr	r3, [r3, #0]
  29c01e:	69d8      	ldr	r0, [r3, #28]
  29c020:	695b      	ldr	r3, [r3, #20]
  29c022:	1ac0      	subs	r0, r0, r3
  29c024:	f7e2 eeb4 	blx	27ed90 <_stack+0x1fed90>
  29c028:	4680      	mov	r8, r0
  29c02a:	f7e6 f9ed 	bl	282408 <_ZN11Application11GetInstanceEv>
  29c02e:	5983      	ldr	r3, [r0, r6]
  29c030:	691b      	ldr	r3, [r3, #16]
  29c032:	59db      	ldr	r3, [r3, r7]
  29c034:	3b04      	subs	r3, #4
  29c036:	681b      	ldr	r3, [r3, #0]
  29c038:	6a18      	ldr	r0, [r3, #32]
  29c03a:	699b      	ldr	r3, [r3, #24]
  29c03c:	1ac0      	subs	r0, r0, r3
  29c03e:	f7e2 eea8 	blx	27ed90 <_stack+0x1fed90>
  29c042:	a902      	add	r1, sp, #8
  29c044:	2300      	movs	r3, #0
  29c046:	9302      	str	r3, [sp, #8]
  29c048:	604b      	str	r3, [r1, #4]
  29c04a:	4643      	mov	r3, r8
  29c04c:	60c8      	str	r0, [r1, #12]
  29c04e:	608b      	str	r3, [r1, #8]
  29c050:	682b      	ldr	r3, [r5, #0]
  29c052:	1c28      	adds	r0, r5, #0
  29c054:	6b5b      	ldr	r3, [r3, #52]
  29c056:	4798      	blx	r3
  29c058:	2800      	cmp	r0, #0
  29c05a:	d00e      	beq.n	29c07a <_ZN8GSSplash6updateEP12StateMachine+0xb6>
  29c05c:	f7e8 ff9e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29c060:	2300      	movs	r3, #0
  29c062:	2200      	movs	r2, #0
  29c064:	2160      	movs	r1, #96
  29c066:	9300      	str	r3, [sp, #0]
  29c068:	f0d2 fc60 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  29c06c:	4650      	mov	r0, sl
  29c06e:	f7ff ff91 	bl	29bf94 <_ZN12StateMachine11switchStateI9GS3DStuffEEPT_v>
  29c072:	4b27      	ldr	r3, [pc, #156]	(29c110 <_ZN8GSSplash6updateEP12StateMachine+0x14c>)
  29c074:	2204      	movs	r2, #4
  29c076:	58e3      	ldr	r3, [r4, r3]
  29c078:	601a      	str	r2, [r3, #0]
  29c07a:	b007      	add	sp, #28
  29c07c:	bc0c      	pop	{r2, r3}
  29c07e:	4690      	mov	r8, r2
  29c080:	469a      	mov	sl, r3
  29c082:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29c084:	5963      	ldr	r3, [r4, r5]
  29c086:	781b      	ldrb	r3, [r3, #0]
  29c088:	2b00      	cmp	r3, #0
  29c08a:	d1bd      	bne.n	29c008 <_ZN8GSSplash6updateEP12StateMachine+0x44>
  29c08c:	f0b9 ff26 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c090:	2201      	movs	r2, #1
  29c092:	210e      	movs	r1, #14
  29c094:	4252      	negs	r2, r2
  29c096:	2300      	movs	r3, #0
  29c098:	f0b9 f8ec 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29c09c:	e7b4      	b.n	29c008 <_ZN8GSSplash6updateEP12StateMachine+0x44>
  29c09e:	f0b9 ff1d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c0a2:	2101      	movs	r1, #1
  29c0a4:	4a1b      	ldr	r2, [pc, #108]	(29c114 <_ZN8GSSplash6updateEP12StateMachine+0x150>)
  29c0a6:	2300      	movs	r3, #0
  29c0a8:	f0b9 f8e4 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29c0ac:	e79d      	b.n	29bfea <_ZN8GSSplash6updateEP12StateMachine+0x26>
  29c0ae:	2201      	movs	r2, #1
  29c0b0:	701a      	strb	r2, [r3, #0]
  29c0b2:	4b19      	ldr	r3, [pc, #100]	(29c118 <_ZN8GSSplash6updateEP12StateMachine+0x154>)
  29c0b4:	4e13      	ldr	r6, [pc, #76]	(29c104 <_ZN8GSSplash6updateEP12StateMachine+0x140>)
  29c0b6:	58e3      	ldr	r3, [r4, r3]
  29c0b8:	701d      	strb	r5, [r3, #0]
  29c0ba:	59a3      	ldr	r3, [r4, r6]
  29c0bc:	6818      	ldr	r0, [r3, #0]
  29c0be:	f0cb f8bd 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29c0c2:	f0b9 ff0b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c0c6:	f0b8 fe5f 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29c0ca:	4b14      	ldr	r3, [pc, #80]	(29c11c <_ZN8GSSplash6updateEP12StateMachine+0x158>)
  29c0cc:	58e3      	ldr	r3, [r4, r3]
  29c0ce:	681a      	ldr	r2, [r3, #0]
  29c0d0:	2321      	movs	r3, #33
  29c0d2:	54d5      	strb	r5, [r2, r3]
  29c0d4:	4a12      	ldr	r2, [pc, #72]	(29c120 <_ZN8GSSplash6updateEP12StateMachine+0x15c>)
  29c0d6:	58a2      	ldr	r2, [r4, r2]
  29c0d8:	6812      	ldr	r2, [r2, #0]
  29c0da:	54d5      	strb	r5, [r2, r3]
  29c0dc:	f7e8 ff5e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  29c0e0:	210d      	movs	r1, #13
  29c0e2:	2201      	movs	r2, #1
  29c0e4:	f0d2 fc36 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  29c0e8:	e77a      	b.n	29bfe0 <_ZN8GSSplash6updateEP12StateMachine+0x1c>
  29c0ea:	f0b9 fef7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c0ee:	210e      	movs	r1, #14
  29c0f0:	4a0c      	ldr	r2, [pc, #48]	(29c124 <_ZN8GSSplash6updateEP12StateMachine+0x160>)
  29c0f2:	2300      	movs	r3, #0
  29c0f4:	f0b9 f8be 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29c0f8:	e786      	b.n	29c008 <_ZN8GSSplash6updateEP12StateMachine+0x44>
  29c0fa:	46c0      	nop			(mov r8, r8)
  29c0fc:	003d7bb2 	.word	0x003d7bb2
  29c100:	000025e0 	.word	0x000025e0
  29c104:	00000554 	.word	0x00000554
  29c108:	00001728 	.word	0x00001728
  29c10c:	000179bc 	.word	0x000179bc
  29c110:	00002888 	.word	0x00002888
  29c114:	00006002 	.word	0x00006002
  29c118:	00001718 	.word	0x00001718
  29c11c:	000019ac 	.word	0x000019ac
  29c120:	00000f60 	.word	0x00000f60
  29c124:	00006001 	.word	0x00006001
