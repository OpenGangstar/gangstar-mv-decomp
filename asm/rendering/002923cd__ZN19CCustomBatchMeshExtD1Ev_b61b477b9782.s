/* _ZN19CCustomBatchMeshExtD1Ev
 * CCustomBatchMeshExt::~CCustomBatchMeshExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64996
 * Address: 0x002923cd  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchMeshExt
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64996
 * Status: analysis listing
 */

002923cc <_ZN19CCustomBatchMeshExtD1Ev>:
  2923cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2923ce:	4647      	mov	r7, r8
  2923d0:	b480      	push	{r7}
  2923d2:	4a1a      	ldr	r2, [pc, #104]	(29243c <_ZN19CCustomBatchMeshExtD1Ev+0x70>)
  2923d4:	4b1a      	ldr	r3, [pc, #104]	(292440 <_ZN19CCustomBatchMeshExtD1Ev+0x74>)
  2923d6:	1c06      	adds	r6, r0, #0
  2923d8:	4690      	mov	r8, r2
  2923da:	44f8      	add	r8, pc
  2923dc:	4642      	mov	r2, r8
  2923de:	58d3      	ldr	r3, [r2, r3]
  2923e0:	3308      	adds	r3, #8
  2923e2:	6003      	str	r3, [r0, #0]
  2923e4:	2380      	movs	r3, #128
  2923e6:	6fc0      	ldr	r0, [r0, #124]
  2923e8:	58f3      	ldr	r3, [r6, r3]
  2923ea:	1a1b      	subs	r3, r3, r0
  2923ec:	109b      	asrs	r3, r3, #2
  2923ee:	2b00      	cmp	r3, #0
  2923f0:	d012      	beq.n	292418 <_ZN19CCustomBatchMeshExtD1Ev+0x4c>
  2923f2:	2400      	movs	r4, #0
  2923f4:	2780      	movs	r7, #128
  2923f6:	00a3      	lsls	r3, r4, #2
  2923f8:	58c5      	ldr	r5, [r0, r3]
  2923fa:	2d00      	cmp	r5, #0
  2923fc:	d006      	beq.n	29240c <_ZN19CCustomBatchMeshExtD1Ev+0x40>
  2923fe:	1c28      	adds	r0, r5, #0
  292400:	f7ff ffb0 	bl	292364 <_ZN11SSegmentExtD1Ev>
  292404:	1c28      	adds	r0, r5, #0
  292406:	f7fd f8ab 	bl	28f560 <_ZN11SSegmentExt4FreeEPv>
  29240a:	6ff0      	ldr	r0, [r6, #124]
  29240c:	59f3      	ldr	r3, [r6, r7]
  29240e:	3401      	adds	r4, #1
  292410:	1a1b      	subs	r3, r3, r0
  292412:	109b      	asrs	r3, r3, #2
  292414:	429c      	cmp	r4, r3
  292416:	d3ee      	bcc.n	2923f6 <_ZN19CCustomBatchMeshExtD1Ev+0x2a>
  292418:	2800      	cmp	r0, #0
  29241a:	d002      	beq.n	292422 <_ZN19CCustomBatchMeshExtD1Ev+0x56>
  29241c:	2100      	movs	r1, #0
  29241e:	f7ee ffcb 	bl	2813b8 <_Z10CustomFreePvi>
  292422:	4b08      	ldr	r3, [pc, #32]	(292444 <_ZN19CCustomBatchMeshExtD1Ev+0x78>)
  292424:	4642      	mov	r2, r8
  292426:	1c30      	adds	r0, r6, #0
  292428:	58d3      	ldr	r3, [r2, r3]
  29242a:	3308      	adds	r3, #8
  29242c:	6033      	str	r3, [r6, #0]
  29242e:	f15d fbc5 	bl	3efbbc <_ZN6glitch5scene10CBatchMeshD2Ev>
  292432:	1c30      	adds	r0, r6, #0
  292434:	bc04      	pop	{r2}
  292436:	4690      	mov	r8, r2
  292438:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29243a:	46c0      	nop			(mov r8, r8)
  29243c:	003e17aa 	.word	0x003e17aa
  292440:	00002abc 	.word	0x00002abc
  292444:	00001650 	.word	0x00001650
