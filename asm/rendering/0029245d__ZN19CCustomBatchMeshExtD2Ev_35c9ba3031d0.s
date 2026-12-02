/* _ZN19CCustomBatchMeshExtD2Ev
 * CCustomBatchMeshExt::~CCustomBatchMeshExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61901
 * Address: 0x0029245d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchMeshExt
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61901
 * Status: analysis listing
 */

0029245c <_ZN19CCustomBatchMeshExtD2Ev>:
  29245c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29245e:	4647      	mov	r7, r8
  292460:	b480      	push	{r7}
  292462:	4a1a      	ldr	r2, [pc, #104]	(2924cc <_ZN19CCustomBatchMeshExtD2Ev+0x70>)
  292464:	4b1a      	ldr	r3, [pc, #104]	(2924d0 <_ZN19CCustomBatchMeshExtD2Ev+0x74>)
  292466:	1c06      	adds	r6, r0, #0
  292468:	4690      	mov	r8, r2
  29246a:	44f8      	add	r8, pc
  29246c:	4642      	mov	r2, r8
  29246e:	58d3      	ldr	r3, [r2, r3]
  292470:	3308      	adds	r3, #8
  292472:	6003      	str	r3, [r0, #0]
  292474:	2380      	movs	r3, #128
  292476:	6fc0      	ldr	r0, [r0, #124]
  292478:	58f3      	ldr	r3, [r6, r3]
  29247a:	1a1b      	subs	r3, r3, r0
  29247c:	109b      	asrs	r3, r3, #2
  29247e:	2b00      	cmp	r3, #0
  292480:	d012      	beq.n	2924a8 <_ZN19CCustomBatchMeshExtD2Ev+0x4c>
  292482:	2400      	movs	r4, #0
  292484:	2780      	movs	r7, #128
  292486:	00a3      	lsls	r3, r4, #2
  292488:	58c5      	ldr	r5, [r0, r3]
  29248a:	2d00      	cmp	r5, #0
  29248c:	d006      	beq.n	29249c <_ZN19CCustomBatchMeshExtD2Ev+0x40>
  29248e:	1c28      	adds	r0, r5, #0
  292490:	f7ff ff68 	bl	292364 <_ZN11SSegmentExtD1Ev>
  292494:	1c28      	adds	r0, r5, #0
  292496:	f7fd f863 	bl	28f560 <_ZN11SSegmentExt4FreeEPv>
  29249a:	6ff0      	ldr	r0, [r6, #124]
  29249c:	59f3      	ldr	r3, [r6, r7]
  29249e:	3401      	adds	r4, #1
  2924a0:	1a1b      	subs	r3, r3, r0
  2924a2:	109b      	asrs	r3, r3, #2
  2924a4:	429c      	cmp	r4, r3
  2924a6:	d3ee      	bcc.n	292486 <_ZN19CCustomBatchMeshExtD2Ev+0x2a>
  2924a8:	2800      	cmp	r0, #0
  2924aa:	d002      	beq.n	2924b2 <_ZN19CCustomBatchMeshExtD2Ev+0x56>
  2924ac:	2100      	movs	r1, #0
  2924ae:	f7ee ff83 	bl	2813b8 <_Z10CustomFreePvi>
  2924b2:	4b08      	ldr	r3, [pc, #32]	(2924d4 <_ZN19CCustomBatchMeshExtD2Ev+0x78>)
  2924b4:	4642      	mov	r2, r8
  2924b6:	1c30      	adds	r0, r6, #0
  2924b8:	58d3      	ldr	r3, [r2, r3]
  2924ba:	3308      	adds	r3, #8
  2924bc:	6033      	str	r3, [r6, #0]
  2924be:	f15d fb7d 	bl	3efbbc <_ZN6glitch5scene10CBatchMeshD2Ev>
  2924c2:	1c30      	adds	r0, r6, #0
  2924c4:	bc04      	pop	{r2}
  2924c6:	4690      	mov	r8, r2
  2924c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2924ca:	46c0      	nop			(mov r8, r8)
  2924cc:	003e171a 	.word	0x003e171a
  2924d0:	00002abc 	.word	0x00002abc
  2924d4:	00001650 	.word	0x00001650
