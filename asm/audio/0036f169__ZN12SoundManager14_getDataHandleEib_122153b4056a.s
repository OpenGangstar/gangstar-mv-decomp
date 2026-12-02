/* _ZN12SoundManager14_getDataHandleEib
 * SoundManager::_getDataHandle(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68850
 * Address: 0x0036f169  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68850
 * Status: analysis listing
 */

0036f168 <_ZN12SoundManager14_getDataHandleEib>:
  36f168:	b5f0      	push	{r4, r5, r6, r7, lr}
  36f16a:	465f      	mov	r7, fp
  36f16c:	4656      	mov	r6, sl
  36f16e:	464d      	mov	r5, r9
  36f170:	4644      	mov	r4, r8
  36f172:	b4f0      	push	{r4, r5, r6, r7}
  36f174:	b08d      	sub	sp, #52
  36f176:	4682      	mov	sl, r0
  36f178:	1c0e      	adds	r6, r1, #0
  36f17a:	1c08      	adds	r0, r1, #0
  36f17c:	1c11      	adds	r1, r2, #0
  36f17e:	1c17      	adds	r7, r2, #0
  36f180:	469b      	mov	fp, r3
  36f182:	f7ff f8f9 	bl	36e378 <_ZN12SoundManager9_getResIdEi>
  36f186:	4c4b      	ldr	r4, [pc, #300]	(36f2b4 <_ZN12SoundManager14_getDataHandleEib+0x14c>)
  36f188:	4b4b      	ldr	r3, [pc, #300]	(36f2b8 <_ZN12SoundManager14_getDataHandleEib+0x150>)
  36f18a:	1c01      	adds	r1, r0, #0
  36f18c:	447c      	add	r4, pc
  36f18e:	58e3      	ldr	r3, [r4, r3]
  36f190:	6818      	ldr	r0, [r3, #0]
  36f192:	f712 fbb7 	bl	281904 <_ZN11FileManager11_GetDvdNameEi>
  36f196:	4949      	ldr	r1, [pc, #292]	(36f2bc <_ZN12SoundManager14_getDataHandleEib+0x154>)
  36f198:	1c05      	adds	r5, r0, #0
  36f19a:	1861      	adds	r1, r4, r1
  36f19c:	f70f ef36 	blx	27f00c <_stack+0x1ff00c>
  36f1a0:	2800      	cmp	r0, #0
  36f1a2:	d006      	beq.n	36f1b2 <_ZN12SoundManager14_getDataHandleEib+0x4a>
  36f1a4:	4946      	ldr	r1, [pc, #280]	(36f2c0 <_ZN12SoundManager14_getDataHandleEib+0x158>)
  36f1a6:	1c28      	adds	r0, r5, #0
  36f1a8:	1861      	adds	r1, r4, r1
  36f1aa:	f70f ef30 	blx	27f00c <_stack+0x1ff00c>
  36f1ae:	2800      	cmp	r0, #0
  36f1b0:	d06a      	beq.n	36f288 <_ZN12SoundManager14_getDataHandleEib+0x120>
  36f1b2:	4944      	ldr	r1, [pc, #272]	(36f2c4 <_ZN12SoundManager14_getDataHandleEib+0x15c>)
  36f1b4:	1c28      	adds	r0, r5, #0
  36f1b6:	1861      	adds	r1, r4, r1
  36f1b8:	f70f ef28 	blx	27f00c <_stack+0x1ff00c>
  36f1bc:	4680      	mov	r8, r0
  36f1be:	2800      	cmp	r0, #0
  36f1c0:	d050      	beq.n	36f264 <_ZN12SoundManager14_getDataHandleEib+0xfc>
  36f1c2:	00fb      	lsls	r3, r7, #3
  36f1c4:	1bdf      	subs	r7, r3, r7
  36f1c6:	2394      	movs	r3, #148
  36f1c8:	009b      	lsls	r3, r3, #2
  36f1ca:	58f2      	ldr	r2, [r6, r3]
  36f1cc:	2380      	movs	r3, #128
  36f1ce:	041b      	lsls	r3, r3, #16
  36f1d0:	00ff      	lsls	r7, r7, #3
  36f1d2:	51d3      	str	r3, [r2, r7]
  36f1d4:	2304      	movs	r3, #4
  36f1d6:	9301      	str	r3, [sp, #4]
  36f1d8:	f1da f90a 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36f1dc:	465b      	mov	r3, fp
  36f1de:	4681      	mov	r9, r0
  36f1e0:	2b00      	cmp	r3, #0
  36f1e2:	d029      	beq.n	36f238 <_ZN12SoundManager14_getDataHandleEib+0xd0>
  36f1e4:	2494      	movs	r4, #148
  36f1e6:	00a4      	lsls	r4, r4, #2
  36f1e8:	5933      	ldr	r3, [r6, r4]
  36f1ea:	19db      	adds	r3, r3, r7
  36f1ec:	4698      	mov	r8, r3
  36f1ee:	7b1b      	ldrb	r3, [r3, #12]
  36f1f0:	2b00      	cmp	r3, #0
  36f1f2:	d005      	beq.n	36f200 <_ZN12SoundManager14_getDataHandleEib+0x98>
  36f1f4:	4641      	mov	r1, r8
  36f1f6:	3110      	adds	r1, #16
  36f1f8:	4650      	mov	r0, sl
  36f1fa:	f1dd fb8d 	bl	54c918 <_ZN3vox10DataHandleC1ERKS0_>
  36f1fe:	e029      	b.n	36f254 <_ZN12SoundManager14_getDataHandleEib+0xec>
  36f200:	aa02      	add	r2, sp, #8
  36f202:	4693      	mov	fp, r2
  36f204:	1c10      	adds	r0, r2, #0
  36f206:	9b01      	ldr	r3, [sp, #4]
  36f208:	2201      	movs	r2, #1
  36f20a:	1c29      	adds	r1, r5, #0
  36f20c:	f1e1 f88a 	bl	550324 <_ZN3vox8VoxUtils22LoadDataSourceFromFileEPKcii>
  36f210:	4640      	mov	r0, r8
  36f212:	4659      	mov	r1, fp
  36f214:	3010      	adds	r0, #16
  36f216:	f1de fdff 	bl	54de18 <_ZN3vox10DataHandleaSERKS0_>
  36f21a:	4658      	mov	r0, fp
  36f21c:	f1de fe22 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36f220:	5931      	ldr	r1, [r6, r4]
  36f222:	4648      	mov	r0, r9
  36f224:	19c9      	adds	r1, r1, r7
  36f226:	3110      	adds	r1, #16
  36f228:	f1d9 fecc 	bl	548fc4 <_ZN3vox9VoxEngine7IsReadyERNS_10DataHandleE>
  36f22c:	2800      	cmp	r0, #0
  36f22e:	d003      	beq.n	36f238 <_ZN12SoundManager14_getDataHandleEib+0xd0>
  36f230:	5933      	ldr	r3, [r6, r4]
  36f232:	2201      	movs	r2, #1
  36f234:	19db      	adds	r3, r3, r7
  36f236:	731a      	strb	r2, [r3, #12]
  36f238:	2394      	movs	r3, #148
  36f23a:	009b      	lsls	r3, r3, #2
  36f23c:	58f3      	ldr	r3, [r6, r3]
  36f23e:	19db      	adds	r3, r3, r7
  36f240:	4698      	mov	r8, r3
  36f242:	7b1b      	ldrb	r3, [r3, #12]
  36f244:	2b00      	cmp	r3, #0
  36f246:	d1d5      	bne.n	36f1f4 <_ZN12SoundManager14_getDataHandleEib+0x8c>
  36f248:	4650      	mov	r0, sl
  36f24a:	1c29      	adds	r1, r5, #0
  36f24c:	2201      	movs	r2, #1
  36f24e:	9b01      	ldr	r3, [sp, #4]
  36f250:	f1e1 f868 	bl	550324 <_ZN3vox8VoxUtils22LoadDataSourceFromFileEPKcii>
  36f254:	b00d      	add	sp, #52
  36f256:	4650      	mov	r0, sl
  36f258:	bc3c      	pop	{r2, r3, r4, r5}
  36f25a:	4690      	mov	r8, r2
  36f25c:	4699      	mov	r9, r3
  36f25e:	46a2      	mov	sl, r4
  36f260:	46ab      	mov	fp, r5
  36f262:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36f264:	4918      	ldr	r1, [pc, #96]	(36f2c8 <_ZN12SoundManager14_getDataHandleEib+0x160>)
  36f266:	1c28      	adds	r0, r5, #0
  36f268:	1861      	adds	r1, r4, r1
  36f26a:	f70f eed0 	blx	27f00c <_stack+0x1ff00c>
  36f26e:	2800      	cmp	r0, #0
  36f270:	d016      	beq.n	36f2a0 <_ZN12SoundManager14_getDataHandleEib+0x138>
  36f272:	00fb      	lsls	r3, r7, #3
  36f274:	1bdf      	subs	r7, r3, r7
  36f276:	2394      	movs	r3, #148
  36f278:	009b      	lsls	r3, r3, #2
  36f27a:	58f3      	ldr	r3, [r6, r3]
  36f27c:	00ff      	lsls	r7, r7, #3
  36f27e:	4642      	mov	r2, r8
  36f280:	51da      	str	r2, [r3, r7]
  36f282:	2308      	movs	r3, #8
  36f284:	9301      	str	r3, [sp, #4]
  36f286:	e7a7      	b.n	36f1d8 <_ZN12SoundManager14_getDataHandleEib+0x70>
  36f288:	00fb      	lsls	r3, r7, #3
  36f28a:	1bdf      	subs	r7, r3, r7
  36f28c:	2394      	movs	r3, #148
  36f28e:	009b      	lsls	r3, r3, #2
  36f290:	58f2      	ldr	r2, [r6, r3]
  36f292:	2380      	movs	r3, #128
  36f294:	00ff      	lsls	r7, r7, #3
  36f296:	03db      	lsls	r3, r3, #15
  36f298:	51d3      	str	r3, [r2, r7]
  36f29a:	2201      	movs	r2, #1
  36f29c:	9201      	str	r2, [sp, #4]
  36f29e:	e79b      	b.n	36f1d8 <_ZN12SoundManager14_getDataHandleEib+0x70>
  36f2a0:	00fb      	lsls	r3, r7, #3
  36f2a2:	1bdf      	subs	r7, r3, r7
  36f2a4:	2394      	movs	r3, #148
  36f2a6:	009b      	lsls	r3, r3, #2
  36f2a8:	58f3      	ldr	r3, [r6, r3]
  36f2aa:	00ff      	lsls	r7, r7, #3
  36f2ac:	2202      	movs	r2, #2
  36f2ae:	51d8      	str	r0, [r3, r7]
  36f2b0:	9201      	str	r2, [sp, #4]
  36f2b2:	e791      	b.n	36f1d8 <_ZN12SoundManager14_getDataHandleEib+0x70>
  36f2b4:	003049f8 	.word	0x003049f8
  36f2b8:	00002900 	.word	0x00002900
  36f2bc:	fff51828 	.word	0xfff51828
  36f2c0:	fff5182c 	.word	0xfff5182c
  36f2c4:	fff51834 	.word	0xfff51834
  36f2c8:	fff5183c 	.word	0xfff5183c
