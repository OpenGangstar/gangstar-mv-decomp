/* _ZN9GS3DStuff12forceDespawnEi
 * GS3DStuff::forceDespawn(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54503
 * Address: 0x002900bd  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54503
 * Status: analysis listing
 */

002900bc <_ZN9GS3DStuff12forceDespawnEi>:
  2900bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2900be:	465f      	mov	r7, fp
  2900c0:	4656      	mov	r6, sl
  2900c2:	464d      	mov	r5, r9
  2900c4:	4644      	mov	r4, r8
  2900c6:	b4f0      	push	{r4, r5, r6, r7}
  2900c8:	492a      	ldr	r1, [pc, #168]	(290174 <_ZN9GS3DStuff12forceDespawnEi+0xb8>)
  2900ca:	4a2b      	ldr	r2, [pc, #172]	(290178 <_ZN9GS3DStuff12forceDespawnEi+0xbc>)
  2900cc:	1c04      	adds	r4, r0, #0
  2900ce:	4688      	mov	r8, r1
  2900d0:	44f8      	add	r8, pc
  2900d2:	4640      	mov	r0, r8
  2900d4:	5883      	ldr	r3, [r0, r2]
  2900d6:	b085      	sub	sp, #20
  2900d8:	2100      	movs	r1, #0
  2900da:	6818      	ldr	r0, [r3, #0]
  2900dc:	9201      	str	r2, [sp, #4]
  2900de:	f00d fcbf 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  2900e2:	4b26      	ldr	r3, [pc, #152]	(29017c <_ZN9GS3DStuff12forceDespawnEi+0xc0>)
  2900e4:	4642      	mov	r2, r8
  2900e6:	1c01      	adds	r1, r0, #0
  2900e8:	58d3      	ldr	r3, [r2, r3]
  2900ea:	681f      	ldr	r7, [r3, #0]
  2900ec:	2800      	cmp	r0, #0
  2900ee:	d018      	beq.n	290122 <_ZN9GS3DStuff12forceDespawnEi+0x66>
  2900f0:	4b23      	ldr	r3, [pc, #140]	(290180 <_ZN9GS3DStuff12forceDespawnEi+0xc4>)
  2900f2:	4824      	ldr	r0, [pc, #144]	(290184 <_ZN9GS3DStuff12forceDespawnEi+0xc8>)
  2900f4:	2524      	movs	r5, #36
  2900f6:	58d6      	ldr	r6, [r2, r3]
  2900f8:	23e2      	movs	r3, #226
  2900fa:	00db      	lsls	r3, r3, #3
  2900fc:	22e1      	movs	r2, #225
  2900fe:	9303      	str	r3, [sp, #12]
  290100:	4681      	mov	r9, r0
  290102:	00d3      	lsls	r3, r2, #3
  290104:	2089      	movs	r0, #137
  290106:	2280      	movs	r2, #128
  290108:	469a      	mov	sl, r3
  29010a:	0100      	lsls	r0, r0, #4
  29010c:	0113      	lsls	r3, r2, #4
  29010e:	9002      	str	r0, [sp, #8]
  290110:	469b      	mov	fp, r3
  290112:	5d4b      	ldrb	r3, [r1, r5]
  290114:	56f3      	ldrsb	r3, [r6, r3]
  290116:	429c      	cmp	r4, r3
  290118:	d00a      	beq.n	290130 <_ZN9GS3DStuff12forceDespawnEi+0x74>
  29011a:	1c0b      	adds	r3, r1, #0
  29011c:	68d9      	ldr	r1, [r3, #12]
  29011e:	2900      	cmp	r1, #0
  290120:	d1f7      	bne.n	290112 <_ZN9GS3DStuff12forceDespawnEi+0x56>
  290122:	b005      	add	sp, #20
  290124:	bc3c      	pop	{r2, r3, r4, r5}
  290126:	4690      	mov	r8, r2
  290128:	4699      	mov	r9, r3
  29012a:	46a2      	mov	sl, r4
  29012c:	46ab      	mov	fp, r5
  29012e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290130:	69cb      	ldr	r3, [r1, #28]
  290132:	2b00      	cmp	r3, #0
  290134:	d017      	beq.n	290166 <_ZN9GS3DStuff12forceDespawnEi+0xaa>
  290136:	888b      	ldrh	r3, [r1, #4]
  290138:	4658      	mov	r0, fp
  29013a:	4203      	tst	r3, r0
  29013c:	d0ed      	beq.n	29011a <_ZN9GS3DStuff12forceDespawnEi+0x5e>
  29013e:	9803      	ldr	r0, [sp, #12]
  290140:	583b      	ldr	r3, [r7, r0]
  290142:	428b      	cmp	r3, r1
  290144:	d0ea      	beq.n	29011c <_ZN9GS3DStuff12forceDespawnEi+0x60>
  290146:	464a      	mov	r2, r9
  290148:	58bb      	ldr	r3, [r7, r2]
  29014a:	428b      	cmp	r3, r1
  29014c:	d0e6      	beq.n	29011c <_ZN9GS3DStuff12forceDespawnEi+0x60>
  29014e:	4650      	mov	r0, sl
  290150:	583b      	ldr	r3, [r7, r0]
  290152:	428b      	cmp	r3, r1
  290154:	d0e2      	beq.n	29011c <_ZN9GS3DStuff12forceDespawnEi+0x60>
  290156:	9801      	ldr	r0, [sp, #4]
  290158:	4642      	mov	r2, r8
  29015a:	5813      	ldr	r3, [r2, r0]
  29015c:	6818      	ldr	r0, [r3, #0]
  29015e:	f00d fc0d 	bl	29d97c <_ZN17GameObjectManager7despawnEP11LevelObject>
  290162:	1c01      	adds	r1, r0, #0
  290164:	e7db      	b.n	29011e <_ZN9GS3DStuff12forceDespawnEi+0x62>
  290166:	888b      	ldrh	r3, [r1, #4]
  290168:	9a02      	ldr	r2, [sp, #8]
  29016a:	4213      	tst	r3, r2
  29016c:	d1e7      	bne.n	29013e <_ZN9GS3DStuff12forceDespawnEi+0x82>
  29016e:	1c0b      	adds	r3, r1, #0
  290170:	e7d4      	b.n	29011c <_ZN9GS3DStuff12forceDespawnEi+0x60>
  290172:	46c0      	nop			(mov r8, r8)
  290174:	003e3ab4 	.word	0x003e3ab4
  290178:	00001b6c 	.word	0x00001b6c
  29017c:	00002844 	.word	0x00002844
  290180:	000005a4 	.word	0x000005a4
  290184:	00000704 	.word	0x00000704
