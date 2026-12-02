/* _ZN11SSegmentExtD1Ev
 * SSegmentExt::~SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49182
 * Address: 0x00292365  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49182
 * Status: analysis listing
 */

00292364 <_ZN11SSegmentExtD1Ev>:
  292364:	b570      	push	{r4, r5, r6, lr}
  292366:	4d15      	ldr	r5, [pc, #84]	(2923bc <_ZN11SSegmentExtD1Ev+0x58>)
  292368:	6846      	ldr	r6, [r0, #4]
  29236a:	1c04      	adds	r4, r0, #0
  29236c:	447d      	add	r5, pc
  29236e:	2e00      	cmp	r6, #0
  292370:	d005      	beq.n	29237e <_ZN11SSegmentExtD1Ev+0x1a>
  292372:	1c30      	adds	r0, r6, #0
  292374:	f7fd f936 	bl	28f5e4 <_ZN16CollisionBodyDefD1Ev>
  292378:	1c30      	adds	r0, r6, #0
  29237a:	f7fd f907 	bl	28f58c <_ZN16CollisionBodyDef4FreeEPv>
  29237e:	2300      	movs	r3, #0
  292380:	6063      	str	r3, [r4, #4]
  292382:	4b0f      	ldr	r3, [pc, #60]	(2923c0 <_ZN11SSegmentExtD1Ev+0x5c>)
  292384:	58eb      	ldr	r3, [r5, r3]
  292386:	681a      	ldr	r2, [r3, #0]
  292388:	3a01      	subs	r2, #1
  29238a:	601a      	str	r2, [r3, #0]
  29238c:	68e3      	ldr	r3, [r4, #12]
  29238e:	68a0      	ldr	r0, [r4, #8]
  292390:	4283      	cmp	r3, r0
  292392:	d00c      	beq.n	2923ae <_ZN11SSegmentExtD1Ev+0x4a>
  292394:	1c19      	adds	r1, r3, #0
  292396:	4a0b      	ldr	r2, [pc, #44]	(2923c4 <_ZN11SSegmentExtD1Ev+0x60>)
  292398:	390a      	subs	r1, #10
  29239a:	1a09      	subs	r1, r1, r0
  29239c:	0849      	lsrs	r1, r1, #1
  29239e:	4351      	muls	r1, r2
  2923a0:	4a09      	ldr	r2, [pc, #36]	(2923c8 <_ZN11SSegmentExtD1Ev+0x64>)
  2923a2:	4011      	ands	r1, r2
  2923a4:	220a      	movs	r2, #10
  2923a6:	4252      	negs	r2, r2
  2923a8:	434a      	muls	r2, r1
  2923aa:	3a0a      	subs	r2, #10
  2923ac:	189b      	adds	r3, r3, r2
  2923ae:	2b00      	cmp	r3, #0
  2923b0:	d002      	beq.n	2923b8 <_ZN11SSegmentExtD1Ev+0x54>
  2923b2:	2100      	movs	r1, #0
  2923b4:	f7ef f800 	bl	2813b8 <_Z10CustomFreePvi>
  2923b8:	1c20      	adds	r0, r4, #0
  2923ba:	bd70      	pop	{r4, r5, r6, pc}
  2923bc:	003e1818 	.word	0x003e1818
  2923c0:	00003564 	.word	0x00003564
  2923c4:	4ccccccd 	.word	0x4ccccccd
  2923c8:	7fffffff 	.word	0x7fffffff
