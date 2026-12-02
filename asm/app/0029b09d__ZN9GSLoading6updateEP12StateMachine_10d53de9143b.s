/* _ZN9GSLoading6updateEP12StateMachine
 * GSLoading::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60720
 * Address: 0x0029b09d  Size: 0x124
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60720
 * Status: analysis listing
 */

0029b09c <_ZN9GSLoading6updateEP12StateMachine>:
  29b09c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29b09e:	4647      	mov	r7, r8
  29b0a0:	b480      	push	{r7}
  29b0a2:	4c3d      	ldr	r4, [pc, #244]	(29b198 <_ZN9GSLoading6updateEP12StateMachine+0xfc>)
  29b0a4:	4e3d      	ldr	r6, [pc, #244]	(29b19c <_ZN9GSLoading6updateEP12StateMachine+0x100>)
  29b0a6:	b084      	sub	sp, #16
  29b0a8:	447c      	add	r4, pc
  29b0aa:	59a3      	ldr	r3, [r4, r6]
  29b0ac:	1c05      	adds	r5, r0, #0
  29b0ae:	4688      	mov	r8, r1
  29b0b0:	681b      	ldr	r3, [r3, #0]
  29b0b2:	9303      	str	r3, [sp, #12]
  29b0b4:	4b3a      	ldr	r3, [pc, #232]	(29b1a0 <_ZN9GSLoading6updateEP12StateMachine+0x104>)
  29b0b6:	58e3      	ldr	r3, [r4, r3]
  29b0b8:	781f      	ldrb	r7, [r3, #0]
  29b0ba:	2f00      	cmp	r7, #0
  29b0bc:	d054      	beq.n	29b168 <_ZN9GSLoading6updateEP12StateMachine+0xcc>
  29b0be:	f0ba ff0d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b0c2:	2300      	movs	r3, #0
  29b0c4:	2101      	movs	r1, #1
  29b0c6:	4a37      	ldr	r2, [pc, #220]	(29b1a4 <_ZN9GSLoading6updateEP12StateMachine+0x108>)
  29b0c8:	f0ba f8d4 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29b0cc:	68ab      	ldr	r3, [r5, #8]
  29b0ce:	2b0f      	cmp	r3, #15
  29b0d0:	dd26      	ble.n	29b120 <_ZN9GSLoading6updateEP12StateMachine+0x84>
  29b0d2:	3301      	adds	r3, #1
  29b0d4:	60ab      	str	r3, [r5, #8]
  29b0d6:	4b34      	ldr	r3, [pc, #208]	(29b1a8 <_ZN9GSLoading6updateEP12StateMachine+0x10c>)
  29b0d8:	58e3      	ldr	r3, [r4, r3]
  29b0da:	781b      	ldrb	r3, [r3, #0]
  29b0dc:	2b00      	cmp	r3, #0
  29b0de:	d016      	beq.n	29b10e <_ZN9GSLoading6updateEP12StateMachine+0x72>
  29b0e0:	f0ba fefc 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b0e4:	2201      	movs	r2, #1
  29b0e6:	2107      	movs	r1, #7
  29b0e8:	4252      	negs	r2, r2
  29b0ea:	2300      	movs	r3, #0
  29b0ec:	f0ba f8c2 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29b0f0:	f0ba fef4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b0f4:	2108      	movs	r1, #8
  29b0f6:	2200      	movs	r2, #0
  29b0f8:	2300      	movs	r3, #0
  29b0fa:	f0b9 fe85 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  29b0fe:	f0ba feed 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b102:	2201      	movs	r2, #1
  29b104:	2101      	movs	r1, #1
  29b106:	4252      	negs	r2, r2
  29b108:	2300      	movs	r3, #0
  29b10a:	f0ba f8b3 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29b10e:	59a3      	ldr	r3, [r4, r6]
  29b110:	9a03      	ldr	r2, [sp, #12]
  29b112:	681b      	ldr	r3, [r3, #0]
  29b114:	429a      	cmp	r2, r3
  29b116:	d13c      	bne.n	29b192 <_ZN9GSLoading6updateEP12StateMachine+0xf6>
  29b118:	b004      	add	sp, #16
  29b11a:	bc04      	pop	{r2}
  29b11c:	4690      	mov	r8, r2
  29b11e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29b120:	4922      	ldr	r1, [pc, #136]	(29b1ac <_ZN9GSLoading6updateEP12StateMachine+0x110>)
  29b122:	af01      	add	r7, sp, #4
  29b124:	68ea      	ldr	r2, [r5, #12]
  29b126:	1861      	adds	r1, r4, r1
  29b128:	1c38      	adds	r0, r7, #0
  29b12a:	f7e3 eeda 	blx	27eee0 <_stack+0x1feee0>
  29b12e:	f0ba fed5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b132:	1c3a      	adds	r2, r7, #0
  29b134:	2300      	movs	r3, #0
  29b136:	2108      	movs	r1, #8
  29b138:	f0b9 fe66 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  29b13c:	1c29      	adds	r1, r5, #0
  29b13e:	310c      	adds	r1, #12
  29b140:	68a8      	ldr	r0, [r5, #8]
  29b142:	f7fc fc7f 	bl	297a44 <_ZN9GS3DStuff4loadEiRi>
  29b146:	4b1a      	ldr	r3, [pc, #104]	(29b1b0 <_ZN9GSLoading6updateEP12StateMachine+0x114>)
  29b148:	60a8      	str	r0, [r5, #8]
  29b14a:	58e3      	ldr	r3, [r4, r3]
  29b14c:	6818      	ldr	r0, [r3, #0]
  29b14e:	f0cc f875 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29b152:	68ab      	ldr	r3, [r5, #8]
  29b154:	2b10      	cmp	r3, #16
  29b156:	d1be      	bne.n	29b0d6 <_ZN9GSLoading6updateEP12StateMachine+0x3a>
  29b158:	4b16      	ldr	r3, [pc, #88]	(29b1b4 <_ZN9GSLoading6updateEP12StateMachine+0x118>)
  29b15a:	2200      	movs	r2, #0
  29b15c:	4640      	mov	r0, r8
  29b15e:	58e3      	ldr	r3, [r4, r3]
  29b160:	701a      	strb	r2, [r3, #0]
  29b162:	f7ff ff83 	bl	29b06c <_ZN12StateMachine11switchStateI8GSSplashEEPT_v>
  29b166:	e7b6      	b.n	29b0d6 <_ZN9GSLoading6updateEP12StateMachine+0x3a>
  29b168:	2201      	movs	r2, #1
  29b16a:	701a      	strb	r2, [r3, #0]
  29b16c:	4b10      	ldr	r3, [pc, #64]	(29b1b0 <_ZN9GSLoading6updateEP12StateMachine+0x114>)
  29b16e:	58e3      	ldr	r3, [r4, r3]
  29b170:	6818      	ldr	r0, [r3, #0]
  29b172:	f0cc f863 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29b176:	f0ba feb1 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b17a:	f0b9 fe05 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29b17e:	4b0e      	ldr	r3, [pc, #56]	(29b1b8 <_ZN9GSLoading6updateEP12StateMachine+0x11c>)
  29b180:	58e3      	ldr	r3, [r4, r3]
  29b182:	681a      	ldr	r2, [r3, #0]
  29b184:	2321      	movs	r3, #33
  29b186:	54d7      	strb	r7, [r2, r3]
  29b188:	4a0c      	ldr	r2, [pc, #48]	(29b1bc <_ZN9GSLoading6updateEP12StateMachine+0x120>)
  29b18a:	58a2      	ldr	r2, [r4, r2]
  29b18c:	6812      	ldr	r2, [r2, #0]
  29b18e:	54d7      	strb	r7, [r2, r3]
  29b190:	e795      	b.n	29b0be <_ZN9GSLoading6updateEP12StateMachine+0x22>
  29b192:	f7e3 eb5e 	blx	27e850 <_stack+0x1fe850>
  29b196:	46c0      	nop			(mov r8, r8)
  29b198:	003d8adc 	.word	0x003d8adc
  29b19c:	00002ec8 	.word	0x00002ec8
  29b1a0:	000025e0 	.word	0x000025e0
  29b1a4:	00006002 	.word	0x00006002
  29b1a8:	00001728 	.word	0x00001728
  29b1ac:	fff45214 	.word	0xfff45214
  29b1b0:	00000554 	.word	0x00000554
  29b1b4:	00002eb4 	.word	0x00002eb4
  29b1b8:	000019ac 	.word	0x000019ac
  29b1bc:	00000f60 	.word	0x00000f60
