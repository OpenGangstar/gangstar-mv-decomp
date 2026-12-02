/* _ZN4MotoC2Ev
 * Moto::Moto()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55109
 * Address: 0x0034519d  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55109
 * Status: analysis listing
 */

0034519c <_ZN4MotoC2Ev>:
  34519c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34519e:	4647      	mov	r7, r8
  3451a0:	b480      	push	{r7}
  3451a2:	4e45      	ldr	r6, [pc, #276]	(3452b8 <_ZN4MotoC2Ev+0x11c>)
  3451a4:	1c04      	adds	r4, r0, #0
  3451a6:	f003 fe6d 	bl	348e84 <_ZN7VehicleC2Ev>
  3451aa:	4b44      	ldr	r3, [pc, #272]	(3452bc <_ZN4MotoC2Ev+0x120>)
  3451ac:	447e      	add	r6, pc
  3451ae:	2500      	movs	r5, #0
  3451b0:	58f3      	ldr	r3, [r6, r3]
  3451b2:	4943      	ldr	r1, [pc, #268]	(3452c0 <_ZN4MotoC2Ev+0x124>)
  3451b4:	2090      	movs	r0, #144
  3451b6:	1c1a      	adds	r2, r3, #0
  3451b8:	33a9      	adds	r3, #169
  3451ba:	33ff      	adds	r3, #255
  3451bc:	62e3      	str	r3, [r4, #44]
  3451be:	4b41      	ldr	r3, [pc, #260]	(3452c4 <_ZN4MotoC2Ev+0x128>)
  3451c0:	3208      	adds	r2, #8
  3451c2:	6022      	str	r2, [r4, #0]
  3451c4:	50e5      	str	r5, [r4, r3]
  3451c6:	2384      	movs	r3, #132
  3451c8:	00db      	lsls	r3, r3, #3
  3451ca:	50e5      	str	r5, [r4, r3]
  3451cc:	2385      	movs	r3, #133
  3451ce:	00db      	lsls	r3, r3, #3
  3451d0:	50e5      	str	r5, [r4, r3]
  3451d2:	4b3d      	ldr	r3, [pc, #244]	(3452c8 <_ZN4MotoC2Ev+0x12c>)
  3451d4:	22fc      	movs	r2, #252
  3451d6:	0592      	lsls	r2, r2, #22
  3451d8:	50e5      	str	r5, [r4, r3]
  3451da:	3308      	adds	r3, #8
  3451dc:	50e5      	str	r5, [r4, r3]
  3451de:	2387      	movs	r3, #135
  3451e0:	00db      	lsls	r3, r3, #3
  3451e2:	50e5      	str	r5, [r4, r3]
  3451e4:	4b39      	ldr	r3, [pc, #228]	(3452cc <_ZN4MotoC2Ev+0x130>)
  3451e6:	50e5      	str	r5, [r4, r3]
  3451e8:	2389      	movs	r3, #137
  3451ea:	00db      	lsls	r3, r3, #3
  3451ec:	50e2      	str	r2, [r4, r3]
  3451ee:	4a38      	ldr	r2, [pc, #224]	(3452d0 <_ZN4MotoC2Ev+0x134>)
  3451f0:	4b38      	ldr	r3, [pc, #224]	(3452d4 <_ZN4MotoC2Ev+0x138>)
  3451f2:	50e2      	str	r2, [r4, r3]
  3451f4:	228a      	movs	r2, #138
  3451f6:	2300      	movs	r3, #0
  3451f8:	00d2      	lsls	r2, r2, #3
  3451fa:	54a3      	strb	r3, [r4, r2]
  3451fc:	2201      	movs	r2, #1
  3451fe:	4252      	negs	r2, r2
  345200:	5062      	str	r2, [r4, r1]
  345202:	228b      	movs	r2, #139
  345204:	00d2      	lsls	r2, r2, #3
  345206:	54a3      	strb	r3, [r4, r2]
  345208:	228c      	movs	r2, #140
  34520a:	00d2      	lsls	r2, r2, #3
  34520c:	4932      	ldr	r1, [pc, #200]	(3452d8 <_ZN4MotoC2Ev+0x13c>)
  34520e:	50a3      	str	r3, [r4, r2]
  345210:	226c      	movs	r2, #108
  345212:	54a3      	strb	r3, [r4, r2]
  345214:	2202      	movs	r2, #2
  345216:	2384      	movs	r3, #132
  345218:	50e2      	str	r2, [r4, r3]
  34521a:	1871      	adds	r1, r6, r1
  34521c:	223e      	movs	r2, #62
  34521e:	2302      	movs	r3, #2
  345220:	f73c f97e 	bl	281520 <_Z11CustomAllocjPKcii>
  345224:	1c06      	adds	r6, r0, #0
  345226:	1c03      	adds	r3, r0, #0
  345228:	3690      	adds	r6, #144
  34522a:	2200      	movs	r2, #0
  34522c:	1c19      	adds	r1, r3, #0
  34522e:	601a      	str	r2, [r3, #0]
  345230:	605a      	str	r2, [r3, #4]
  345232:	721a      	strb	r2, [r3, #8]
  345234:	60dd      	str	r5, [r3, #12]
  345236:	611d      	str	r5, [r3, #16]
  345238:	615d      	str	r5, [r3, #20]
  34523a:	619d      	str	r5, [r3, #24]
  34523c:	61dd      	str	r5, [r3, #28]
  34523e:	621d      	str	r5, [r3, #32]
  345240:	625d      	str	r5, [r3, #36]
  345242:	629d      	str	r5, [r3, #40]
  345244:	62dd      	str	r5, [r3, #44]
  345246:	631d      	str	r5, [r3, #48]
  345248:	3134      	adds	r1, #52
  34524a:	639d      	str	r5, [r3, #56]
  34524c:	63dd      	str	r5, [r3, #60]
  34524e:	641d      	str	r5, [r3, #64]
  345250:	645a      	str	r2, [r3, #68]
  345252:	3348      	adds	r3, #72
  345254:	700a      	strb	r2, [r1, #0]
  345256:	42b3      	cmp	r3, r6
  345258:	d1e8      	bne.n	34522c <_ZN4MotoC2Ev+0x90>
  34525a:	2388      	movs	r3, #136
  34525c:	50e0      	str	r0, [r4, r3]
  34525e:	2384      	movs	r3, #132
  345260:	58e3      	ldr	r3, [r4, r3]
  345262:	2b00      	cmp	r3, #0
  345264:	dd23      	ble.n	3452ae <_ZN4MotoC2Ev+0x112>
  345266:	2634      	movs	r6, #52
  345268:	2788      	movs	r7, #136
  34526a:	46b0      	mov	r8, r6
  34526c:	2100      	movs	r1, #0
  34526e:	2200      	movs	r2, #0
  345270:	2300      	movs	r3, #0
  345272:	2684      	movs	r6, #132
  345274:	46bc      	mov	ip, r7
  345276:	e001      	b.n	34527c <_ZN4MotoC2Ev+0xe0>
  345278:	4667      	mov	r7, ip
  34527a:	59e0      	ldr	r0, [r4, r7]
  34527c:	1840      	adds	r0, r0, r1
  34527e:	4647      	mov	r7, r8
  345280:	6003      	str	r3, [r0, #0]
  345282:	6043      	str	r3, [r0, #4]
  345284:	7203      	strb	r3, [r0, #8]
  345286:	60c5      	str	r5, [r0, #12]
  345288:	6105      	str	r5, [r0, #16]
  34528a:	6145      	str	r5, [r0, #20]
  34528c:	6185      	str	r5, [r0, #24]
  34528e:	61c5      	str	r5, [r0, #28]
  345290:	6205      	str	r5, [r0, #32]
  345292:	6245      	str	r5, [r0, #36]
  345294:	6285      	str	r5, [r0, #40]
  345296:	62c5      	str	r5, [r0, #44]
  345298:	6305      	str	r5, [r0, #48]
  34529a:	55c3      	strb	r3, [r0, r7]
  34529c:	6405      	str	r5, [r0, #64]
  34529e:	63c5      	str	r5, [r0, #60]
  3452a0:	6385      	str	r5, [r0, #56]
  3452a2:	6443      	str	r3, [r0, #68]
  3452a4:	59a0      	ldr	r0, [r4, r6]
  3452a6:	3201      	adds	r2, #1
  3452a8:	3148      	adds	r1, #72
  3452aa:	4290      	cmp	r0, r2
  3452ac:	dce4      	bgt.n	345278 <_ZN4MotoC2Ev+0xdc>
  3452ae:	1c20      	adds	r0, r4, #0
  3452b0:	bc04      	pop	{r2}
  3452b2:	4690      	mov	r8, r2
  3452b4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3452b6:	46c0      	nop			(mov r8, r8)
  3452b8:	0032e9d8 	.word	0x0032e9d8
  3452bc:	000026f0 	.word	0x000026f0
  3452c0:	00000454 	.word	0x00000454
  3452c4:	0000041c 	.word	0x0000041c
  3452c8:	0000042c 	.word	0x0000042c
  3452cc:	00000444 	.word	0x00000444
  3452d0:	3f19999a 	.word	0x3f19999a
  3452d4:	0000044c 	.word	0x0000044c
  3452d8:	fff4e8c8 	.word	0xfff4e8c8
