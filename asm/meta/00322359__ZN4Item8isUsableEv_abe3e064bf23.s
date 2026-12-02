/* _ZN4Item8isUsableEv
 * Item::isUsable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50459
 * Address: 0x00322359  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50459
 * Status: analysis listing
 */

00322358 <_ZN4Item8isUsableEv>:
  322358:	b570      	push	{r4, r5, r6, lr}
  32235a:	4b1c      	ldr	r3, [pc, #112]	(3223cc <_ZN4Item8isUsableEv+0x74>)
  32235c:	6d02      	ldr	r2, [r0, #80]
  32235e:	2000      	movs	r0, #0
  322360:	447b      	add	r3, pc
  322362:	2a0f      	cmp	r2, #15
  322364:	d80a      	bhi.n	32237c <_ZN4Item8isUsableEv+0x24>
  322366:	491a      	ldr	r1, [pc, #104]	(3223d0 <_ZN4Item8isUsableEv+0x78>)
  322368:	0092      	lsls	r2, r2, #2
  32236a:	1859      	adds	r1, r3, r1
  32236c:	588a      	ldr	r2, [r1, r2]
  32236e:	1851      	adds	r1, r2, r1
  322370:	468f      	mov	pc, r1
  322372:	f766 f953 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  322376:	6840      	ldr	r0, [r0, #4]
  322378:	1e43      	subs	r3, r0, #1
  32237a:	4198      	sbcs	r0, r3
  32237c:	bd70      	pop	{r4, r5, r6, pc}
  32237e:	4a15      	ldr	r2, [pc, #84]	(3223d4 <_ZN4Item8isUsableEv+0x7c>)
  322380:	589c      	ldr	r4, [r3, r2]
  322382:	6823      	ldr	r3, [r4, #0]
  322384:	685a      	ldr	r2, [r3, #4]
  322386:	1d18      	adds	r0, r3, #4
  322388:	2384      	movs	r3, #132
  32238a:	58d3      	ldr	r3, [r2, r3]
  32238c:	4798      	blx	r3
  32238e:	6823      	ldr	r3, [r4, #0]
  322390:	1c05      	adds	r5, r0, #0
  322392:	685a      	ldr	r2, [r3, #4]
  322394:	1d18      	adds	r0, r3, #4
  322396:	2380      	movs	r3, #128
  322398:	58d3      	ldr	r3, [r2, r3]
  32239a:	4798      	blx	r3
  32239c:	2301      	movs	r3, #1
  32239e:	4285      	cmp	r5, r0
  3223a0:	da10      	bge.n	3223c4 <_ZN4Item8isUsableEv+0x6c>
  3223a2:	0618      	lsls	r0, r3, #24
  3223a4:	0e00      	lsrs	r0, r0, #24
  3223a6:	e7e9      	b.n	32237c <_ZN4Item8isUsableEv+0x24>
  3223a8:	4a0a      	ldr	r2, [pc, #40]	(3223d4 <_ZN4Item8isUsableEv+0x7c>)
  3223aa:	2100      	movs	r1, #0
  3223ac:	589b      	ldr	r3, [r3, r2]
  3223ae:	681a      	ldr	r2, [r3, #0]
  3223b0:	23b0      	movs	r3, #176
  3223b2:	00db      	lsls	r3, r3, #3
  3223b4:	58d3      	ldr	r3, [r2, r3]
  3223b6:	22c7      	movs	r2, #199
  3223b8:	0fd8      	lsrs	r0, r3, #31
  3223ba:	429a      	cmp	r2, r3
  3223bc:	4148      	adcs	r0, r1
  3223be:	e7dd      	b.n	32237c <_ZN4Item8isUsableEv+0x24>
  3223c0:	2001      	movs	r0, #1
  3223c2:	e7db      	b.n	32237c <_ZN4Item8isUsableEv+0x24>
  3223c4:	2300      	movs	r3, #0
  3223c6:	0618      	lsls	r0, r3, #24
  3223c8:	0e00      	lsrs	r0, r0, #24
  3223ca:	e7d7      	b.n	32237c <_ZN4Item8isUsableEv+0x24>
  3223cc:	00351824 	.word	0x00351824
  3223d0:	fff49e68 	.word	0xfff49e68
  3223d4:	00002844 	.word	0x00002844
