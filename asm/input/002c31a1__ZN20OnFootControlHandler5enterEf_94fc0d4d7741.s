/* _ZN20OnFootControlHandler5enterEf
 * OnFootControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46219
 * Address: 0x002c31a1  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46219
 * Status: analysis listing
 */

002c31a0 <_ZN20OnFootControlHandler5enterEf>:
  2c31a0:	b570      	push	{r4, r5, r6, lr}
  2c31a2:	b082      	sub	sp, #8
  2c31a4:	1c05      	adds	r5, r0, #0
  2c31a6:	1c0e      	adds	r6, r1, #0
  2c31a8:	f7bf f92e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c31ac:	4b16      	ldr	r3, [pc, #88]	(2c3208 <_ZN20OnFootControlHandler5enterEf+0x68>)
  2c31ae:	4c17      	ldr	r4, [pc, #92]	(2c320c <_ZN20OnFootControlHandler5enterEf+0x6c>)
  2c31b0:	58c3      	ldr	r3, [r0, r3]
  2c31b2:	447c      	add	r4, pc
  2c31b4:	7e9b      	ldrb	r3, [r3, #26]
  2c31b6:	2b00      	cmp	r3, #0
  2c31b8:	d115      	bne.n	2c31e6 <_ZN20OnFootControlHandler5enterEf+0x46>
  2c31ba:	6868      	ldr	r0, [r5, #4]
  2c31bc:	6902      	ldr	r2, [r0, #16]
  2c31be:	2a00      	cmp	r2, #0
  2c31c0:	d00b      	beq.n	2c31da <_ZN20OnFootControlHandler5enterEf+0x3a>
  2c31c2:	238e      	movs	r3, #142
  2c31c4:	005b      	lsls	r3, r3, #1
  2c31c6:	58d3      	ldr	r3, [r2, r3]
  2c31c8:	07da      	lsls	r2, r3, #31
  2c31ca:	d506      	bpl.n	2c31da <_ZN20OnFootControlHandler5enterEf+0x3a>
  2c31cc:	4b10      	ldr	r3, [pc, #64]	(2c3210 <_ZN20OnFootControlHandler5enterEf+0x70>)
  2c31ce:	58e3      	ldr	r3, [r4, r3]
  2c31d0:	6818      	ldr	r0, [r3, #0]
  2c31d2:	f7f3 fb1f 	bl	2b6814 <_ZN11CHudManager7walkingEv>
  2c31d6:	b002      	add	sp, #8
  2c31d8:	bd70      	pop	{r4, r5, r6, pc}
  2c31da:	3804      	subs	r0, #4
  2c31dc:	6803      	ldr	r3, [r0, #0]
  2c31de:	2100      	movs	r1, #0
  2c31e0:	6b5b      	ldr	r3, [r3, #52]
  2c31e2:	4798      	blx	r3
  2c31e4:	e7f2      	b.n	2c31cc <_ZN20OnFootControlHandler5enterEf+0x2c>
  2c31e6:	f08d fe41 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c31ea:	4b0a      	ldr	r3, [pc, #40]	(2c3214 <_ZN20OnFootControlHandler5enterEf+0x74>)
  2c31ec:	58e3      	ldr	r3, [r4, r3]
  2c31ee:	681b      	ldr	r3, [r3, #0]
  2c31f0:	1d1a      	adds	r2, r3, #4
  2c31f2:	1e59      	subs	r1, r3, #1
  2c31f4:	418b      	sbcs	r3, r1
  2c31f6:	425b      	negs	r3, r3
  2c31f8:	401a      	ands	r2, r3
  2c31fa:	2300      	movs	r3, #0
  2c31fc:	9300      	str	r3, [sp, #0]
  2c31fe:	2100      	movs	r1, #0
  2c3200:	1c33      	adds	r3, r6, #0
  2c3202:	f08d fbd1 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2c3206:	e7e1      	b.n	2c31cc <_ZN20OnFootControlHandler5enterEf+0x2c>
  2c3208:	000179e4 	.word	0x000179e4
  2c320c:	003b09d2 	.word	0x003b09d2
  2c3210:	000034a4 	.word	0x000034a4
  2c3214:	00002844 	.word	0x00002844
