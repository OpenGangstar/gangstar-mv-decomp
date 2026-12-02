/* _ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings
 * CarSounds::AddTurboSounds(TurboSoundSettings*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49649
 * Address: 0x0036b0d5  Size: 0x240
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49649
 * Status: analysis listing
 */

0036b0d4 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings>:
  36b0d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  36b0d6:	465f      	mov	r7, fp
  36b0d8:	4656      	mov	r6, sl
  36b0da:	464d      	mov	r5, r9
  36b0dc:	4644      	mov	r4, r8
  36b0de:	b4f0      	push	{r4, r5, r6, r7}
  36b0e0:	4a84      	ldr	r2, [pc, #528]	(36b2f4 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x220>)
  36b0e2:	b083      	sub	sp, #12
  36b0e4:	1c04      	adds	r4, r0, #0
  36b0e6:	447a      	add	r2, pc
  36b0e8:	9201      	str	r2, [sp, #4]
  36b0ea:	7903      	ldrb	r3, [r0, #4]
  36b0ec:	1c0d      	adds	r5, r1, #0
  36b0ee:	2b00      	cmp	r3, #0
  36b0f0:	d100      	bne.n	36b0f4 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x20>
  36b0f2:	e0b0      	b.n	36b256 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x182>
  36b0f4:	23f4      	movs	r3, #244
  36b0f6:	005b      	lsls	r3, r3, #1
  36b0f8:	2201      	movs	r2, #1
  36b0fa:	54c2      	strb	r2, [r0, r3]
  36b0fc:	780f      	ldrb	r7, [r1, #0]
  36b0fe:	4b7e      	ldr	r3, [pc, #504]	(36b2f8 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x224>)
  36b100:	54e7      	strb	r7, [r4, r3]
  36b102:	2f00      	cmp	r7, #0
  36b104:	d000      	beq.n	36b108 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x34>
  36b106:	e0ad      	b.n	36b264 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x190>
  36b108:	69c2      	ldr	r2, [r0, #28]
  36b10a:	23f6      	movs	r3, #246
  36b10c:	005b      	lsls	r3, r3, #1
  36b10e:	2181      	movs	r1, #129
  36b110:	50c2      	str	r2, [r0, r3]
  36b112:	008a      	lsls	r2, r1, #2
  36b114:	6980      	ldr	r0, [r0, #24]
  36b116:	4690      	mov	r8, r2
  36b118:	f713 ee3a 	blx	27ed90 <_stack+0x1fed90>
  36b11c:	4977      	ldr	r1, [pc, #476]	(36b2fc <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x228>)
  36b11e:	4682      	mov	sl, r0
  36b120:	f714 e834 	blx	27f18c <_stack+0x1ff18c>
  36b124:	f713 ec36 	blx	27e994 <_stack+0x1fe994>
  36b128:	2683      	movs	r6, #131
  36b12a:	4643      	mov	r3, r8
  36b12c:	00b1      	lsls	r1, r6, #2
  36b12e:	50e0      	str	r0, [r4, r3]
  36b130:	4688      	mov	r8, r1
  36b132:	4650      	mov	r0, sl
  36b134:	4972      	ldr	r1, [pc, #456]	(36b300 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x22c>)
  36b136:	f714 e82a 	blx	27f18c <_stack+0x1ff18c>
  36b13a:	f713 ec2c 	blx	27e994 <_stack+0x1fe994>
  36b13e:	4642      	mov	r2, r8
  36b140:	50a0      	str	r0, [r4, r2]
  36b142:	2384      	movs	r3, #132
  36b144:	496f      	ldr	r1, [pc, #444]	(36b304 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x230>)
  36b146:	4650      	mov	r0, sl
  36b148:	009e      	lsls	r6, r3, #2
  36b14a:	f714 e820 	blx	27f18c <_stack+0x1ff18c>
  36b14e:	f713 ec22 	blx	27e994 <_stack+0x1fe994>
  36b152:	69a2      	ldr	r2, [r4, #24]
  36b154:	2388      	movs	r3, #136
  36b156:	009b      	lsls	r3, r3, #2
  36b158:	50e2      	str	r2, [r4, r3]
  36b15a:	2389      	movs	r3, #137
  36b15c:	009b      	lsls	r3, r3, #2
  36b15e:	51a0      	str	r0, [r4, r6]
  36b160:	50e7      	str	r7, [r4, r3]
  36b162:	692a      	ldr	r2, [r5, #16]
  36b164:	23fc      	movs	r3, #252
  36b166:	005b      	lsls	r3, r3, #1
  36b168:	50e2      	str	r2, [r4, r3]
  36b16a:	2101      	movs	r1, #1
  36b16c:	23fe      	movs	r3, #254
  36b16e:	424a      	negs	r2, r1
  36b170:	005b      	lsls	r3, r3, #1
  36b172:	50e2      	str	r2, [r4, r3]
  36b174:	20fe      	movs	r0, #254
  36b176:	6969      	ldr	r1, [r5, #20]
  36b178:	0580      	lsls	r0, r0, #22
  36b17a:	4690      	mov	r8, r2
  36b17c:	f713 eb92 	blx	27e8a4 <_stack+0x1fe8a4>
  36b180:	2780      	movs	r7, #128
  36b182:	00bf      	lsls	r7, r7, #2
  36b184:	51e0      	str	r0, [r4, r7]
  36b186:	69ea      	ldr	r2, [r5, #28]
  36b188:	2382      	movs	r3, #130
  36b18a:	009b      	lsls	r3, r3, #2
  36b18c:	50e2      	str	r2, [r4, r3]
  36b18e:	6aaa      	ldr	r2, [r5, #40]
  36b190:	2385      	movs	r3, #133
  36b192:	009b      	lsls	r3, r3, #2
  36b194:	50e2      	str	r2, [r4, r3]
  36b196:	2386      	movs	r3, #134
  36b198:	009b      	lsls	r3, r3, #2
  36b19a:	4646      	mov	r6, r8
  36b19c:	50e6      	str	r6, [r4, r3]
  36b19e:	6aea      	ldr	r2, [r5, #44]
  36b1a0:	2387      	movs	r3, #135
  36b1a2:	009b      	lsls	r3, r3, #2
  36b1a4:	50e2      	str	r2, [r4, r3]
  36b1a6:	4958      	ldr	r1, [pc, #352]	(36b308 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x234>)
  36b1a8:	9a01      	ldr	r2, [sp, #4]
  36b1aa:	6ba8      	ldr	r0, [r5, #56]
  36b1ac:	468b      	mov	fp, r1
  36b1ae:	4691      	mov	r9, r2
  36b1b0:	278a      	movs	r7, #138
  36b1b2:	00bf      	lsls	r7, r7, #2
  36b1b4:	44d9      	add	r9, fp
  36b1b6:	22da      	movs	r2, #218
  36b1b8:	51e0      	str	r0, [r4, r7]
  36b1ba:	4649      	mov	r1, r9
  36b1bc:	0052      	lsls	r2, r2, #1
  36b1be:	2302      	movs	r3, #2
  36b1c0:	0080      	lsls	r0, r0, #2
  36b1c2:	f716 f9ad 	bl	281520 <_Z11CustomAllocjPKcii>
  36b1c6:	238b      	movs	r3, #139
  36b1c8:	009e      	lsls	r6, r3, #2
  36b1ca:	51a0      	str	r0, [r4, r6]
  36b1cc:	59e0      	ldr	r0, [r4, r7]
  36b1ce:	4649      	mov	r1, r9
  36b1d0:	4a4e      	ldr	r2, [pc, #312]	(36b30c <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x238>)
  36b1d2:	0080      	lsls	r0, r0, #2
  36b1d4:	2302      	movs	r3, #2
  36b1d6:	f716 f9a3 	bl	281520 <_Z11CustomAllocjPKcii>
  36b1da:	59e2      	ldr	r2, [r4, r7]
  36b1dc:	218c      	movs	r1, #140
  36b1de:	0089      	lsls	r1, r1, #2
  36b1e0:	46b2      	mov	sl, r6
  36b1e2:	5060      	str	r0, [r4, r1]
  36b1e4:	2a00      	cmp	r2, #0
  36b1e6:	dd10      	ble.n	36b20a <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x136>
  36b1e8:	2300      	movs	r3, #0
  36b1ea:	1c08      	adds	r0, r1, #0
  36b1ec:	4651      	mov	r1, sl
  36b1ee:	5861      	ldr	r1, [r4, r1]
  36b1f0:	6bee      	ldr	r6, [r5, #60]
  36b1f2:	009a      	lsls	r2, r3, #2
  36b1f4:	4689      	mov	r9, r1
  36b1f6:	58b1      	ldr	r1, [r6, r2]
  36b1f8:	464e      	mov	r6, r9
  36b1fa:	3301      	adds	r3, #1
  36b1fc:	50b1      	str	r1, [r6, r2]
  36b1fe:	5821      	ldr	r1, [r4, r0]
  36b200:	4646      	mov	r6, r8
  36b202:	508e      	str	r6, [r1, r2]
  36b204:	59e2      	ldr	r2, [r4, r7]
  36b206:	429a      	cmp	r2, r3
  36b208:	dcf0      	bgt.n	36b1ec <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x118>
  36b20a:	1c57      	adds	r7, r2, #1
  36b20c:	9a01      	ldr	r2, [sp, #4]
  36b20e:	2302      	movs	r3, #2
  36b210:	00b8      	lsls	r0, r7, #2
  36b212:	1c11      	adds	r1, r2, #0
  36b214:	4459      	add	r1, fp
  36b216:	4a3e      	ldr	r2, [pc, #248]	(36b310 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x23c>)
  36b218:	f716 f982 	bl	281520 <_Z11CustomAllocjPKcii>
  36b21c:	268d      	movs	r6, #141
  36b21e:	00b6      	lsls	r6, r6, #2
  36b220:	51a0      	str	r0, [r4, r6]
  36b222:	7a2a      	ldrb	r2, [r5, #8]
  36b224:	23f8      	movs	r3, #248
  36b226:	005b      	lsls	r3, r3, #1
  36b228:	54e2      	strb	r2, [r4, r3]
  36b22a:	2a00      	cmp	r2, #0
  36b22c:	d033      	beq.n	36b296 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x1c2>
  36b22e:	68ea      	ldr	r2, [r5, #12]
  36b230:	23fa      	movs	r3, #250
  36b232:	005b      	lsls	r3, r3, #1
  36b234:	50e2      	str	r2, [r4, r3]
  36b236:	2f00      	cmp	r7, #0
  36b238:	dd09      	ble.n	36b24e <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x17a>
  36b23a:	2300      	movs	r3, #0
  36b23c:	e000      	b.n	36b240 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x16c>
  36b23e:	59a0      	ldr	r0, [r4, r6]
  36b240:	6c29      	ldr	r1, [r5, #64]
  36b242:	009a      	lsls	r2, r3, #2
  36b244:	3301      	adds	r3, #1
  36b246:	5889      	ldr	r1, [r1, r2]
  36b248:	5081      	str	r1, [r0, r2]
  36b24a:	42bb      	cmp	r3, r7
  36b24c:	d1f7      	bne.n	36b23e <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x16a>
  36b24e:	6c6a      	ldr	r2, [r5, #68]
  36b250:	238e      	movs	r3, #142
  36b252:	009b      	lsls	r3, r3, #2
  36b254:	50e2      	str	r2, [r4, r3]
  36b256:	b003      	add	sp, #12
  36b258:	bc3c      	pop	{r2, r3, r4, r5}
  36b25a:	4690      	mov	r8, r2
  36b25c:	4699      	mov	r9, r3
  36b25e:	46a2      	mov	sl, r4
  36b260:	46ab      	mov	fp, r5
  36b262:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36b264:	684a      	ldr	r2, [r1, #4]
  36b266:	23f6      	movs	r3, #246
  36b268:	005b      	lsls	r3, r3, #1
  36b26a:	50c2      	str	r2, [r0, r3]
  36b26c:	6a0a      	ldr	r2, [r1, #32]
  36b26e:	2383      	movs	r3, #131
  36b270:	009b      	lsls	r3, r3, #2
  36b272:	50c2      	str	r2, [r0, r3]
  36b274:	6a4a      	ldr	r2, [r1, #36]
  36b276:	2384      	movs	r3, #132
  36b278:	009b      	lsls	r3, r3, #2
  36b27a:	50c2      	str	r2, [r0, r3]
  36b27c:	698a      	ldr	r2, [r1, #24]
  36b27e:	2381      	movs	r3, #129
  36b280:	009b      	lsls	r3, r3, #2
  36b282:	50c2      	str	r2, [r0, r3]
  36b284:	6b0a      	ldr	r2, [r1, #48]
  36b286:	2388      	movs	r3, #136
  36b288:	009b      	lsls	r3, r3, #2
  36b28a:	50c2      	str	r2, [r0, r3]
  36b28c:	6b4a      	ldr	r2, [r1, #52]
  36b28e:	2389      	movs	r3, #137
  36b290:	009b      	lsls	r3, r3, #2
  36b292:	50c2      	str	r2, [r0, r3]
  36b294:	e765      	b.n	36b162 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x8e>
  36b296:	69e1      	ldr	r1, [r4, #28]
  36b298:	23fa      	movs	r3, #250
  36b29a:	005b      	lsls	r3, r3, #1
  36b29c:	50e1      	str	r1, [r4, r3]
  36b29e:	238a      	movs	r3, #138
  36b2a0:	6002      	str	r2, [r0, #0]
  36b2a2:	009b      	lsls	r3, r3, #2
  36b2a4:	58e1      	ldr	r1, [r4, r3]
  36b2a6:	59a2      	ldr	r2, [r4, r6]
  36b2a8:	69a0      	ldr	r0, [r4, #24]
  36b2aa:	0089      	lsls	r1, r1, #2
  36b2ac:	5088      	str	r0, [r1, r2]
  36b2ae:	69a0      	ldr	r0, [r4, #24]
  36b2b0:	58e7      	ldr	r7, [r4, r3]
  36b2b2:	f713 ed6e 	blx	27ed90 <_stack+0x1fed90>
  36b2b6:	4680      	mov	r8, r0
  36b2b8:	1c38      	adds	r0, r7, #0
  36b2ba:	f713 ed6a 	blx	27ed90 <_stack+0x1fed90>
  36b2be:	1c01      	adds	r1, r0, #0
  36b2c0:	4640      	mov	r0, r8
  36b2c2:	f713 eef8 	blx	27f0b4 <_stack+0x1ff0b4>
  36b2c6:	f713 eb66 	blx	27e994 <_stack+0x1fe994>
  36b2ca:	1e7b      	subs	r3, r7, #1
  36b2cc:	2b00      	cmp	r3, #0
  36b2ce:	d0be      	beq.n	36b24e <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x17a>
  36b2d0:	009a      	lsls	r2, r3, #2
  36b2d2:	00bf      	lsls	r7, r7, #2
  36b2d4:	46b4      	mov	ip, r6
  36b2d6:	4666      	mov	r6, ip
  36b2d8:	59a1      	ldr	r1, [r4, r6]
  36b2da:	3b01      	subs	r3, #1
  36b2dc:	59ce      	ldr	r6, [r1, r7]
  36b2de:	3f04      	subs	r7, #4
  36b2e0:	1a36      	subs	r6, r6, r0
  36b2e2:	508e      	str	r6, [r1, r2]
  36b2e4:	3a04      	subs	r2, #4
  36b2e6:	2b00      	cmp	r3, #0
  36b2e8:	d1f5      	bne.n	36b2d6 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x202>
  36b2ea:	6c6a      	ldr	r2, [r5, #68]
  36b2ec:	238e      	movs	r3, #142
  36b2ee:	009b      	lsls	r3, r3, #2
  36b2f0:	50e2      	str	r2, [r4, r3]
  36b2f2:	e7b0      	b.n	36b256 <_ZN9CarSounds14AddTurboSoundsEP18TurboSoundSettings+0x182>
  36b2f4:	00308a9e 	.word	0x00308a9e
  36b2f8:	000001e9 	.word	0x000001e9
  36b2fc:	3e99999a 	.word	0x3e99999a
  36b300:	3f19999a 	.word	0x3f19999a
  36b304:	3da3d70a 	.word	0x3da3d70a
  36b308:	fff514b8 	.word	0xfff514b8
  36b30c:	000001b5 	.word	0x000001b5
  36b310:	000001bd 	.word	0x000001bd
