/* _Z11Androidmainv
 * Androidmain()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48666
 * Address: 0x0051578d  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Androidmain
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48666
 * Status: analysis listing
 */

0051578c <_Z11Androidmainv>:
  51578c:	b570      	push	{r4, r5, r6, lr}
  51578e:	4c1a      	ldr	r4, [pc, #104]	(5157f8 <_Z11Androidmainv+0x6c>)
  515790:	4b1a      	ldr	r3, [pc, #104]	(5157fc <_Z11Androidmainv+0x70>)
  515792:	b082      	sub	sp, #8
  515794:	447c      	add	r4, pc
  515796:	58e5      	ldr	r5, [r4, r3]
  515798:	682b      	ldr	r3, [r5, #0]
  51579a:	2b00      	cmp	r3, #0
  51579c:	d01f      	beq.n	5157de <_Z11Androidmainv+0x52>
  51579e:	4b18      	ldr	r3, [pc, #96]	(515800 <_Z11Androidmainv+0x74>)
  5157a0:	a901      	add	r1, sp, #4
  5157a2:	2000      	movs	r0, #0
  5157a4:	18e3      	adds	r3, r4, r3
  5157a6:	9301      	str	r3, [sp, #4]
  5157a8:	f571 fe42 	bl	287430 <_Z6NewAppiPPc>
  5157ac:	4b15      	ldr	r3, [pc, #84]	(515804 <_Z11Androidmainv+0x78>)
  5157ae:	4e16      	ldr	r6, [pc, #88]	(515808 <_Z11Androidmainv+0x7c>)
  5157b0:	4916      	ldr	r1, [pc, #88]	(51580c <_Z11Androidmainv+0x80>)
  5157b2:	58e5      	ldr	r5, [r4, r3]
  5157b4:	19a6      	adds	r6, r4, r6
  5157b6:	1861      	adds	r1, r4, r1
  5157b8:	6028      	str	r0, [r5, #0]
  5157ba:	1c30      	adds	r0, r6, #0
  5157bc:	f65e f830 	bl	373820 <appDebugLog>
  5157c0:	6828      	ldr	r0, [r5, #0]
  5157c2:	2800      	cmp	r0, #0
  5157c4:	d008      	beq.n	5157d8 <_Z11Androidmainv+0x4c>
  5157c6:	f7ff fc83 	bl	5150d0 <_ZN3glf3App6MyInitEv>
  5157ca:	2800      	cmp	r0, #0
  5157cc:	d004      	beq.n	5157d8 <_Z11Androidmainv+0x4c>
  5157ce:	4910      	ldr	r1, [pc, #64]	(515810 <_Z11Androidmainv+0x84>)
  5157d0:	1c30      	adds	r0, r6, #0
  5157d2:	1861      	adds	r1, r4, r1
  5157d4:	f65e f824 	bl	373820 <appDebugLog>
  5157d8:	b002      	add	sp, #8
  5157da:	2000      	movs	r0, #0
  5157dc:	bd70      	pop	{r4, r5, r6, pc}
  5157de:	480d      	ldr	r0, [pc, #52]	(515814 <_Z11Androidmainv+0x88>)
  5157e0:	f56b ffa0 	bl	281724 <_Znwj>
  5157e4:	1c06      	adds	r6, r0, #0
  5157e6:	f7ff ff69 	bl	5156bc <_ZN3glf15SpecificGlobalsC2Ev>
  5157ea:	4b0b      	ldr	r3, [pc, #44]	(515818 <_Z11Androidmainv+0x8c>)
  5157ec:	58e3      	ldr	r3, [r4, r3]
  5157ee:	3308      	adds	r3, #8
  5157f0:	6033      	str	r3, [r6, #0]
  5157f2:	602e      	str	r6, [r5, #0]
  5157f4:	e7d3      	b.n	51579e <_Z11Androidmainv+0x12>
  5157f6:	46c0      	nop			(mov r8, r8)
  5157f8:	0015e3f0 	.word	0x0015e3f0
  5157fc:	00000cb0 	.word	0x00000cb0
  515800:	fff87614 	.word	0xfff87614
  515804:	000009d0 	.word	0x000009d0
  515808:	fff6d294 	.word	0xfff6d294
  51580c:	fff6d364 	.word	0xfff6d364
  515810:	fff6d378 	.word	0xfff6d378
  515814:	00000ba4 	.word	0x00000ba4
  515818:	00002668 	.word	0x00002668
