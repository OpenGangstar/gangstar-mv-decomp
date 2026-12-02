/* _ZN11SSegmentExtD2Ev
 * SSegmentExt::~SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70477
 * Address: 0x0028f669  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70477
 * Status: analysis listing
 */

0028f668 <_ZN11SSegmentExtD2Ev>:
  28f668:	b570      	push	{r4, r5, r6, lr}
  28f66a:	4d15      	ldr	r5, [pc, #84]	(28f6c0 <_ZN11SSegmentExtD2Ev+0x58>)
  28f66c:	6846      	ldr	r6, [r0, #4]
  28f66e:	1c04      	adds	r4, r0, #0
  28f670:	447d      	add	r5, pc
  28f672:	2e00      	cmp	r6, #0
  28f674:	d005      	beq.n	28f682 <_ZN11SSegmentExtD2Ev+0x1a>
  28f676:	1c30      	adds	r0, r6, #0
  28f678:	f7ff ffb4 	bl	28f5e4 <_ZN16CollisionBodyDefD1Ev>
  28f67c:	1c30      	adds	r0, r6, #0
  28f67e:	f7ff ff85 	bl	28f58c <_ZN16CollisionBodyDef4FreeEPv>
  28f682:	2300      	movs	r3, #0
  28f684:	6063      	str	r3, [r4, #4]
  28f686:	4b0f      	ldr	r3, [pc, #60]	(28f6c4 <_ZN11SSegmentExtD2Ev+0x5c>)
  28f688:	58eb      	ldr	r3, [r5, r3]
  28f68a:	681a      	ldr	r2, [r3, #0]
  28f68c:	3a01      	subs	r2, #1
  28f68e:	601a      	str	r2, [r3, #0]
  28f690:	68e3      	ldr	r3, [r4, #12]
  28f692:	68a0      	ldr	r0, [r4, #8]
  28f694:	4283      	cmp	r3, r0
  28f696:	d00c      	beq.n	28f6b2 <_ZN11SSegmentExtD2Ev+0x4a>
  28f698:	1c19      	adds	r1, r3, #0
  28f69a:	4a0b      	ldr	r2, [pc, #44]	(28f6c8 <_ZN11SSegmentExtD2Ev+0x60>)
  28f69c:	390a      	subs	r1, #10
  28f69e:	1a09      	subs	r1, r1, r0
  28f6a0:	0849      	lsrs	r1, r1, #1
  28f6a2:	4351      	muls	r1, r2
  28f6a4:	4a09      	ldr	r2, [pc, #36]	(28f6cc <_ZN11SSegmentExtD2Ev+0x64>)
  28f6a6:	4011      	ands	r1, r2
  28f6a8:	220a      	movs	r2, #10
  28f6aa:	4252      	negs	r2, r2
  28f6ac:	434a      	muls	r2, r1
  28f6ae:	3a0a      	subs	r2, #10
  28f6b0:	189b      	adds	r3, r3, r2
  28f6b2:	2b00      	cmp	r3, #0
  28f6b4:	d002      	beq.n	28f6bc <_ZN11SSegmentExtD2Ev+0x54>
  28f6b6:	2100      	movs	r1, #0
  28f6b8:	f7f1 fe7e 	bl	2813b8 <_Z10CustomFreePvi>
  28f6bc:	1c20      	adds	r0, r4, #0
  28f6be:	bd70      	pop	{r4, r5, r6, pc}
  28f6c0:	003e4514 	.word	0x003e4514
  28f6c4:	00003564 	.word	0x00003564
  28f6c8:	4ccccccd 	.word	0x4ccccccd
  28f6cc:	7fffffff 	.word	0x7fffffff
